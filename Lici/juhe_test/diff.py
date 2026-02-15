from argparse import ArgumentParser, RawTextHelpFormatter
from numpy import diff
import yaml
import time
from gurobipy import *
import math
import os


class Diff:
    diff_count = 0

    def __init__(self, params) -> None:
        Diff.diff_count += 1

        self.nrounds = params["nrounds"]
        self.block_size = params["blocksize"]
        self.half_block_size = self.block_size // 2
        self.time_limit = params["timelimit"]
        self.start_weight = params["startweight"]
        self.end_weight = params["endweight"]
        self.fixed_variables = params['fixedVariables']
        self.mode = params['mode']
        self.number_of_trails = params["numberoftrails"]
        self.eps = 1e-3

        self.left_rotation_a0 = 3
        self.right_rotation_a1 = 7
        self.lp_file_name = f"Lici_nr_{self.nrounds}.lp"
        self.result_file_name = f"Lici_nr_{self.nrounds}.txt"
        self.milp_variables = []

    @staticmethod
    def ordered_set(seq):
        """
        排序，去重
        """
        seen = set()
        seen_add = seen.add
        return [x for x in seq if not (x in seen or seen_add(x))]

    @staticmethod
    def flatten_state(state):
        """
        将2维数组转为1维
        """

        return [item for sublist in state for item in sublist]

    def convert_str_to_binarystatevector(self, str_hex):
        """
        将一个十六进制字符串转换为二进制,大小为半个s盒
        :param str_hex:
        :return:例如[0,1,0,1]
        """
        state = list(map(int, list(bin(int(str_hex, base=16))[2:].zfill(self.half_block_size))))
        return state

    def generate_round_half_x_variables(self, prefix, rn):
        """
        生成左/右半边的输入变量
        :param int rn: round number
        :param int lr: left or right half of the state
        """

        x = [f"{prefix}_{rn}_{bit}" for bit in range(self.half_block_size)]
        self.milp_variables.extend(x)
        return x

    def generate_round_middle_variables(self, rn):
        """
        生成左侧中间值
        :param int rn: round number
        :param int lr: left or right half of the state
        """

        x = [f"middle_{rn}_{bit}" for bit in range(self.half_block_size)]
        self.milp_variables.extend(x)
        return x

    def generate_round_dummy_variables(self, prefix, rn):
        """
        生成与第r轮中 S-box 的输出相对应的变量
        :param int rn: round number
        """

        y = [f"{prefix}_{rn}_{bit}" for bit in range(self.half_block_size)]
        self.milp_variables.extend(y)
        return y

    def generate_round_pr_variables(self, rn):
        """
        Generate the variables encoding the probability of S-boxes
        """

        pr = [[f"pr_{rn}_{nibble}_{bit}" for bit in range(2)] for nibble in range(8)]
        # print(pr)
        self.milp_variables.extend(self.flatten_state(pr))
        # print(self.flatten_state(pr))
        return pr

    def constraints_by_equality(self, a, b):
        """
        Generate constraints for equality
        a = b
        """
        constraint = f"{a} - {b} = 0\n"
        return constraint

    def xor(self, a, b, c):
        '''
        Generate the constraints of a binary XOR
        a xor b = c can be modeled with 4 inequalities (without definition of dummy variable) by removing all impossible vectors (a, b, c)
        '''

        lp_contents = ""
        lp_contents += f"{a} + {b} - {c} >= 0\n"
        lp_contents += f"{a} - {b} + {c} >= 0\n"
        lp_contents += f"-1 {a} + {b} + {c} >= 0\n"
        lp_contents += f"-1 {a} - {b} - {c} >= -2\n"
        return lp_contents



    def constraints_by_sbox(self, di, do, pr):
        """
        Generate constraints modeling the DDT of S-box

        :param str[4] di: input difference
        :param str[4] do: output difference
        :param str[3] pr: probability of (di --> do) such that
                          hamming_weight(pr) = -log2(pr(di --> do))
        :return constraints encoding the DDT of S-box (here it is a simple AND operation):
        :rtype str:

        sage: from sboxanalyzer import *
        sage: from sage.crypto.sboxes import SBox
        sage: s = [3,15,14,1,0,10,5,8,12,4,11,2,9,7,6,13]
        sage: stest = SBox(s)
        sage: sa = SboxAnalyzer(stest)
        sage: cnf, milp = sa.minimized_diff_constraints()
        Simplifying the MILP/SAT constraints ...
        Time used to simplify the constraints: 0.02 seconds
        Number of constraints: 36
        Input: a0||a1||a2||a3; msb: a0
        Output: b0||b1||b2||b3; msb: b0
        Weight: 3.0000 p0 + 2.0000 p1

        """
        self.sbox_inequalities = [0 for _ in range(8)]
        self.sbox_inequalities = ['- p0 - p1 >= -1',
                                  '- a2 + b3 + p0 >= 0',
                                  '- a2 + a3 - p1 >= -1',
                                  '- b3 + p0 + p1 >= 0',
                                  'a2 - a3 - b0 + p0 >= -1',
                                  'a3 - b0 - b3 - p1 >= -2',
                                  '- a2 - a3 - b3 + p1 >= -2',
                                  '- a1 + a2 + b3 + p1 >= 0',
                                  'a2 + b0 - p0 + p1 >= 0',
                                  '- a2 - a3 + b0 - b1 - b2 >= -3',
                                  '- a0 - a1 + a2 + a3 - b3 >= -2', 'a0 + a1 + a2 + a3 - b3 >= 0',
                                  '- a0 + a2 - a3 - b0 - b3 >= -3',
                                  'a1 - a2 - b0 + b1 - b3 >= -2', '- a2 + b0 + b1 - b2 - b3 >= -2',
                                  '- a3 + b0 - b1 + b2 - b3 >= -2',
                                  '- a0 + a1 + a2 + a3 + b3 >= 0', 'a0 + a2 + a3 - b0 + b3 >= 0',
                                  'a3 + b0 - b1 + b2 + b3 >= 0',
                                  'a0 + a3 + b2 + b3 - p0 >= 0', 'a3 + b0 - b1 - b2 + p0 >= -1',
                                  'a1 + a2 - a3 + b3 + p0 >= 0', 'b0 + b1 - b2 + b3 + p0 >= 0',
                                  'a0 + a2 - a3 - b3 - p1 >= -2', '- a2 + b0 + b1 + b2 + p1 >= 0',
                                  'a2 + b0 + b1 + b2 + p0 - p1 >= 0',
                                  '- a0 + a3 - b0 - b2 + b3 + p1 >= -2', '- a0 + a1 - a2 - a3 - b0 - b1 - b2 >= -5',
                                  '- a0 - a1 - a2 - a3 - b0 + b1 - b2 >= -5', 'a0 + a1 - a2 - a3 - b0 - b1 + b2 >= -3',
                                  'a0 - a1 - a2 - a3 - b0 + b1 + b2 >= -3', '- a0 + a1 - a2 - a3 + b1 + b2 + p1 >= -2',
                                  'a0 - a1 - a3 - b1 - b2 + b3 + p1 >= -3', '- a1 - a2 - b0 - b1 - b3 >= -4',
                                  'a0 + a1 - a2 - a3 - b0 + b1 - b2 >= -3',
                                  '- a0 - a1 - a3 - b0 - b1 + b2 >= -4']

        constraints = ""
        for ineq in self.sbox_inequalities:
            temp = ineq
            for i in range(4):
                temp = temp.replace(f"a{i}", di[i])
            for i in range(4):
                temp = temp.replace(f"b{i}", do[i])
            for i in range(2):
                temp = temp.replace(f"p{i}", pr[i])
            constraints += temp + "\n"
        return constraints

    def generate_objective_function(self):
        """
        Generate the objective function of MILP model
        The objective is minimizing the summation of variables
        which encode the weight (or probability exponent) the
        differential trail
        """

        objective_function = "minimize\n"
        weight = []
        for r in range(self.nrounds):
            pr = [[f"3 pr_{r}_{nibble}_0 + 2 pr_{r}_{nibble}_1"] for nibble in range(8)]
            weight += self.flatten_state(pr)
        weight = " + ".join(weight)
        objective_function += weight + "\n"
        return objective_function

    def generate_constraints(self):
        """
        Generate the constraints describing the propagation
        of differential trails through a reduced-round SIMECK
        """

        constraints = "subject to\n"
        for rn in range(self.nrounds):
            xl_in = self.generate_round_half_x_variables(prefix='xl', rn=rn)
            xr_in = self.generate_round_half_x_variables(prefix='xr', rn=rn)
            pr = self.generate_round_pr_variables(rn)
            middle = self.generate_round_middle_variables(rn)
            xl_out = self.generate_round_half_x_variables(prefix='xl', rn=rn + 1)
            xr_out = self.generate_round_half_x_variables(prefix='xr', rn=rn + 1)

            for bit_position in range(self.half_block_size):
                if bit_position % 4 == 0:
                    constraints += self.constraints_by_sbox(xl_in[bit_position:bit_position + 4],
                                                            middle[bit_position:bit_position + 4], pr[bit_position//4])

                constraints += self.xor(middle[bit_position], xr_in[bit_position], xl_out[
                    (bit_position + self.half_block_size - self.left_rotation_a0) % self.half_block_size])
                constraints += self.xor(middle[bit_position], xl_out[bit_position],
                                        xr_out[(bit_position + self.right_rotation_a1) % self.half_block_size])
        return constraints

    def declare_binary_vars(self):
        """
        Declare binary variables of MILP model
        """

        self.milp_variables = self.ordered_set(self.milp_variables)
        constraints = "Binary\n"
        constraints += "\n".join(self.milp_variables) + "\n"
        return constraints

    def exclude_trivial_trail(self):
        """
        Exclude all-zero solution from the solution space
        """

        input_diff = self.generate_round_half_x_variables(prefix='xl', rn=0) + \
                     self.generate_round_half_x_variables(prefix='xr', rn=0)
        input_diff = " + ".join(input_diff)
        constraint = f"{input_diff} >= 1\n"
        return constraint

    def declare_fixed_variables(self):
        lp_contents = ""
        print(len(self.fixed_variables.items()))
        for cond in self.fixed_variables.items():
            var = cond[0]
            val = cond[1]
            var = var.split('_')
            if var[0] not in ['xl', 'xr']:
                print("Error: The variable name should start with xl or xr!")
                return
            if len(var) == 2:
                assert (var[0] in ["xl", "xr"])
                state_vars = self.generate_round_half_x_variables(prefix=var[0], rn=var[1])
                state_values = list(bin(int(val, base=16))[2:].zfill(self.half_block_size))
                for i in range(self.half_block_size):
                    lp_contents += f"{state_vars[i]} = {state_values[i]}\n"
            elif len(var) == 3:
                assert (var[0] in ["xl", "xr"])
                state_vars = f"{var[0]}_{var[1]}_{var[2]}"
                lp_contents += f"{state_vars} = {val}\n"
            else:
                pass
        return lp_contents

    def make_model(self):
        """
        Build the MILP model to find the best differential trail
        """

        lp_contents = "\\Differential attack on {} rounds of LICI\n".format(self.nrounds)
        lp_contents += self.generate_objective_function()
        lp_contents += self.generate_constraints()
        lp_contents += self.exclude_trivial_trail()
        lp_contents += self.declare_fixed_variables()
        lp_contents += self.declare_binary_vars()
        lp_contents += "end"
        with open(self.lp_file_name, "w") as lp_file:
            lp_file.write(lp_contents)

    def exclude_the_previous_sol(self):
        '''
        Let x{S} be the binary variables. Suppose you have a binary
        solution x* in available from the most recent optimization.
        Let N be the subset of S such that x*[n] = 1 for all n in N
        Then, add the following constraint:
        sum{n in N} x[n] - sum{s in S-N} x[s] <= |N|-1
        这个约束用于排除当前的二进制解x∗，
        以便在下一次优化中寻找不同的解。如果 𝑥∗[𝑛]=1 x∗[n]=1 对应于集合N，
        该约束会使得下一次解的N中至少有一个变量变为 0，从而保证新解不同于当前解。通过这种方法，可以有效地避免在二进制优化过程中重复得到相同的解。
        '''

        all_vars = self.milp_model.getVars()
        nonzero_vars = [v for v in all_vars if v.x == 1]
        zero_vars = [v for v in all_vars if v.x == 0]
        support = len(nonzero_vars)
        first_term = sum(nonzero_vars)
        second_term = sum(zero_vars)
        lhs = first_term - second_term
        self.milp_model.addConstr(lhs <= support - 1)

    def solve(self):
        output = None
        self.milp_model = read(self.lp_file_name)
        # os.remove(self.lp_file_name)
        if self.mode == 0:
            output = self.find_characteristic()
        elif self.mode == 1:
            self.find_multiple_characteristics(self.number_of_trails)
        elif self.mode == 2:
            output = self.compute_differential_effect()
            # self.compute_differential_effect_classic_method()
        else:
            print('Enter a number in [0, 1, 2], for the mode parameter please!')
        return output

    def parse_solver_output(self):
        """
        Extract the differential characteristic from the solver output
        """
        get_bit_value = lambda t: str(int(self.milp_model.getVarByName(t).Xn))
        characteristic = dict()
        for r in range(self.nrounds + 1):
            x = self.generate_round_half_x_variables(prefix='xl', rn=r)  # 生成第 r 轮的左支状态变量
            # 将状态变量的二进制值转换为十六进制字符串,hex:将一个整数转换为一个字符串
            # map 函数：将 lambda t 函数应用到列表 x 中的每一个元素t。
            x_value = hex(int("0b" + "".join(list(map(lambda t: str(int(self.milp_model.getVarByName(t).Xn)), x))), 2))[
                      2:].zfill(self.half_block_size // 4)

            characteristic[f"xl_{r}"] = x_value
            x = self.generate_round_half_x_variables(prefix='xr', rn=r)
            x_value = hex(int("0b" + "".join(list(map(lambda t: str(int(self.milp_model.getVarByName(t).Xn)), x))), 2))[
                      2:].zfill(self.half_block_size // 4)
            characteristic[f"xr_{r}"] = x_value
        for r in range(self.nrounds):
            round_probability = 0
            for nibble in range(8):
                round_probability += sum([3 * int(self.milp_model.getVarByName(f"pr_{r}_{nibble}_0").Xn),
                                          2 * int(self.milp_model.getVarByName(f"pr_{r}_{nibble}_1").Xn)])
            characteristic[f"pr_{r}"] = f"-{round_probability}"
        characteristic["total_weight"] = "%0.02f" % self.total_weight
        characteristic["nrounds"] = self.nrounds
        return characteristic

    @staticmethod
    def print_trail(trail):
        """
        Print out the discovered differential characteristic
        """

        header = ['xl', 'xr', 'pr']
        # Print everthing
        trail_values = map(str, trail.values())
        col_width = max(len(s) for s in trail_values) + 2  #对齐
        header_str = "Rounds\t"
        data_str = ""
        current_row = 0
        for entry in header[0:-2]:
            header_str += entry.ljust(col_width)  # 让每个列的标题以相同的宽度左对齐
        # 分别处理 xr 和 pr，特别为 pr 设置了固定宽度7
        header_str += header[-2].ljust(col_width)
        header_str += header[-1].ljust(7)
        for r in range(trail["nrounds"] + 1):
            data_str += str(current_row) + '\t'
            data_str += trail.get(f"xl_{r}", 'none').ljust(col_width)
            data_str += trail.get(f"xr_{r}", 'none').ljust(col_width)
            data_str += trail.get(f"pr_{r}", 'none').ljust(col_width)
            data_str += '\n'
            current_row += 1
        stroutput = header_str
        stroutput += "\n" + "-" * len(header_str) + "\n"
        stroutput += data_str
        total_weight = trail["total_weight"]
        stroutput += f"Weight: -{total_weight}" + "\n"
        print(stroutput)
        return stroutput

    def find_characteristic(self):
        """
        Find the best differential trail for reduced-round SIMECK
        """
        diff_trail = None
        self.milp_model.Params.OutputFlag = False  # 不打印详细的输出信息
        if self.time_limit != None:
            self.milp_model.Params.TIME_LIMIT = self.time_limit
        obj = self.milp_model.getObjective()  # 获取 MILP 模型的目标函数
        # Consider the start_weight
        if self.start_weight != None:
            #  如果设置了起始权重（start_weight），则添加一个约束条件，确保目标函数的值至少为起始权重。
            self.milp_model.addConstr(obj >= self.start_weight, 'start_weight_constraint')
        time_start = time.time()
        # m.setParam(GRB.Param.Threads, 16)
        self.milp_model.optimize()
        # Gurobi syntax: m.Status == 2 represents the model is feasible.
        # # 如果模型找到了最优解/优化在达到时间限制后停止/优化被中断，则获取最优解的目标函数值，并存储在 self.total_weight 中
        if (self.milp_model.Status == GRB.OPTIMAL or self.milp_model.Status == GRB.TIME_LIMIT or \
                self.milp_model.Status == GRB.INTERRUPTED):
            self.total_weight = self.milp_model.objVal  # # 最佳差分特征的概率
            print(f"\nThe probability of the best differential characteristic: 2^-({self.total_weight})")
            print("\nDifferential trail:\n")
            diff_trail = self.parse_solver_output()
            self.print_trail(trail=diff_trail)  # #  打印差分路径
        # Gurobi syntax: m.Status == 3 represents the model is infeasible. (GRB.Status.INFEASIBLE)
        elif self.milp_model.Status == GRB.INFEASIBLE:
            print("The model is infeasible!")
        else:
            print("Unknown error!")
        elapsed_time = time.time() - time_start
        print("Time used: %0.02f" % elapsed_time)
        return diff_trail

    def find_multiple_characteristics(self, number_of_trails=10):
        """
        Find multiple differential trails for reduced-round of SIMECK
        """
        self.milp_model.Params.PreSolve = 1  # 启用更强的预求解模式
        if self.time_limit != None:
            self.milp_model.Params.TIME_LIMIT = self.time_limit
        obj = self.milp_model.getObjective()
        # Consider the start_weight
        if self.start_weight != None:
            self.milp_model.addConstr(obj >= self.start_weight, 'start_weight_constraint')
        self.milp_model.Params.OutputFlag = False
        self.milp_model.Params.PoolSearchMode = 2
        # Limit number of solutions
        self.milp_model.Params.PoolSolutions = number_of_trails
        time_start = time.time()
        self.milp_model.optimize()
        if (self.milp_model.Status == GRB.OPTIMAL or self.milp_model.Status == GRB.TIME_LIMIT or \
                self.milp_model.Status == GRB.INTERRUPTED):
            # First Method:
            for sol_number in range(number_of_trails):
                if (self.milp_model.Status == GRB.OPTIMAL):
                    self.total_weight = self.milp_model.PoolObjVal
                    diff_trail = self.parse_solver_output()
                    self.print_trail(trail=diff_trail)
                elif (self.milp_model.Status == GRB.TIME_LIMIT or self.milp_model.Status == GRB.INTERRUPTED):
                    self.total_weight = self.milp_model.PoolObjVal
                    diff_trail = self.parse_solver_output()
                    self.print_trail(trail=diff_trail)
                    break
                else:
                    break
                self.exclude_the_previous_sol()
                print("#" * 50)
                self.milp_model.optimize()
            # Second Method:
            # number_of_trails = self.milp_model.SolCount
            # for sol_number in range(number_of_trails):
            #     self.milp_model.Params.SolutionNumber = sol_number
            #     # PoolObjVal : This attribute is used to query the objective value of the <span>$</span>k<span>$</span>-th solution stored in the pool of feasible solutions found so far for the problem
            #     self.total_weight = self.milp_model.PoolObjVal
            #     diff_trail = self.parse_solver_output()
            #     self.print_trail(trail=diff_trail)
        # Gurobi syntax: m.Status == 3 represents the model is infeasible. (GRB.INFEASIBLE)
        elif self.milp_model.Status == GRB.INFEASIBLE:
            print("The model is infeasible!")
        else:
            print("Unknown error!")
        elapsed_time = time.time() - time_start
        print("Total time to find %s differential trails: %0.02f" % (number_of_trails, elapsed_time))

    def compute_differential_effect(self):

        if self.time_limit != None:
            self.milp_model.Params.TIME_LIMIT = self.time_limit
        # 激活此标志会导致性能降低，但准确性会提高
        # self.milp_model.Params.PreSolve = 0
        # 设置 MILP 模型的池搜索模式为2，这意味着求解器将寻找多个解决方案
        self.milp_model.Params.PoolSearchMode = 2
        # 设置求解器保留的解决方案数量为1
        self.milp_model.Params.PoolSolutions = 10
        # 不打印输出
        self.milp_model.Params.OutputFlag = False
        # 打印 MILP 模型的统计信息
        self.milp_model.printStats()

        # 开始约束
        # 获取目标函数（obj），如果设置了起始权重（self.start_weight），则添加一个约束条件，确保目标函数的值至少为起始权重。
        obj = self.milp_model.getObjective()
        if self.start_weight != None:
            self.milp_model.addConstr(obj >= self.start_weight, 'start_weight_constraint')
        time_start = time.time()
        self.milp_model.optimize()
        current_probability = 0
        '''
          事实上这里是这样做的，权重大，概率就小，从权重小的开始累加概率，每次累加后就在放大一点点权重，也就是加上一点这个self.eps，直到找不到最优解
          或者概率已经比2^-128还要小了，就结束。
        '''
        # 如果模型状态为最优解（GRB.OPTIMAL），则进入循环，计算差分效应
        if (self.milp_model.Status == GRB.OPTIMAL):
            self.total_weight = self.milp_model.objVal  # 获取最优解的目标函数值
            diff_prob = 0  # 初始化差分概率变量
            print('\n')
            # 只要模型状态为最优解且目标函数值小于等于结束权重（self.end_weight），就继续执行
            while (self.milp_model.Status == GRB.OPTIMAL and self.total_weight <= self.end_weight):
                self.total_weight = self.milp_model.PoolObjVal
                # 设置池解决方案参数为一个很大的数，以便找到所有可能的解决方案
                self.milp_model.Params.PoolSolutions = 2000000000  # GRB.MAXINT
                # 在MILP模型中添加一个临时约束，固定目标函数值为当前总权重，以便在下一次优化中排除这个解
                temp_constraint = self.milp_model.addConstr(obj == self.total_weight, name='temp_constraint')
                # self.milp_model.Params.PoolGap = 0
                # self.milp_model.Params.PreSolve = 0
                # self.milp_model.printStats()
                # 计算当前解的概率，假设权重代表 -log2(probability)，self.milp_model.SolCount获取当前优化找到的解的数量
                # 这里要注意一个点，权重与概率的关系是反比的，权重 = -log2（概率），结束权重=128，也就是pr = 2^(-128),这对64bit，128密钥来说，已经没有必要了
                self.milp_model.update()
                self.milp_model.optimize()
                diff_prob += math.pow(2, -self.total_weight) * self.milp_model.SolCount
                print(f"Current weight: {self.total_weight}")
                print(f"Number of trails: {self.milp_model.SolCount}")
                current_probability = math.log(diff_prob, 2)
                print(f"\tCurrent Probability: 2^({current_probability})")
                elapsed_time = time.time() - time_start
                print("Time used = %0.04f seconds\n" % elapsed_time)
                self.milp_model.remove(temp_constraint)
                self.milp_model.Params.PoolSolutions = 1  # 将池解决方案数量恢复为 1，准备寻找下一个解
                #  # 添加一个新的约束，确保下一次优化寻找的解的目标函数值至少为当前总权重加上一个很小的增量 self.eps
                self.milp_model.addConstr(obj >= (self.total_weight + self.eps), name='temp_cond')
                # self.milp_model.Params.PreSolve = 0
                self.milp_model.optimize()
        elif (self.milp_model.Status == GRB.INFEASIBLE):
            print("The model is infeasible!")
        else:
            print("Unknown Error!")
        return current_probability

    def compute_differential_effect_classic_method(self):
        """
        通过枚举所有可能的差分路径来计算差分效应
        """

        if self.time_limit != None:
            self.milp_model.Params.TIME_LIMIT = self.time_limit
        self.milp_model.Params.OutputFlag = False
        # self.milp_model.printStats()
        # Consider the start_weight
        obj = self.milp_model.getObjective()
        if self.start_weight != None:
            self.milp_model.addConstr(obj >= self.start_weight, 'start_weight_constraint')
        time_start = time.time()
        self.milp_model.optimize()
        # self.milp_model.Params.Quad = 1
        sol_dict = dict()
        if (self.milp_model.Status == GRB.OPTIMAL):
            self.total_weight = self.milp_model.objVal
            diff_prob = 0
            print('\n')
            while (self.milp_model.Status == GRB.OPTIMAL and self.total_weight <= self.end_weight):
                self.total_weight = self.milp_model.objVal
                diff_prob += math.pow(2, -self.total_weight)
                total_weight_st = 'ntrails_%0.2f' % self.total_weight
                sol_dict[total_weight_st] = sol_dict.get(total_weight_st, 0) + 1
                print('Current weight: %s' % str(self.total_weight))
                print('Number of trails: %d' % sol_dict[total_weight_st])
                print('\tCurrent Probability: 2^(' + str(math.log(diff_prob, 2)) + ')')
                time_end = time.time()
                print('Time used = %0.4f seconds\n' % (time_end - time_start))
                self.exclude_the_previous_sol()
                self.milp_model.optimize()
        elif (self.milp_model.Status == GRB.INFEASIBLE):
            print('The model is infeasible!')
        else:
            print('Unknown Error!')


def loadparameters(args):
    """
    Get parameters from the argument list and inputfile.
    """
    # Load default values
    params = {"nrounds": 4,
              "blocksize": 64,
              "mode": 0,
              "startweight": 0,
              "endweight": 128,
              "timelimit": 3600,
              "numberoftrails": 1,
              "fixedVariables": {}}

    # Check if there is an input file specified
    if args.inputfile:
        with open(args.inputfile[0], 'r') as input_file:
            doc = yaml.load(input_file, Loader=yaml.FullLoader)
            params.update(doc)
            if "fixedVariables" in doc:
                fixed_vars = {}
                for variable in doc["fixedVariables"]:
                    fixed_vars = dict(list(fixed_vars.items()) +
                                      list(variable.items()))
                params["fixedVariables"] = fixed_vars

    # Override parameters if they are set on commandline
    if args.nrounds:
        params["nrounds"] = args.nrounds[0]

    if args.blocksize:
        params["blocksize"] = args.blocksize[0]

    if args.startweight:
        params["startweight"] = args.startweight[0]

    if args.endweight:
        params["endweight"] = args.endweight[0]

    if args.mode:
        params["mode"] = args.mode[0]

    if args.timelimit:
        params["timelimit"] = args.timelimit[0]

    if args.numberoftrails:
        params["numberoftrails"] = args.numberoftrails[0]
    return params


def main():
    """
    Parse the arguments and start the request functionality with the provided
    parameters.
    """

    parser = ArgumentParser(description="This tool finds the best differential"
                                        "trail in a cryptographic primitive"
                                        "using Gurobi",
                            formatter_class=RawTextHelpFormatter)

    parser.add_argument('--nrounds', type=int, nargs=1,
                        help="The number of rounds for the cipher")

    parser.add_argument('--blocksize', type=int, nargs=1,
                        choices=[64, 128],
                        help="The blocksize of the cipher")

    parser.add_argument('--startweight', type=int, nargs=1,
                        help="Starting weight for the trail search.")
    parser.add_argument('--endweight', type=int, nargs=1,
                        help="Stop search after reaching endweight.")
    parser.add_argument('--mode', type=int, nargs=1,
                        choices=[0, 1, 2], help=
                        "0 = search characteristic for fixed round\n"
                        "1 = determine the probability of the differential\n")
    parser.add_argument('--timelimit', type=int, nargs=1,
                        help="Set a timelimit for the search in seconds.")
    parser.add_argument('--inputfile', help="Use an yaml input file to read the parameters.", nargs=1)
    parser.add_argument('--numberoftrails', type=int, nargs=1,
                        help="Number of trails.")

    # Parse command line arguments and construct parameter list.
    args = parser.parse_args()
    params = loadparameters(args)
    print(params)
    present = Diff(params)

    present.make_model()
    present.solve()


if __name__ == "__main__":
    main()
