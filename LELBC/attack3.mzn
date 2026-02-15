int: blocksize;
int: RU;
int: RMU;
int: RM;
int: RML;
int: RL;
int: WU;
int: WM;
int: WL;
constraint assert(RU >= 0, "Invalid value for RU: " ++
        "RU must be greater than or equal to 0");
constraint assert(RMU >= 0, "Invalid value for RMU: " ++
        "RMU must be greater than or equal to 0");
constraint assert(RM >= 0, "Invalid value for RM: " ++
        "RM must be greater than or equal to 0");
constraint assert(RML >= 0, "Invalid value for RML: " ++
        "RML must be greater than or equal to 0");
constraint assert(RL >= 0, "Invalid value for RL: " ++
        "RL must be greater than or equal to 0");
constraint assert(RMU <= RM, "Invalid value for RMU: " ++
        "RMU must be less than or equal to RM");
constraint assert(RML <= RM, "Invalid value for RML: " ++
        "RML must be less than or equal to RM");
constraint assert(WU >= 1, "Invalid value for WU: " ++
        "WU must be greater than or equal to 1");
constraint assert(WM >= 1, "Invalid value for WM: " ++
        "WM must be greater than or equal to 1");
constraint assert(WL >= 1, "Invalid value for WL: " ++
        "WL must be greater than or equal to 1");
% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%  ____          __  _                _                   _                    _____       _      _
% |  _ \   ___  / _|(_) _ __    ___  | |     ___    ___  | | __ _   _  _ __   |_   _|__ _ | |__  | |  ___  ___
% | | | | / _ \| |_ | || '_ \  / _ \ | |    / _ \  / _ \ | |/ /| | | || '_ \    | | / _` || '_ \ | | / _ \/ __|
% | |_| ||  __/|  _|| || | | ||  __/ | |___| (_) || (_) ||   < | |_| || |_) |   | || (_| || |_) || ||  __/\__ \
% |____/  \___||_|  |_||_| |_| \___| |_____|\___/  \___/ |_|\_\ \__,_|| .__/    |_| \__,_||_.__/ |_| \___||___/
%                                                                     |_|
% define lookup tables

array[0..31] of int: round_permutation = array1d(0..31, [5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,0,1,2,3,4]);
array[0..31] of int: right_round_permutation = array1d(0..31, [27,28,29,30,31,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26]);
% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%   ____                    _                _         _           __                _____  _   _
%  / ___| ___   _ __   ___ | |_  _ __  __ _ (_) _ __  | |_  ___   / _|  ___   _ __  | ____|| | | |
% | |    / _ \ | '_ \ / __|| __|| '__|/ _` || || '_ \ | __|/ __| | |_  / _ \ | '__| |  _|  | | | |
% | |___| (_) || | | |\__ \| |_ | |  | (_| || || | | || |_ \__ \ |  _|| (_) || |    | |___ | |_| |
%  \____|\___/ |_| |_||___/ \__||_|   \__,_||_||_| |_| \__||___/ |_|   \___/ |_|    |_____| \___/
% Constraints for EU

array[0..RU, 0..63] of var 0..1: xu;
array[0..(RU - 1), 0..63] of var 0..1: yu;
array[0..(RU - 1), 0..31] of var 0..1: mm1;
array[0..(RU - 1), 0..15, 0..1] of var 0..1: pu;


% 第一层
constraint forall(round in 0..(RU -1),i in 0..31)(
    xor2(xu[round,round_permutation[i]],xu[round,i+32],mm1[round,i])
);
% s层
constraint forall(round in 0..(RU -1),i in 0..7)(
    sbox_diff_probabilistic(xu[round, 4*i], xu[round, 4*i + 1], xu[round, 4*i + 2], xu[round, 4*i + 3],
                            yu[round, 4*i], yu[round, 4*i + 1], yu[round, 4*i + 2], yu[round, 4*i + 3],
                            pu[round, i, 0], pu[round, i, 1])
    /\
    sbox_diff_probabilistic(mm1[round, 4*i], mm1[round, 4*i + 1], mm1[round, 4*i + 2], mm1[round, 4*i + 3],
                            yu[round, 4*i+32], yu[round, 4*i + 1+32], yu[round, 4*i + 2+32], yu[round, 4*i + 3+32],
                            pu[round, i+8, 0], pu[round, i+8, 1])
);
% 第三层
constraint forall(round in 0..(RU -1),i in 0..31)(
    xor2(yu[round,round_permutation[i]+32],yu[round,i],xu[round+1,i])
    /\
    equality(yu[round,i+32],xu[round+1,i+32])
);


% 输入非零
constraint sum(i in 0..63) (xu[0, i]) != 0;



% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%   ____                    _                _         _           __                _____  __  __
%  / ___| ___   _ __   ___ | |_  _ __  __ _ (_) _ __  | |_  ___   / _|  ___   _ __  | ____||  \/  |
% | |    / _ \ | '_ \ / __|| __|| '__|/ _` || || '_ \ | __|/ __| | |_  / _ \ | '__| |  _|  | |\/| |
% | |___| (_) || | | |\__ \| |_ | |  | (_| || || | | || |_ \__ \ |  _|| (_) || |    | |___ | |  | |
%  \____|\___/ |_| |_||___/ \__||_|   \__,_||_||_| |_| \__||___/ |_|   \___/ |_|    |_____||_|  |_|
% Constraints for EM

array[0..RM, 0..63] of var -1..1: xmu;
array[0..RM, 0..31] of var -1..1: xumm1;
array[0..(RM - 1), 0..63] of var -1..1: ymu;
array[0..(RM - 1), 0..15] of var 0..1: dmu;
array[0..(RM - 1), 0..15, 0..1] of var 0..1: pmu;

% 连接EM层和EU层
constraint forall(i in 0..63)
(
    xmu[0, i] = xu[RU, i]
);

% 第一层
constraint forall(round in 0..(RM -1),i in 0..31)(
    if round < RMU then(
      xor2(xmu[round,round_permutation[i]],xmu[round,i+32],xumm1[round,i])
    )
    else(
      xor2_inEM(xmu[round,round_permutation[i]],xmu[round,i+32],xumm1[round,i])
    )
    endif
);
% s层
constraint forall(round in 0..(RM -1),i in 0..7)(
    if round <RMU then(
        sbox_diff_probabilistic(xmu[round, 4*i], xmu[round, 4*i + 1], xmu[round, 4*i + 2], xmu[round, 4*i + 3],
                            ymu[round, 4*i], ymu[round, 4*i + 1], ymu[round, 4*i + 2], ymu[round, 4*i + 3],
                            pmu[round, i, 0], pmu[round, i, 1])
        /\
        sbox_diff_probabilistic(xumm1[round, 4*i], xumm1[round, 4*i + 1], xumm1[round, 4*i + 2],xumm1[round, 4*i + 3],
                                ymu[round, 4*i+32], ymu[round, 4*i + 1+32], ymu[round, 4*i + 2+32], ymu[round, 4*i + 3+32],
                                pmu[round, i+8, 0], pmu[round, i+8, 1])
    )
    else(
        sbox_diff_deterministic(xmu[round, 4*i], xmu[round, 4*i + 1], xmu[round, 4*i + 2], xmu[round, 4*i + 3],
                            ymu[round, 4*i], ymu[round, 4*i + 1], ymu[round, 4*i + 2], ymu[round, 4*i + 3],
                            )
        /\
        sbox_diff_deterministic(xumm1[round, 4*i], xumm1[round, 4*i + 1], xumm1[round, 4*i + 2], xumm1[round, 4*i + 3],
                                ymu[round, 4*i+32], ymu[round, 4*i + 1+32], ymu[round, 4*i + 2+32], ymu[round, 4*i + 3+32],
                                )
    )
    endif
);
% 第三层
constraint forall(round in 0..(RM -1),i in 0..31)(
    if round <RMU then(
        xor2(ymu[round,round_permutation[i]+32],ymu[round,i],xmu[round+1,i])
        /\
        equality(ymu[round,i+32],xmu[round+1,i+32])
    )
    else(
        xor2_inEM(ymu[round,round_permutation[i]+32],ymu[round,i],xmu[round+1,i])
        /\
        equality(ymu[round,i+32],xmu[round+1,i+32])
    )
    endif
);

% EM——EL层

array[0..RM, 0..63] of var -1..1: xml;
array[0..RM, 0..31] of var -1..1: xlmm1;
array[0..(RM - 1), 0..63] of var -1..1: yml;
array[0..(RM - 1), 0..15] of var 0..1: dml;
array[0..(RM - 1), 0..15, 0..1] of var 0..1: pml;


% 第一层
constraint forall(round in 0..(RM -1),i in 0..31)(
    if round < (RM - RML) then(
      xor2_inEM(xml[round,right_round_permutation[i]+32],xlmm1[round,i],xml[round,i])
    )
    else(
      xor2(xml[round,right_round_permutation[i]+32],xlmm1[round,i],xml[round,i])
    )
    endif
);
% s层
constraint forall(round in 0..(RM -1),i in 0..7)(
    if round >= (RM - RML) then(
        sbox_inv_lin_probabilistic(
                            yml[round, 4*i], yml[round, 4*i + 1], yml[round, 4*i + 2], yml[round, 4*i + 3],
                            xlmm1[round, 4*i], xlmm1[round, 4*i + 1], xlmm1[round, 4*i + 2], xlmm1[round, 4*i + 3],
                            pml[round, i, 0], pml[round, i, 1])
        /\
        sbox_inv_lin_probabilistic(
                                yml[round, 4*i+32], yml[round, 4*i + 1+32], yml[round, 4*i + 2+32], yml[round, 4*i + 3+32],
                                xml[round, 4*i+32], xml[round, 4*i + 1+32], xml[round, 4*i + 2+32],xml[round, 4*i + 3+32],
                                pml[round, i+8, 0], pml[round, i+8, 1])
    )
    else(
        sbox_inv_lin_deterministic(
                                yml[round, 4*i], yml[round, 4*i + 1], yml[round, 4*i + 2], yml[round, 4*i + 3],
                                xlmm1[round, 4*i], xlmm1[round, 4*i + 1], xlmm1[round, 4*i + 2], xlmm1[round, 4*i + 3]
                            )
        /\
        sbox_inv_lin_deterministic(yml[round, 4*i+32], yml[round, 4*i + 1+32], yml[round, 4*i + 2+32], yml[round, 4*i + 3+32],
                                xml[round, 4*i+32], xml[round, 4*i + 1+32], xml[round, 4*i + 2+32],xml[round, 4*i + 3+32],
                                )
    )
    endif
);
% 第三层
constraint forall(round in 0..(RM -1),i in 0..31)(
     if round >= (RM - RML) then(
        xor2(yml[round,right_round_permutation[i]],xml[round+1,i+32],yml[round,i+32])
        /\
        equality(yml[round,i],xml[round+1,i])
    )
    else(
        xor2_inEM(yml[round,right_round_permutation[i]],xml[round+1,i+32],yml[round,i+32])
        /\
        equality(yml[round,i],xml[round+1,i])
    )
    endif
);




% Encode the active S-boxes (in the level of word)
constraint forall(r in 0..(RM - 1), i in 0..15)
(
    if (ymu[r, 4*i] != 0 \/ ymu[r, 4*i + 1] != 0 \/ ymu[r, 4*i + 2] != 0 \/ ymu[r, 4*i + 3] != 0) then
    (
        dmu[r, i] = 1
    ) else
    (
        dmu[r, i] = 0
    ) endif
);

constraint forall(r in 0..(RM - 1), i in 0..15)
(
    if (yml[r, 4*i] != 0 \/ yml[r, 4*i + 1] != 0 \/ yml[r, 4*i + 2] != 0 \/ yml[r, 4*i + 3] != 0) then
    (
        dml[r, i] = 1
    ) else
    (
        dml[r, i] = 0
    ) endif
);

% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%   ____                    _                _         _           __                _____  _
%  / ___| ___   _ __   ___ | |_  _ __  __ _ (_) _ __  | |_  ___   / _|  ___   _ __  | ____|| |
% | |    / _ \ | '_ \ / __|| __|| '__|/ _` || || '_ \ | __|/ __| | |_  / _ \ | '__| |  _|  | |
% | |___| (_) || | | |\__ \| |_ | |  | (_| || || | | || |_ \__ \ |  _|| (_) || |    | |___ | |___
%  \____|\___/ |_| |_||___/ \__||_|   \__,_||_||_| |_| \__||___/ |_|   \___/ |_|    |_____||_____|
% constraints for EL

array[0..RL, 0..63] of var 0..1: xl;
array[0..RL, 0..31] of var 0..1: xlmm2;
array[0..(RL - 1), 0..63] of var 0..1: yl;
array[0..(RL - 1), 0..15, 0..1] of var 0..1: pl;

% 连接EM和EL层
constraint forall(i in 0..63)
(
    xml[RM, i] = xl[0, i]
);

% 第一层
constraint forall(round in 0..(RL -1),i in 0..31)(
   xor2(xl[round,i],xl[round,right_round_permutation[i]+32],xlmm2[round,i])

);
% s层
constraint forall(round in 0..(RL -1),i in 0..7)(
        sbox_inv_lin_probabilistic(
                            xlmm2[round, 4*i], xlmm2[round, 4*i + 1], xlmm2[round, 4*i + 2], xlmm2[round, 4*i + 3],
                            yl[round, 4*i], yl[round, 4*i + 1], yl[round, 4*i + 2], yl[round, 4*i + 3],
                            pl[round, i, 0], pl[round, i, 1])
        /\
        sbox_inv_lin_probabilistic(
                                xl[round, 4*i+32], xl[round, 4*i + 1+32], xl[round, 4*i + 2+32],xl[round, 4*i + 3+32],
                                yl[round, 4*i+32], yl[round, 4*i + 1+32], yl[round, 4*i + 2+32],yl[round, 4*i + 3+32],
                                pl[round, i+8, 0], pl[round, i+8, 1])
);
% 第三层
constraint forall(round in 0..(RL -1),i in 0..31)(
        xor2(yl[round,right_round_permutation[i]],yl[round,i+32],xl[round+1,i+32])
        /\
        equality(yl[round,i],xl[round+1,i])
);

% 输出不为全零
constraint sum(i in 0..63)(xl[RL, i]) != 0;

% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%  ____                           _       ____   _                _
% / ___|   ___   __ _  _ __  ___ | |__   / ___| | |_  _ __  __ _ | |_  ___   __ _  _   _
% \___ \  / _ \ / _` || '__|/ __|| '_ \  \___ \ | __|| '__|/ _` || __|/ _ \ / _` || | | |
%  ___) ||  __/| (_| || |  | (__ | | | |  ___) || |_ | |  | (_| || |_|  __/| (_| || |_| |
% |____/  \___| \__,_||_|   \___||_| |_| |____/  \__||_|   \__,_| \__|\___| \__, | \__, |
%                                                                           |___/  |___/
% Search strategy
% ann: search_ann;
% search_ann = seq_search([
%     int_search([yl[RL - 1, i] | i in 0..63], indomain_median, complete)]);

% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%   ___   _      _              _    _               _____                     _    _
%  / _ \ | |__  (_)  ___   ___ | |_ (_)__   __ ___  |  ___|_   _  _ __    ___ | |_ (_)  ___   _ __
% | | | || '_ \ | | / _ \ / __|| __|| |\ \ / // _ \ | |_  | | | || '_ \  / __|| __|| | / _ \ | '_ \
% | |_| || |_) || ||  __/| (__ | |_ | | \ V /|  __/ |  _| | |_| || | | || (__ | |_ | || (_) || | | |
%  \___/ |_.__/_/ | \___| \___| \__||_|  \_/  \___| |_|    \__,_||_| |_| \___| \__||_| \___/ |_| |_|
%             |__/
% some artificial constraints to control the input and output masks
var 0..64: PU;
var 0..64: QL;
var 0..(64*RM + 1000): CMB;
var 0..(64 + 1000): CMW;
var 0..64: PMU;
var 0..64: QML;
var 0..(64 + 1000): result;

constraint PU = sum(r in 0..(RU - 1), i in 0..15)(3*pu[r, i, 0] + 2*pu[r, i, 1]);
constraint PMU = sum(r in 0..(RM - 1), i in 0..15)(3*pmu[r, i, 0] + 2*pmu[r, i, 1]);
constraint QL = sum(r in 0..(RL - 1), i in 0..15)(4*pl[r, i, 0] + 2*pl[r, i, 1]);
%constraint QML = sum(r in 0..(RM - 1), i in 0..15)(4*pml[r, i, 0] + 2*pml[r, i, 1]);
%constraint CMB = 1*sum(r in 0..(RM - 1), i in 0..63)(
%                bool2int(ymu[r, i] = -1 /\ yml[r, i] = -1))
%                +
%                1*sum(r in 0..(RM - 1), i in 0..63)(
%                bool2int(ymu[r, i] = -1 /\ yml[r, i] = 1))
%                +
%                1*sum(r in 0..(RM - 1), i in 0..63)(
%                bool2int(ymu[r, i] = 1 /\ yml[r, i] = -1));
%                % +
%                % 1*sum(r in 0..(RM - 1), i in 0..63)(
%                % bool2int(xmu[r, i] = -1 /\ xml[r, i] = -1))
%                % +
%                % 1*sum(r in 0..(RM - 1), i in 0..63)(
%                % bool2int(xmu[r, i] = -1 /\ xml[r, i] = 1))
%                % +
%                % 1*sum(r in 0..(RM - 1), i in 0..63)(
%                % bool2int(xmu[r, i] = 1 /\ xml[r, i] = -1));
constraint CMW = sum(r in 0..(RM - 1), i in 0..15)(bool2int(dmu[r, i] + dml[r, i] = 2));
constraint result = WU*PU + WM*PMU + WM*CMW + WM*QML + WL*QL;
constraint PU <= 7;
constraint CMW<= 17;
constraint QL <= 14;
% solve :: restart_constant(10000)
%       :: search_ann minimize PU + CMB + QL;

% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%     _                 _  _  _                       _____                     _    _
%    / \   _   _ __  __(_)| |(_)  __ _  _ __  _   _  |  ___|_   _  _ __    ___ | |_ (_)  ___   _ __   ___
%   / _ \ | | | |\ \/ /| || || | / _` || '__|| | | | | |_  | | | || '_ \  / __|| __|| | / _ \ | '_ \ / __|
%  / ___ \| |_| | >  < | || || || (_| || |   | |_| | |  _| | |_| || | | || (__ | |_ | || (_) || | | |\__ \
% /_/   \_\\__,_|/_/\_\|_||_||_| \__,_||_|    \__, | |_|    \__,_||_| |_| \___| \__||_| \___/ |_| |_||___/
%                                             |___/
% auxiliary functions

predicate sbox_diff_probabilistic(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3,
                                  var 0..1: b0, var 0..1: b1, var 0..1: b2, var 0..1: b3,
                                  var 0..1: p0, var 0..1: p1) =
    % Simplifying the MILP/SAT constraints ...
    % Time used to simplify the constraints: 0.03 seconds
    % Number of constraints: 54
    % Input:	a0||a1||a2||a3; a0: msb
    % Output:	b0||b1||b2||b3; b0: msb
    % Weight: 3.0000 p0 + 2.0000 p1
     - p0 - p1 >= -1
     /\
     a0 - b1 - b2 - b3 >= -2
     /\
     - a0 + b1 + b2 + b3 >= 0
     /\
     a0 + a1 - a3 + p0 >= 0
     /\
     a0 + a1 - b1 + p0 >= 0
     /\
     b0 + b1 - b3 + p0 >= 0
     /\
     - a3 + b0 + b3 + p0 >= 0
     /\
     b0 - b1 + b3 + p0 >= 0
     /\
     a0 + a2 + a3 - p1 >= 0
     /\
     a1 + a3 - b0 + p1 >= 0
     /\
     - a0 + b1 + b3 + p1 >= 0
     /\
     - a1 - a2 - a3 + b0 - b2 >= -3
     /\
     a1 + a3 - b0 + b1 - b3 >= -1
     /\
     b0 + b1 + b2 + b3 - p0 >= 0
     /\
     - a1 + a2 - a3 - b1 + p0 >= -2
     /\
     a0 + a2 + a3 - b2 + p0 >= 0
     /\
     - a0 + a2 - b0 - b2 + p0 >= -2
     /\
     a1 - b0 - b1 + b2 + p0 >= -1
     /\
     - a1 + a2 - a3 - b3 + p0 >= -2
     /\
     - a1 + a3 + b2 - b3 + p0 >= -1
     /\
     - a3 - b1 + b2 - b3 + p0 >= -2
     /\
     - a1 + a3 + b1 + b3 + p0 >= 0
     /\
     a0 - a1 - a3 - b0 + p1 >= -2
     /\
     - a0 + a3 - b0 + b1 + p1 >= -1
     /\
     - a1 - a3 - b1 - b3 + p1 >= -3
     /\
     a1 + a3 - b1 - b3 + p1 >= -1
     /\
     - a0 + a1 - b0 + b3 + p1 >= -1
     /\
     - a1 - a3 + b1 + b3 + p1 >= -1
     /\
     - a0 + a1 - a3 - b0 + b1 - b2 >= -3
     /\
     a0 - a1 + a3 - b0 + b1 - b2 >= -2
     /\
     a0 + a1 - a3 - b0 - b2 + b3 >= -2
     /\
     - a0 + a3 - b0 - b1 - b2 + b3 >= -3
     /\
     - a1 - a2 + a3 - b0 - b1 + p0 >= -3
     /\
     a1 + a3 + b0 - b1 - b2 + p0 >= -1
     /\
     - a0 - a2 - a3 + b1 - b3 + p0 >= -3
     /\
     a1 - a3 - b0 - b2 - b3 + p0 >= -3
     /\
     - a0 - a1 - a3 - b1 + b3 + p0 >= -3
     /\
     a0 - a2 - a3 + b1 + b3 + p0 >= -1
     /\
     - a0 + a1 - a2 + b0 - b1 + p1 >= -2
     /\
     - a0 - a2 + a3 + b0 - b3 + p1 >= -2
     /\
     a3 - b0 - b1 + b2 + b3 + p1 >= -1
     /\
     a0 + a1 - a2 - a3 + b1 + b2 - b3 >= -2
     /\
     a0 + a1 - a2 + a3 + b0 + b1 + b3 >= 0
     /\
     a0 - a1 - a2 + a3 - b1 + b2 + b3 >= -2
     /\
     - a0 - a1 + a2 + a3 + b0 - b1 + p1 >= -2
     /\
     - a1 + a2 + a3 + b0 - b1 - b2 + p1 >= -2
     /\
     - a0 + a1 + a2 - a3 + b0 - b3 + p1 >= -2
     /\
     a1 + a2 - a3 + b0 - b2 - b3 + p1 >= -2
     /\
     a1 - a3 - b0 + b1 + b2 - b3 + p1 >= -2
     /\
     a0 + a1 + a2 + a3 + b0 - p0 + p1 >= 0
     /\
     a0 + a2 + a3 - b2 - b3 >= -1
     /\
     - a2 - a3 + b0 + b2 + b3 >= -1
     /\
     a0 + a1 + a2 - b1 - b2 >= -1
     /\
     - a1 - a2 + b0 + b1 + b2 >= -1
    ;

predicate sbox_diff_deterministic(var -1..1: x3, var -1..1: x2, var -1..1: x1, var -1..1: x0, var -1..1: y3, var -1..1: y2, var -1..1: y1, var -1..1: y0) =
    if (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 0)
    elseif (x3 == 0 /\ x2 == 1 /\ x1 == 1 /\ x0 == 1) then (y3 == 1 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 1 /\ x2 == 1 /\ x1 == 1 /\ x0 == 1) then (y3 == 1 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    else (y3 = -1 /\ y2 = -1 /\ y1 = -1 /\ y0 = -1)
    endif
;


predicate sbox_inv_lin_probabilistic(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3,
                                     var 0..1: b0, var 0..1: b1, var 0..1: b2, var 0..1: b3,
                                     var 0..1: p0, var 0..1: p1) =
    % Simplifying the MILP/SAT constraints ...
    % Time used to simplify the constraints: 0.01 seconds
    % Number of constraints: 49
    % Input:	a0||a1||a2||a3; a0: msb
    % Output:	b0||b1||b2||b3; b0: msb
    % Weight: 4.0000 p0 + 2.0000 p1
   - p0 - p1 >= -1
    /\
    a1 + a2 + a3 - p0 >= 0
        /\
    b1 + b2 + b3 - p0 >= 0
        /\
    - a1 + a2 - a3 + p1 >= -1
        /\
    - b1 + b2 - b3 + p1 >= -1
        /\
    - a1 + a2 - a3 - b0 + b2 >= -2
        /\
    a1 + a2 - b0 - b1 + p0 >= -1
        /\
    a1 + a3 - b0 - b1 + p0 >= -1
        /\
    a1 - a2 - a3 - b2 + p0 >= -2
        /\
    a0 - a1 + a3 - b2 + p0 >= -1
        /\
    a0 - a2 - b0 - b2 + p0 >= -2
        /\
    - a0 - a2 + b0 - b2 + p0 >= -2
        /\
    a0 + a2 + b0 - b2 + p0 >= 0
        /\
    - a0 - a1 + a2 + b2 + p0 >= -1
        /\
    a0 - a2 + b0 + b2 + p0 >= 0
        /\
    a0 + a1 + b1 - b3 + p0 >= 0
        /\
    a3 - b0 - b2 - b3 + p0 >= -2
        /\
    a2 - b0 + b2 - b3 + p0 >= -1
        /\
    - a1 + a3 + b0 + b3 + p0 >= 0
        /\
    - a3 + b0 + b1 + b3 + p0 >= 0
        /\
    - a1 - a2 - b2 + b3 + p0 >= -2
        /\
    - a0 - a3 + b2 + b3 + p0 >= -1
        /\
    - a0 + a1 + a2 + a3 + p1 >= 0
        /\
    a1 - a2 - a3 + b2 + p1 >= -1
        /\
    - a1 - a2 + a3 + b2 + p1 >= -1
        /\
    - a1 - a3 - b1 - b3 + p1 >= -3
        /\
    a2 + b1 - b2 - b3 + p1 >= -1
        /\
    a2 - b1 - b2 + b3 + p1 >= -1
        /\
    - b0 + b1 + b2 + b3 + p1 >= 0
        /\
    a1 - a2 + a3 - b1 - b2 - b3 >= -3
        /\
    a0 - a1 - a3 - b1 + b2 - b3 >= -3
        /\
    - a1 - a2 - a3 + b1 - b2 + b3 >= -3
        /\
    - a0 - a1 + a3 + b0 - b1 + p0 >= -2
        /\
    - a0 + a1 - a3 + b0 + b2 + p0 >= -1
        /\
    - a1 - a3 - b0 - b1 + b2 + p0 >= -3
        /\
    - a0 - a2 + a3 + b1 + b2 + p0 >= -1
        /\
    - a1 + a3 + b0 + b1 + b2 + p0 >= 0
        /\
    - a0 + a2 - a3 - b1 - b3 + p0 >= -3
        /\
    - a1 - a2 - a3 + b1 - b3 + p0 >= -3
        /\
    a1 + b0 + b1 - b2 - b3 + p0 >= -1
        /\
    a0 - a1 - b0 - b1 + b3 + p0 >= -2
        /\
    a0 + a1 + b0 - b1 + b3 + p0 >= 0
        /\
    - a1 - a2 + a3 + b1 + b3 + p0 >= -1
        /\
    - a0 + a2 - b0 + b1 + b3 + p0 >= -1
        /\
    a1 + a2 - b0 - b2 + b3 + p0 >= -1
        /\
    a3 + b0 - b1 - b2 + b3 + p0 >= -1
        /\
    - a0 + a1 - a2 + b2 + b3 + p0 >= -1
        /\
    a0 - a3 - b0 + b1 - b3 - p1 >= -3
        /\
    a1 - a2 - a3 + b1 + b3 - p1 >= -2
        /\
    a1 + a3 + b1 - b2 + b3 + p1 >= 0
        /\
    a1 + a2 + a3 + b1 + b2 + b3 + p0 - p1 >= 0
        /\
    a1 + a2 + a3 + b0 - b1 + b2 - b3 + p0 - p1 >= -2
    ;

predicate sbox_inv_lin_deterministic(var -1..1: x3, var -1..1: x2, var -1..1: x1, var -1..1: x0, var -1..1: y3, var -1..1: y2, var -1..1: y1, var -1..1: y0) =
    if (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 0)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 1 /\ x2 == 1 /\ x1 == 0 /\ x0 == 1) then (y3 == -1 /\ y2 == -1 /\ y1 == 1 /\ y0 == -1)
    else (y3 = -1 /\ y2 = -1 /\ y1 = -1 /\ y0 = -1)
    endif
;


predicate xor2(var 0..1: a0, var 0..1: a1, var 0..1: b0) =
    % Generate the constraints of a XOR with 2 inputssage: sb = SboxAnalyzer(sb)
    % sage: sb
    % (0, 1, 1, 0)
    % sage: cnf, milp = sb.minimized_diff_constraints()
    % Simplifying the MILP/SAT constraints ...
    % Time used to simplify the constraints: 0.00 seconds
    % Number of constraints: 4
    % Input:	a0||a1; a0: msb
    % Output:	b0; b0: msb
    % Weight: 0
    % sage: milp
    % ['- a0 + a1 + b0 >= 0',
    % 'a0 - a1 + b0 >= 0',
    % 'a0 + a1 - b0 >= 0',
    % '- a0 - a1 - b0 >= -2']
    - a0 + a1 + b0 >= 0
    /\
    a0 - a1 + b0 >= 0
    /\
    a0 + a1 - b0 >= 0
    /\
    - a0 - a1 - b0 >= -2;
predicate xor2_inEM(var -1..1: a, var -1..1: b, var -1..1: c) =
    if (a == -1 \/ b == -1) then (c == -1)
    else (c = (a + b) mod 2)
    endif;

predicate equality(var -1..1: a, var -1..1: b) =
    a = b;
