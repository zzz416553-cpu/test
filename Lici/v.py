import random
import time
from math import log
from bitstring import BitArray
from concurrent.futures import ThreadPoolExecutor


sbox = [3, 15, 14, 1, 0, 10, 5, 8, 12, 4, 11, 2, 9, 7, 6, 13]


# 左旋转函数
def circular_left_shift(bit_array, shift_amount):
    shifted_bits = bit_array[shift_amount:] + bit_array[:shift_amount]
    return shifted_bits


def circular_right_shift(bit_array, shift_amount):
    shifted_bits = bit_array[-shift_amount:] + bit_array[:-shift_amount]
    return shifted_bits


def roundF(kl, kr, p, R):
    rl = p[0:32]
    rr = p[32:64]
    for i in range(R):
        temp = BitArray(bin='00000000000000000000000000000000')
        for j in range(8):
            temp[4 * j:4 * (j + 1)] = sbox[int(rl[4 * j:4 * (j + 1)].bin, 2)]
        rl = circular_left_shift(temp ^ rr ^ kr[i], 3)
        rr = circular_right_shift(rl ^ kl[i] ^ temp, 7)
    p[0:32] = rl
    p[32:64] = rr
    return p


def K(key, R):
    kl = [BitArray(bin='0' * 32) for _ in range(R)]
    kr = [BitArray(bin='0' * 32) for _ in range(R)]
    kl[0] = key[64:96]
    kr[0] = key[96:128]
    for i in range(1, R):
        key = circular_left_shift(key, 13)
        key[124:128] = sbox[int(key[124:128].bin, 2)]
        key[120:124] = sbox[int(key[120:124].bin, 2)]
        rc = BitArray(bin="".join(str(random.randint(0, 1)) for _ in range(5)))
        key[64:69] = key[64:69] ^ rc
        kl[i] = key[64:96]
        kr[i] = key[96:128]
    return kl, kr


def dot_product(x, y):
    result = False
    for i in range(64):
        result ^= x[i] & y[i]
    return result


def dldistinguisher(dr, lr, r, t):
    count_0 = 0
    count_1 = 0
    R = r
    for i in range(t):
        key = BitArray(bin="".join(str(random.randint(0, 1)) for _ in range(128)))
        p1 = BitArray(bin="".join(str(random.randint(0, 1)) for _ in range(64)))
        p2 = p1 ^ dr
        kl, kr = K(key, R)
        c1 = roundF(kl=kl, kr=kr, p=p1, R=R)
        c2 = roundF(kl=kl, kr=kr, p=p2, R=R)
        dc = c1 ^ c2
        if dot_product(lr, dc):
            count_1 += 1
        else:
            count_0 += 1
    abs_count = abs(count_1 - count_0)
    return abs_count


def run_experiment(i, dr, lr, r, t_1):
    """单次实验函数"""
    time_star = time.time()
    times = dldistinguisher(dr, lr, r, t_1)
    p = t_1 / times
    time_end = time.time()
    print("********************************")
    print(f"第{i + 1}次实验概率：2^{log(p) / log(2):.4f}")  # 保留4位小数
    print(f"时间 :{time_end - time_star:.4f}s")  # 保留4位小数
    return times


if __name__ == '__main__':
    t_1 = 2 ** 32  # 询问次数
    t_2 = 5  # 独立实验次数
    r = 17  # 加密轮数

    dr = BitArray(bin='0000000000000000000000000000000000000000000000000000000110000000')
    lr = BitArray(bin='0000000000000000100100000000000000000000000000000000000000100000')

    times = [0 for _ in range(t_2)]

    # 使用多线程进行实验
    with ThreadPoolExecutor(max_workers=t_2) as executor:
        results = list(executor.map(lambda i: run_experiment(i, dr, lr, r, t_1), range(t_2)))

    # 合并实验结果
    times = results
    sum_all = sum(times[:t_2])  # 直接取前 t_2 个元素求和
    p_avg = t_2 * t_1 / sum_all
    print(f"avg_p=2^{log(p_avg) / log(2):.4f}")  # 保留4位小数
