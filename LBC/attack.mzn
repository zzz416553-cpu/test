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
array[0..15] of int: p1 = array1d(0..15, [3,6,9,4,7,2,13,14,11,0,1,12,15,10,5,8]);
array[0..15] of int: p2 = array1d(0..15, [11,8,0,4,13,5,14,3,12,15,2,10,7,1,9,6]);
%array[0..15] of int: p1 = array1d(0..15, [12,9,6,11,8,13,2,1,4,15,14,3,0,5,10,7]);
%array[0..15] of int: p2 = array1d(0..15, [4,7,15,11,2,10,1,12,3,0,13,5,8,14,6,9]);
array[0..15] of int: p7 = array1d(0..15, [7,8,9,10,11,12,13,14,15,0,1,2,3,4,5,6]);
% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%   ____                    _                _         _           __                _____  _   _
%  / ___| ___   _ __   ___ | |_  _ __  __ _ (_) _ __  | |_  ___   / _|  ___   _ __  | ____|| | | |
% | |    / _ \ | '_ \ / __|| __|| '__|/ _` || || '_ \ | __|/ __| | |_  / _ \ | '__| |  _|  | | | |
% | |___| (_) || | | |\__ \| |_ | |  | (_| || || | | || |_ \__ \ |  _|| (_) || |    | |___ | |_| |
%  \____|\___/ |_| |_||___/ \__||_|   \__,_||_||_| |_| \__||___/ |_|   \___/ |_|    |_____| \___/
% Constraints for EU

array[0..RU, 0..31] of var 0..1: xu;
array[0..(RU - 1), 0..31] of var 0..1: yu;
array[0..(RU - 1), 0..15] of var 0..1: mm1;
array[0..(RU - 1), 0..15] of var 0..1: mm2;
array[0..(RU - 1), 0..3, 0..1] of var 0..1: pu;


% 第一层
constraint forall(round in 0..(RU -1),i in 0..15)(
   equality(mm1[round,i],xu[round,p7[i]+16])
);
% s层
constraint forall(round in 0..(RU -1),i in 0..3)(
    sbox_diff_probabilistic(mm1[round, 4*i], mm1[round, 4*i + 1], mm1[round, 4*i + 2], mm1[round, 4*i + 3],
                            yu[round, 4*i], yu[round, 4*i + 1], yu[round, 4*i + 2], yu[round, 4*i + 3],
                            pu[round, i, 0], pu[round, i, 1])
);
% 第三层
constraint forall(round in 0..(RU -1),i in 0..15)(
    xor2(yu[round,i],xu[round,i],mm2[round,i])
    /\
    equality(mm2[round,i],xu[round+1,p1[15-i]+16])
    /\
    equality(xu[round,i+16],xu[round+1,p2[15-i]])
);

% 输入非零
constraint sum(i in 0..31) (xu[0, i]) != 0;


% #############################################################################################################################################
% #############################################################################################################################################
% #############################################################################################################################################
%   ____                    _                _         _           __                _____  __  __
%  / ___| ___   _ __   ___ | |_  _ __  __ _ (_) _ __  | |_  ___   / _|  ___   _ __  | ____||  \/  |
% | |    / _ \ | '_ \ / __|| __|| '__|/ _` || || '_ \ | __|/ __| | |_  / _ \ | '__| |  _|  | |\/| |
% | |___| (_) || | | |\__ \| |_ | |  | (_| || || | | || |_ \__ \ |  _|| (_) || |    | |___ | |  | |
%  \____|\___/ |_| |_||___/ \__||_|   \__,_||_||_| |_| \__||___/ |_|   \___/ |_|    |_____||_|  |_|
% Constraints for EM

array[0..RM, 0..31] of var -1..1: xmu;
array[0..RM, 0..15] of var -1..1: xumm1;
array[0..RM, 0..15] of var -1..1: xumm2;
array[0..(RM - 1), 0..15] of var -1..1: ymu;
array[0..(RM - 1), 0..3] of var 0..1: dmu;
array[0..(RM - 1), 0..3, 0..1] of var 0..1: pmu;

% 连接EM层和EU层
constraint forall(i in 0..31)
(
    xmu[0, i] = xu[RU, i]
);
%constraint forall(i in 0..31) (xl[0, i] = xl[RL, i]);
% 第一层
constraint forall(round in 0..(RM -1),i in 0..15)(
   equality(xumm1[round,i],xmu[round,p7[i]+16])
);
% s层
constraint forall(round in 0..(RM -1),i in 0..3)(
   sbox_diff_deterministic(xumm1[round, 4*i], xumm1[round, 4*i + 1], xumm1[round, 4*i + 2], xumm1[round, 4*i + 3],
                            ymu[round, 4*i], ymu[round, 4*i + 1], ymu[round, 4*i + 2], ymu[round, 4*i + 3],
                           )
);
% 第三层
constraint forall(round in 0..(RM -1),i in 0..15)(
    xor2_inEM(ymu[round,i],xmu[round,i],xumm2[round,i])
    /\
    equality(xumm2[round,i],xmu[round+1,p1[15-i]+16])
    /\
    equality(xmu[round,i+16],xmu[round+1,p2[15-i]])
);


% EM——EL层

array[0..RM, 0..31] of var -1..1: xml;
array[0..RM, 0..15] of var -1..1: xlmm1;
array[0..RM, 0..15] of var -1..1: xlmm2;
array[0..RM, 0..15] of var -1..1: xlmm3;
array[0..(RM - 1), 0..31] of var -1..1: yml;
array[0..(RM - 1), 0..3] of var 0..1: dml;
array[0..(RM - 1), 0..3, 0..1] of var 0..1: pml;


% 第一层
constraint forall(round in 0..(RM -1),i in 0..15)(
    xor2_inEM(xlmm1[round,i],xlmm2[round,i],xml[round,i+16])
    /\
    equality(xlmm2[round,p7[i]],xlmm3[round,i])
);
% s层
constraint forall(round in 0..(RM -1),i in 0..3)(
   sbox_inv_lin_deterministic(
                            yml[round, 4*i], yml[round, 4*i + 1], yml[round, 4*i + 2], yml[round, 4*i + 3],
                            xlmm3[round, 4*i], xlmm3[round, 4*i + 1], xlmm3[round, 4*i + 2], xlmm3[round, 4*i + 3],
                           )
);
% 第三层
constraint forall(round in 0..(RM -1),i in 0..15)(
    equality(yml[round,i],xml[round,i])
    /\
    equality(xml[round,i],xml[round+1,p1[15-i]+16])
    /\
    equality(xlmm1[round,i],xml[round+1,p2[15-i]])
);



% Encode the active S-boxes (in the level of word)
constraint forall(r in 0..(RM - 1), i in 0..3)
(
    if (ymu[r, 4*i] != 0 \/ ymu[r, 4*i + 1] != 0 \/ ymu[r, 4*i + 2] != 0 \/ ymu[r, 4*i + 3] != 0) then
    (
        dmu[r, i] = 1
    ) else
    (
        dmu[r, i] = 0
    ) endif
);

constraint forall(r in 0..(RM - 1), i in 0..3)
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

array[0..RL, 0..31] of var 0..1: xl;
array[0..RL, 0..15] of var 0..1: l1;
array[0..RL, 0..15] of var 0..1: l2;
array[0..RL, 0..15] of var 0..1: l3;
array[0..(RL - 1), 0..31] of var 0..1: yl;
array[0..(RL - 1), 0..3, 0..1] of var 0..1: pl;

% 连接EM和EL层
constraint forall(i in 0..31)
(
    xml[RM, i] = xl[0, i]
);

% 第一层
constraint forall(round in 0..(RL -1),i in 0..15)(
    xor2(l1[round,i],l2[round,i],xl[round,i+16])
    /\
    equality(l2[round,p7[i]],l3[round,i])
);
% s层
constraint forall(round in 0..(RL -1),i in 0..3)(
  sbox_inv_lin_probabilistic(
                            yl[round, 4*i], yl[round, 4*i + 1], yl[round, 4*i + 2], yl[round, 4*i + 3],
                            l3[round, 4*i], l3[round, 4*i + 1], l3[round, 4*i + 2], l3[round, 4*i + 3],
                            pl[round, i, 0], pl[round, i, 1])
);
% 第三层
constraint forall(round in 0..(RL -1),i in 0..15)(
    equality(yl[round,i],xl[round,i])
    /\
    equality(xl[round,i],xl[round+1,p1[15-i]+16])
    /\
    equality(l1[round,i],xl[round+1,p2[15-i]])
);


% 输出不为全零
constraint sum(i in 0..31)(xl[RL, i]) != 0;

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
var 0..32: PU;
var 0..32: QL;
var 0..(64*RM + 1000): CMB;
var 0..(64 + 1000): CMW;
var 0..64: PMU;
var 0..64: QML;

constraint PU = sum(r in 0..(RU - 1), i in 0..3)(3*pu[r, i, 0] + 2*pu[r, i, 1]);
constraint PMU = sum(r in 0..(RM - 1), i in 0..3)(3*pmu[r, i, 0] + 2*pmu[r, i, 1]);
constraint QL = sum(r in 0..(RL - 1), i in 0..3)(4*pl[r, i, 0] + 2*pl[r, i, 1]);
constraint QML = sum(r in 0..(RM - 1), i in 0..3)(4*pml[r, i, 0] + 2*pml[r, i, 1]);
constraint CMB = 1*sum(r in 0..(RM - 1), i in 0..15)(
                bool2int(ymu[r, i] = -1 /\ yml[r, i] = -1))
                +
                1*sum(r in 0..(RM - 1), i in 0..15)(
                bool2int(ymu[r, i] = -1 /\ yml[r, i] = 1))
                +
                1*sum(r in 0..(RM - 1), i in 0..15)(
                bool2int(ymu[r, i] = 1 /\ yml[r, i] = -1));
                % +
                % 1*sum(r in 0..(RM - 1), i in 0..63)(
                % bool2int(xmu[r, i] = -1 /\ xml[r, i] = -1))
                % +
                % 1*sum(r in 0..(RM - 1), i in 0..63)(
                % bool2int(xmu[r, i] = -1 /\ xml[r, i] = 1))
                % +
                % 1*sum(r in 0..(RM - 1), i in 0..63)(
                % bool2int(xmu[r, i] = 1 /\ xml[r, i] = -1));
constraint CMW = sum(r in 0..(RM - 1), i in 0..3)(bool2int(dmu[r, i] + dml[r, i] = 2));

solve minimize WU*PU + WM*PMU + WM*CMW + WM*QML + WL*QL;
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
     - a3 - b1 + p0 >= -1
     /\
     - a0 + p0 + p1 >= 0
     /\
     - a0 + a1 + a2 + b1 >= 0
     /\
     a2 + a3 + b1 - b2 >= 0
     /\
     - a2 + b0 + b1 + b2 >= 0
     /\
     a1 + a2 + a3 - b3 >= 0
     /\
     a0 + a2 - b1 + b3 >= 0
     /\
     - a3 + b0 + b1 + b3 >= 0
     /\
     - a1 + a2 - b1 + p0 >= -1
     /\
     a0 - b0 - b1 + p0 >= -1
     /\
     - a2 - b0 + b1 + p0 >= -1
     /\
     - a1 - b1 - b2 + p0 >= -2
     /\
     a1 - a2 + b2 + p0 >= 0
     /\
     b0 - b2 - b3 + p0 >= -1
     /\
     - a1 + a2 + b1 + p1 >= 0
     /\
     a3 + b3 - p0 + p1 >= 0
     /\
     a1 + a3 - b1 - b2 - b3 >= -2
     /\
     - a1 - a2 + a3 + b2 - b3 >= -2
     /\
     a0 - a1 - a3 - b3 + p0 >= -2
     /\
     - a0 - a2 + b0 - b1 - p1 >= -3
     /\
     - a3 - b0 + b2 - b3 - p1 >= -3
     /\
     - a0 - a1 + a2 + b3 - p1 >= -2
     /\
     a2 + a3 + b1 + b3 - p1 >= 0
     /\
     a0 + a1 + a2 - a3 + p1 >= 0
     /\
     a3 - b0 + b1 + b2 + p1 >= 0
     /\
     a0 - a2 + b0 + b3 + p1 >= 0
     /\
     a0 + a1 - a3 + b0 - b1 + b2 >= -1
     /\
     - a0 - a1 + a2 - a3 - b1 - b3 >= -4
     /\
     a0 + a1 - b0 - b1 - b2 - b3 >= -3
     /\
     - a0 - a2 - a3 - b0 - b1 + b3 >= -4
     /\
     - a3 - b0 + b1 - b2 - b3 + p1 >= -3
     /\
     - a0 - a1 - a3 - b0 - b1 - b2 - b3 >= -6
     /\
     - a0 - a1 - a3 + b0 - b1 + b2 - b3 >= -4
     /\
     a0 - a1 - a2 - a3 + b0 - b1 - b2 >= -4
     /\
     a0 - a1 - a2 - b0 - b1 + b2 - b3 >= -4
     /\
     - a0 + a1 - a2 + b0 - b1 - b2 - b3 >= -4
     /\
     - a0 + a1 - a2 - a3 - b0 - b1 + b2 >= -4
    ;

predicate sbox_diff_deterministic(var -1..1: x3, var -1..1: x2, var -1..1: x1, var -1..1: x0, var -1..1: y3, var -1..1: y2, var -1..1: y1, var -1..1: y0) =
    if (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 0)
    elseif (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 1) then (y3 == -1 /\ y2 == 0 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 0 /\ x2 == 1 /\ x1 == 0 /\ x0 == 0) then (y3 == -1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 1)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == -1 /\ y2 == 1 /\ y1 == -1 /\ y0 == 0)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 1) then (y3 == -1 /\ y2 == 1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 1 /\ x2 == 1 /\ x1 == 0 /\ x0 == 0) then (y3 == -1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 1)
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
     a0 + a1 - p0 >= 0
      /\
     a0 + a1 - a2 + b2 >= 0
      /\
     a0 + a1 + a3 - b3 >= 0
      /\
     a0 - a1 + b0 + b3 >= 0
      /\
     a0 - a1 - b0 + p0 >= -1
      /\
     - a0 + b0 + b1 + p0 >= 0
      /\
     - a0 + a1 - b2 + p0 >= -1
      /\
     a1 + a2 - b2 + p0 >= 0
      /\
     - a0 + b0 - b2 + p0 >= -1
      /\
     a2 + b1 - b2 + p0 >= 0
      /\
     - a1 - b0 + b2 + p0 >= -1
      /\
     a3 - b0 + b2 - p1 >= -1
      /\
     a0 + a1 - a2 + p1 >= 0
      /\
     a1 - b0 + b2 + p1 >= 0
      /\
     - a0 + b0 + b2 + p1 >= 0
      /\
     a0 + b0 - b3 + p1 >= 0
      /\
     - a0 + a1 - a2 + b1 + p0 >= -1
      /\
     - a1 - a2 - b1 - b2 + p0 >= -3
      /\
     a0 + b0 - b1 + b2 + p0 >= 0
      /\
     - a3 + b0 + b2 + b3 + p0 >= 0
      /\
     a1 + b0 + b1 + b2 - p1 >= 0
      /\
     - a0 - a1 + a3 - b3 - p1 >= -3
      /\
     a1 - a3 + b0 - b3 - p1 >= -2
      /\
     - a3 - b0 - b2 + b3 - p1 >= -3
      /\
     - a0 - a1 - b0 - b2 + p1 >= -3
      /\
     - a0 + a1 + a2 - b0 - b1 + p0 >= -2
    ;

predicate sbox_inv_lin_deterministic(var -1..1: x3, var -1..1: x2, var -1..1: x1, var -1..1: x0, var -1..1: y3, var -1..1: y2, var -1..1: y1, var -1..1: y0) =
    if (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 0)
    elseif (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 1) then (y3 == 0 /\ y2 == 1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 0 /\ x2 == 1 /\ x1 == 0 /\ x0 == 0) then (y3 == 1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 0)
    elseif (x3 == 0 /\ x2 == 1 /\ x1 == 0 /\ x0 == 1) then (y3 == 1 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 1) %3/5的概率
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
