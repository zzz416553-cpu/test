
int: blocksize;
int: RU;
int: RMU;
int: RM;
int: RML;
int: RL;
int: WU;
int: WM;
int: WL;
int: halfblocksize = blocksize div 2;

constraint assert(blocksize = 64, "Invalid value for blocksize: " ++
        "blocksize must be 64");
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
        "RMU must be less than RM");
constraint assert(RML <= RM, "Invalid value for RML: " ++
        "RML must be less than RM");

% define lookup tables and constants

int: rotation_a0 = 3;
int: rotation_a1 = 7;

% Constraints for EU

array[0..RU, 0..<halfblocksize] of var 0..1: xu_left;
array[0..RU, 0..<halfblocksize] of var 0..1: xu_right;
array[0..<RU, 0..<halfblocksize] of var 0..1: sbox_output;
array[0..<RU,0..<(halfblocksize div 4),0..1] of var 0..1: pu;

% exclude all-zero input
constraint sum(bit in 0..<halfblocksize)(xu_left[0, bit] + xu_right[0, bit]) != 0;
%0000000000000000000000000000000000000000000000000000 0001 1000 0000
%constraint xu_right[RU, 24] = 1 /\xu_right[RU, 23] = 1;
%constraint sum(bit in 0..<halfblocksize)(xu_right[RU, bit]) = 2;
%constraint sum(bit in 0..<halfblocksize)(xu_left[RU, bit]) = 0;

%0000 0000 0000 1001 0000 0000 0000 00000 ****00000000000000000000010 0000 0000
%constraint xl_left[0, 12] = 1/\xl_left[0, 15] = 1;
%constraint sum(bit in 0..<halfblocksize)(xl_left[0, bit]) = 2;
%constraint sum(bit in 0..<halfblocksize)(xl_right[0, bit]) = 1;
%constraint xl_right[0, 22] = 1;
% constraints to model the round function

constraint forall(rn in 0..(RU - 1), bit in 0..<halfblocksize)(
    if(bit mod 4 == 0) then (
    diff_sbox(xu_left[rn,bit],xu_left[rn,bit+1],xu_left[rn,bit+2],xu_left[rn,bit+3],
                             sbox_output[rn,bit],sbox_output[rn,bit+1],sbox_output[rn,bit+2],sbox_output[rn,bit+3],
                             pu[rn,bit div 4,0],pu[rn,bit div 4,1]
                             ))
    endif
    /\
    xor2(sbox_output[rn,(bit+rotation_a0) mod halfblocksize],
         xu_right[rn,(bit+rotation_a0) mod halfblocksize],
         xu_left[rn+1,bit]
         )
    /\
    xor2(sbox_output[rn,(bit-rotation_a1+halfblocksize) mod halfblocksize],
         xu_left[rn+1,(bit-rotation_a1+halfblocksize) mod halfblocksize],
         xu_right[rn+1,bit]
         )
);


var 0..256: PU;
constraint PU = sum(r in 0..(RU - 1), i in 0..7)(3*pu[r, i, 0] + 2*pu[r, i, 1]);

% Constraints for EMU
array[0..RM, 0..<halfblocksize] of var -1..1: xmu_left;
array[0..RM, 0..<halfblocksize] of var -1..1: xmu_right;
array[0..RM, 0..<halfblocksize] of var -1..1: xmu_sbox_output;
% link the input of EMU to the output of EU
constraint forall(bit in 0..<halfblocksize)(xmu_left[0, bit] = xu_left[RU, bit] /\ xmu_right[0, bit] = xu_right[RU, bit]);

% constraints to model the round function
constraint forall(rn in 0..<RM, bit in 0..<halfblocksize)(
    if rn < RMU then
    (   if(bit mod 4 == 0) then (
        diff_sbox_star(
            xmu_left[rn,bit], xmu_left[rn,bit+1], xmu_left[rn,bit+2], xmu_left[rn,bit+3],
            xmu_sbox_output[rn,bit],xmu_sbox_output[rn,bit+1],xmu_sbox_output[rn,bit+2],xmu_sbox_output[rn,bit+3]
            ))
        endif
              /\
      xor2(xmu_sbox_output[rn,(bit+rotation_a0) mod halfblocksize],
      xmu_right[rn,(bit+rotation_a0) mod halfblocksize],
      xmu_left[rn+1,bit]
       )
      /\
      xor2(xmu_sbox_output[rn,(bit-rotation_a1+halfblocksize) mod halfblocksize],
      xmu_left[rn+1,(bit-rotation_a1+halfblocksize) mod halfblocksize],
      xmu_right[rn+1,bit]
       )

    ) else (
        if(bit mod 4 == 0) then (
        sbox_diff_deterministic(
          xmu_left[rn,bit], xmu_left[rn,bit+1], xmu_left[rn,bit+2], xmu_left[rn,bit+3],
          xmu_sbox_output[rn,bit],xmu_sbox_output[rn,bit+1],xmu_sbox_output[rn,bit+2],xmu_sbox_output[rn,bit+3]
          )
        )
        endif
              /\
      branching(xmu_sbox_output[rn,(bit+rotation_a0) mod halfblocksize],
      xmu_right[rn,(bit+rotation_a0) mod halfblocksize],
      xmu_left[rn+1,bit]
       )
      /\
      branching(xmu_sbox_output[rn,(bit-rotation_a1+halfblocksize) mod halfblocksize],
      xmu_left[rn+1,(bit-rotation_a1+halfblocksize) mod halfblocksize],
      xmu_right[rn+1,bit]
       )
    ) endif
);
% Constraints for EML
array[0..RM, 0..<halfblocksize] of var -1..1: xml_left;
array[0..RM, 0..<halfblocksize] of var -1..1: xml_right;
array[0..<RM, 0..<halfblocksize] of var -1..1: mm1;
array[0..<RM, 0..<halfblocksize] of var -1..1: mm2;

% link the output of EML the input of EL
constraint forall(bit in 0..<halfblocksize)(xml_left[RM, bit] = xl_left[0, bit] /\ xml_right[RM, bit] = xl_right[0, bit]);
constraint sum(bit in 0..<halfblocksize)(xl_right[0, bit])!=32 \/ sum(bit in 0..<halfblocksize)(xl_left[0, bit])!=0 ;

constraint forall(rn in 0..<RM, bit in 0..<halfblocksize)(
   if (rn < RM - RML) then
      (if(bit mod 4 == 0) then (
          sbox_lin_deterministic(
              mm1[rn,bit],mm1[rn,bit+1],mm1[rn,bit+2],mm1[rn,bit+3],
              xml_left[rn,bit], xml_left[rn,bit+1], xml_left[rn,bit+2], xml_left[rn,bit+3],

              ))
          endif
          /\
          branching(
          mm2[rn,bit],
          xml_right[rn,bit],
          mm1[rn,bit],
           )
          /\
          branching(
          mm2[rn,bit],
          xml_left[rn+1,bit],
          xml_right[rn,(bit+rotation_a0) mod halfblocksize]
           )
          /\
          equality(mm2[rn,(bit+halfblocksize-rotation_a1) mod halfblocksize],
                   xml_right[rn+1,bit])

      ) else (
          if(bit mod 4 == 0) then (
          lin_sbox_star(
              mm1[rn,bit],mm1[rn,bit+1],mm1[rn,bit+2],mm1[rn,bit+3],
              xml_left[rn,bit], xml_left[rn,bit+1], xml_left[rn,bit+2], xml_left[rn,bit+3],
              ))
          endif
          /\
          xor2(mm1[rn,bit],
          xml_right[rn,bit],
          mm2[rn,bit]
           )
          /\
          xor2(xml_right[rn,(bit+rotation_a0) mod halfblocksize],
          mm2[rn,bit],
          xml_left[rn+1,bit]
           )
          /\
          equality(mm2[rn,(bit+halfblocksize-rotation_a1) mod halfblocksize],
                   xml_right[rn+1,bit])

      ) endif
);

% constraints for EL

array[0..RL, 0..<halfblocksize] of var 0..1: xl_left;
array[0..RL, 0..<halfblocksize] of var 0..1: xl_right;
array[0..<RL,0..<halfblocksize div 4, 0..1] of var 0..1: cl;%相关性
array[0..<RL, 0..<halfblocksize] of var 0..1: m1;
array[0..<RL, 0..<halfblocksize] of var 0..1: m2;

% exlude all-zero input
constraint sum(bit in 0..<halfblocksize)(xl_left[0, bit] + xl_right[0, bit]) != 0;

% constraints to model the round function
constraint forall(rn in 0..<RL, bit in 0..<halfblocksize)(
  if(bit mod 4 == 0) then (
          lin_sbox(
              xl_left[rn,bit], xl_left[rn,bit+1], xl_left[rn,bit+2], xl_left[rn,bit+3],
              m1[rn,bit],m1[rn,bit+1],m1[rn,bit+2],m1[rn,bit+3],
              cl[rn,bit div 4,0],cl[rn,bit div 4,1]
              ))
          endif
          /\
          xor2(m1[rn,bit],
          xl_right[rn,bit],
          m2[rn,bit]
           )
          /\
          xor2(xl_right[rn,(bit+rotation_a0) mod halfblocksize],
          m2[rn,bit],
          xl_left[rn+1,bit]
           )
          /\
          equality(m2[rn,(bit+halfblocksize-rotation_a1) mod halfblocksize],
                   xl_right[rn+1,bit])
);

var 0..256: CL;
CL = sum(r in 0..(RL - 1), i in 0..7)(4*cl[r, i, 0] + 2*cl[r, i, 1]);

% #############################################################################################################################################
%   ___   _      _              _    _               _____                     _    _
%  / _ \ | |__  (_)  ___   ___ | |_ (_)__   __ ___  |  ___|_   _  _ __    ___ | |_ (_)  ___   _ __
% | | | || '_ \ | | / _ \ / __|| __|| |\ \ / // _ \ | |_  | | | || '_ \  / __|| __|| | / _ \ | '_ \
% | |_| || |_) || ||  __/| (__ | |_ | | \ V /|  __/ |  _| | |_| || | | || (__ | |_ | || (_) || | | |
%  \___/ |_.__/_/ | \___| \___| \__||_|  \_/  \___| |_|    \__,_||_| |_| \___| \__||_| \___/ |_| |_|
%             |__/
% Objective function

var 0..5*256: CM;
constraint CM =
                1*sum(rn in 0..<RM, bit in 0..<halfblocksize)(
                bool2int(xmu_left[rn, bit] == -1 /\ xml_left[rn, bit] == -1)
                +
                bool2int(xmu_left[rn, bit] == -1 /\ xml_left[rn, bit] == 1)
                +
                bool2int(xmu_left[rn, bit] == 1 /\ xml_left[rn, bit] == -1)
                +
                bool2int(xmu_right[rn, bit] == -1 /\ xml_right[rn, bit] == -1)
                +
                bool2int(xmu_right[rn, bit] == -1 /\ xml_right[rn, bit] == 1)
                +
                bool2int(xmu_right[rn, bit] == 1 /\ xml_right[rn, bit] == -1));


solve minimize (WU*PU + WM*CM + WL*CL);


% auxiliary functions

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

predicate branching(var -1..1: a, var -1..1: b, var -1..1: c) =
    if (a == -1 \/ b == -1) then (c == -1)
    else (c = (a + b) mod 2)
    endif;

predicate equality(var -1..1: a, var -1..1: b) =
    a = b;

predicate diff_sbox_star(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3, var 0..1: b0,var 0..1: b1,var 0..1: b2,var 0..1: b3) =
    %sage: from sboxanalyzer import *
    %sage: s = [3,15,14,1,0,10,5,8,12,4,11,2,9,7,6,13]
    %sage: sa = SboxAnalyzer(s)
    %sage: cnf, milp = sa.minimized_diff_constraints(subtable='star')
    %Simplifying the MILP/SAT constraints ...
    %Time used to simplify the constraints: 0.02 seconds
    %Number of constraints: 29
    %Input: a0||a1||a2||a3; msb: a0
    %Output: b0||b1||b2||b3; msb: b0
    %sage: milp
    %['- a0 - a1 + a2 + a3 - b3 >= -2',
    % 'a0 + a1 + a2 + a3 - b3 >= 0',
    % '- a0 + a2 - a3 - b0 - b3 >= -3',
    % 'a0 + a2 - a3 + b0 - b3 >= -1',
    % 'a1 - a2 - b0 + b1 - b3 >= -2',
    % '- a2 + b0 + b1 - b2 - b3 >= -2',
    % '- a3 + b0 - b1 + b2 - b3 >= -2',
    % 'a2 + b0 + b1 + b2 - b3 >= 0',
    % 'a3 + b0 + b1 + b2 - b3 >= 0',
    % '- a0 + a1 + a2 + a3 + b3 >= 0',
    % '- a1 + a2 - a3 - b0 + b3 >= -2',
    % 'a1 + a2 - a3 + b0 + b3 >= 0',
    % '- a1 + a2 + b0 + b1 + b3 >= 0',
    % 'a0 + a2 + a3 - b2 + b3 >= 0',
    % 'a0 + a3 - b0 + b2 + b3 >= 0',
    % 'a3 + b0 - b1 + b2 + b3 >= 0',
    % '- a2 + b0 + b1 + b2 + b3 >= 0',
    % '- a0 - a2 + a3 - b0 - b2 + b3 >= -3',
    % '- a0 + a1 - a2 - a3 - b0 - b1 - b2 >= -5',
    % '- a0 - a1 - a2 - a3 - b0 + b1 - b2 >= -5',
    % 'a0 + a1 - a2 - a3 - b0 - b1 + b2 >= -3',
    % 'a0 - a1 - a2 - a3 - b0 + b1 + b2 >= -3',
    % 'a0 - a1 - a3 - b0 - b1 - b2 + b3 >= -4',
    % '- a0 + a1 - a2 - a3 + b1 + b2 + b3 >= -2',
    % '- a1 - a2 - b0 - b1 - b3 >= -4',
    % 'a0 + a1 - a2 - a3 - b0 + b1 - b2 >= -3',
    % '- a2 - a3 + b0 - b1 - b2 >= -3',
    % '- a0 - a1 - a3 - b0 - b1 + b2 >= -4',
    % 'a2 + a3 + b0 - b1 - b2 >= -1']
    - a0 - a1 + a2 + a3 - b3 >= -2
    /\
    a0 + a1 + a2 + a3 - b3 >= 0
    /\
    - a0 + a2 - a3 - b0 - b3 >= -3
    /\
    a0 + a2 - a3 + b0 - b3 >= -1
    /\
    a1 - a2 - b0 + b1 - b3 >= -2
    /\
    - a2 + b0 + b1 - b2 - b3 >= -2
    /\
    - a3 + b0 - b1 + b2 - b3 >= -2
    /\
    a2 + b0 + b1 + b2 - b3 >= 0
    /\
    a3 + b0 + b1 + b2 - b3 >= 0
    /\
    - a0 + a1 + a2 + a3 + b3 >= 0
    /\
    - a1 + a2 - a3 - b0 + b3 >= -2
    /\
    a1 + a2 - a3 + b0 + b3 >= 0
    /\
    - a1 + a2 + b0 + b1 + b3 >= 0
    /\
    a0 + a2 + a3 - b2 + b3 >= 0
    /\
    a0 + a3 - b0 + b2 + b3 >= 0
    /\
    a3 + b0 - b1 + b2 + b3 >= 0
    /\
    - a2 + b0 + b1 + b2 + b3 >= 0
    /\
    - a0 - a2 + a3 - b0 - b2 + b3 >= -3
    /\
    - a0 + a1 - a2 - a3 - b0 - b1 - b2 >= -5
    /\
    - a0 - a1 - a2 - a3 - b0 + b1 - b2 >= -5
    /\
    a0 + a1 - a2 - a3 - b0 - b1 + b2 >= -3
    /\
    a0 - a1 - a2 - a3 - b0 + b1 + b2 >= -3
    /\
    a0 - a1 - a3 - b0 - b1 - b2 + b3 >= -4
    /\
    - a0 + a1 - a2 - a3 + b1 + b2 + b3 >= -2
    /\
    - a1 - a2 - b0 - b1 - b3 >= -4
    /\
    a0 + a1 - a2 - a3 - b0 + b1 - b2 >= -3
    /\
    - a2 - a3 + b0 - b1 - b2 >= -3
    /\
    - a0 - a1 - a3 - b0 - b1 + b2 >= -4
    /\
    a2 + a3 + b0 - b1 - b2 >= -1;

predicate diff_sbox(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3, var 0..1: b0,var 0..1: b1,var 0..1: b2,var 0..1: b3,var 0..1: p0,var 0..1: p1) =
    % Weight: 3.0000 p0 + 2.0000 p1
     - p0 - p1 >= -1
     /\
     - a2 + b3 + p0 >= 0
     /\
     - a2 + a3 - p1 >= -1
     /\
     - b3 + p0 + p1 >= 0
     /\
     a2 - a3 - b0 + p0 >= -1
     /\
     a3 - b0 - b3 - p1 >= -2
     /\
     - a2 - a3 - b3 + p1 >= -2
     /\
     - a1 + a2 + b3 + p1 >= 0
     /\
     a2 + b0 - p0 + p1 >= 0
     /\
     - a2 - a3 + b0 - b1 - b2 >= -3
     /\
     - a0 - a1 + a2 + a3 - b3 >= -2
     /\
     a0 + a1 + a2 + a3 - b3 >= 0
     /\
     - a0 + a2 - a3 - b0 - b3 >= -3
     /\
     a1 - a2 - b0 + b1 - b3 >= -2
     /\
     - a2 + b0 + b1 - b2 - b3 >= -2
     /\
     - a3 + b0 - b1 + b2 - b3 >= -2
     /\
     - a0 + a1 + a2 + a3 + b3 >= 0
     /\
     a0 + a2 + a3 - b0 + b3 >= 0
     /\
     a3 + b0 - b1 + b2 + b3 >= 0
     /\
     a0 + a3 + b2 + b3 - p0 >= 0
     /\
     a3 + b0 - b1 - b2 + p0 >= -1
     /\
     a1 + a2 - a3 + b3 + p0 >= 0
     /\
     b0 + b1 - b2 + b3 + p0 >= 0
     /\
     a0 + a2 - a3 - b3 - p1 >= -2
     /\
     - a2 + b0 + b1 + b2 + p1 >= 0
     /\
     a2 + b0 + b1 + b2 + p0 - p1 >= 0
     /\
     - a0 + a3 - b0 - b2 + b3 + p1 >= -2
     /\
     - a0 + a1 - a2 - a3 - b0 - b1 - b2 >= -5
     /\
     - a0 - a1 - a2 - a3 - b0 + b1 - b2 >= -5
     /\
     a0 + a1 - a2 - a3 - b0 - b1 + b2 >= -3
     /\
     a0 - a1 - a2 - a3 - b0 + b1 + b2 >= -3
     /\
     - a0 + a1 - a2 - a3 + b1 + b2 + p1 >= -2
     /\
     a0 - a1 - a3 - b1 - b2 + b3 + p1 >= -3
     /\
     - a1 - a2 - b0 - b1 - b3 >= -4
     /\
     a0 + a1 - a2 - a3 - b0 + b1 - b2 >= -3
     /\
     - a0 - a1 - a3 - b0 - b1 + b2 >= -4;

predicate sbox_diff_deterministic(var -1..1: x3, var -1..1: x2, var -1..1: x1, var -1..1: x0, var -1..1: y3, var -1..1: y2, var -1..1: y1, var -1..1: y0) =
    if (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 0)
    elseif (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 1) then (y3 == 1 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 0 /\ x2 == 1 /\ x1 == 0 /\ x0 == 0) then (y3 == -1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 1)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == -1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 1)
    elseif (x3 == 1 /\ x2 == 1 /\ x1 == 0 /\ x0 == 0) then (y3 == 1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 0)
    elseif (x3 == 1 /\ x2 == 1 /\ x1 == 0 /\ x0 == 1) then (y3 == 0 /\ y2 == -1 /\ y1 == -1 /\ y0 == -1)
    else (y3 = -1 /\ y2 = -1 /\ y1 = -1 /\ y0 = -1)
    endif
;
predicate lin_sbox_star(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3,
                                var 0..1: b0, var 0..1: b1, var 0..1: b2, var 0..1: b3) =
     a0 + a1 + a2 + b1 - b2 >= 0
      /\
     a1 + a2 + b0 + b1 - b2 >= 0
      /\
     a0 - a1 - a3 - b1 + b2 >= -2
      /\
     a0 - a1 + a3 + b1 + b2 >= 0
      /\
     - a0 - a1 - b0 + b1 + b2 >= -2
      /\
     a0 + a1 - b0 + b1 + b2 >= 0
      /\
     a0 - a3 + b0 + b1 + b2 >= 0
      /\
     a0 + a1 - a2 - a3 - b3 >= -2
      /\
     a0 + a1 + a2 + a3 - b3 >= 0
      /\
     a0 + a1 + a3 + b2 - b3 >= 0
      /\
     a0 + a1 - a2 + a3 + b3 >= 0
      /\
     a0 + a1 + a2 - b1 + b3 >= 0
      /\
     a0 + a1 - b1 - b2 + b3 >= -1
      /\
     a3 - b0 + b1 + b2 + b3 >= 0
      /\
     - a0 + b0 + b1 + b2 + b3 >= 0
      /\
     - a0 + a1 - a2 - b0 + b1 - b2 >= -3
      /\
     - a0 + a1 + a3 + b0 + b1 - b3 >= -1
      /\
     a1 + a2 + a3 + b1 - b2 - b3 >= -1
      /\
     a0 + a2 + a3 - b0 + b2 - b3 >= -1
      /\
     - a0 + a1 - a3 + b1 + b2 - b3 >= -2
      /\
     - a0 + a1 - a3 + b1 - b2 + b3 >= -2
      /\
     a0 + a2 + b0 - b1 + b2 + b3 >= 0
      /\
     a0 - a1 - a2 - b0 - b1 + b2 + b3 >= -3
      /\
     - a0 - a1 - a2 + a3 + b0 - b1 - b2 >= -4
      /\
     - a0 - a1 - a2 - a3 - b0 - b1 - b2 >= -6
      /\
     - a0 - a1 + a2 - a3 + b0 - b1 - b2 >= -4
      /\
     - a0 - a1 + a2 + a3 - b0 - b1 - b2 >= -4
      /\
     - a0 - a1 - b1 - b2 - b3 >= -4
      /\
     a0 - a2 + b0 + b2 - b3 >= -1
;
predicate lin_sbox(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3,
                                var 0..1: b0, var 0..1: b1, var 0..1: b2, var 0..1: b3,var 0..1: p0,var 0..1: p1) =
     - p0 - p1 >= -1
      /\
     a1 + b1 - p0 >= 0
      /\
     - a2 + p0 + p1 >= 0
      /\
     a0 - a1 - b2 + p0 >= -1
      /\
     - a1 + b1 - b2 + p0 >= -1
      /\
     - a0 - b1 - b3 + p0 >= -2
      /\
     a1 - b0 + b1 + p1 >= 0
      /\
     a0 - b1 + b2 + p1 >= 0
      /\
     - a1 + b1 + b2 + p1 >= 0
      /\
     a0 + a1 - b3 + p1 >= 0
      /\
     a1 - a3 + b1 + b2 - b3 >= -1
      /\
     a0 + a1 + a2 - b0 + b3 >= 0
      /\
     a0 + a1 - b1 - b2 + b3 >= -1
      /\
     - a0 + a1 + a2 + b0 + p0 >= 0
      /\
     a0 - a1 - a3 + b0 + p0 >= -1
      /\
     - a0 - a1 - b0 + b2 + p0 >= -2
      /\
     a1 + a3 - b1 + b2 + p0 >= 0
      /\
     a2 + a3 - b2 - b3 + p0 >= -1
      /\
     a2 - a3 + b0 + b3 + p0 >= 0
      /\
     a0 + a3 - b2 + b3 + p0 >= 0
      /\
     - a0 + b0 + b2 + b3 + p0 >= 0
      /\
     a0 + a1 + b1 + b2 - p1 >= 0
      /\
     a0 + a3 + b1 + b2 - p1 >= 0
      /\
     - a2 - a3 - b1 - b3 - p1 >= -4
      /\
     - a0 - a1 - b1 - b2 + p1 >= -3
      /\
     - a0 - a2 - a3 - b0 - b1 + p0 >= -4
      /\
     - a0 + a1 - a2 - b0 - b2 + p0 >= -3
      /\
     - a0 + a1 + a3 + b0 - b3 + p0 >= -1
      /\
     - a1 + a2 - b0 - b1 - b3 + p0 >= -3
      /\
     a0 - a3 + b1 - b2 - b3 + p0 >= -2
      /\
     - a0 + a1 - a3 - b2 + b3 + p0 >= -2
      /\
     a1 + a3 - b0 + b2 + b3 + p0 >= 0
      /\
     a2 + b0 - b1 + b2 + b3 + p0 >= 0
      /\
     - a2 + b0 - b1 + b2 - b3 - p1 >= -3
      /\
     - a0 + a2 + a3 - b0 - b1 + b3 + p0 >= -2
      /\
     - a2 + a3 + b0 - b1 - b2 + b3 + p0 >= -2
      /\
     - a1 - a2 - b0 - b1 + b2 + b3 + p0 >= -3
      /\
     a2 - a3 - b0 - b1 + b2 + b3 + p0 >= -2
;
predicate sbox_inv_lin(var 0..1: a0, var 0..1: a1, var 0..1: a2, var 0..1: a3,
                                var 0..1: b0, var 0..1: b1, var 0..1: b2, var 0..1: b3,var 0..1: p0,var 0..1: p1)=
     - p0 - p1 >= -1
     /\
     - a0 + p0 + p1 >= 0
     /\
     - a3 + p0 + p1 >= 0
     /\
     - b2 + p0 + p1 >= 0
     /\
     - a1 + a2 - b0 + p0 >= -1
     /\
     - a1 - a3 - b0 + p0 >= -2
     /\
     a1 - a2 - b1 + p0 >= -1
     /\
     - a2 + b0 - b1 + p0 >= -1
     /\
     a1 + a2 - b1 + p1 >= 0
     /\
     a2 + b0 - b1 + p1 >= 0
     /\
     a1 - b0 + b1 + p1 >= 0
     /\
     b0 + b1 - p0 + p1 >= 0
     /\
     a1 + a2 + b0 + b1 - b3 >= 0
     /\
     - a3 + b0 + b1 - b2 - b3 >= -2
     /\
     - a0 + a2 - b0 - b1 + p0 >= -2
     /\
     - a1 - a2 + a3 + b1 + p0 >= -1
     /\
     a1 - a2 + b0 + b2 + p0 >= 0
     /\
     a0 - b0 + b1 + b2 + p0 >= 0
     /\
     a0 + b0 - b1 - b3 + p0 >= -1
     /\
     - a2 - a3 + b2 + b3 + p0 >= -1
     /\
     a1 + a2 + a3 + b3 - p1 >= 0
     /\
     a1 + a2 + b0 + b3 - p1 >= 0
     /\
     a2 + b0 + b1 + b3 - p1 >= 0
     /\
     a3 + b0 + b1 + b3 - p1 >= 0
     /\
     - a1 - a2 - b0 - b1 + p1 >= -3
     /\
     a0 - a3 + b0 - b1 - b2 + p0 >= -2
     /\
     - a0 - a2 - b0 + b1 - b2 + p0 >= -3
     /\
     a0 - a1 + a2 + a3 + b2 + p0 >= 0
     /\
     - a0 - a1 - a3 - b1 + b2 + p0 >= -3
     /\
     a0 + a1 + a3 - b0 - b3 + p0 >= -1
     /\
     a2 - a3 - b0 + b1 - b3 + p0 >= -2
     /\
     - a0 - a1 - b1 - b2 - b3 + p0 >= -4
     /\
     a1 - a2 + a3 + b2 - b3 + p0 >= -1
     /\
     - a1 + a3 + b0 + b2 - b3 + p0 >= -1
     /\
     a0 - a2 - b1 + b2 - b3 + p0 >= -2
     /\
     a0 - a3 - b0 + b1 + b3 + p0 >= -1
     /\
     - a0 - b0 - b1 + b2 + b3 + p0 >= -2
     /\
     - a0 - a1 + a3 + b0 - b1 - b2 + p0 >= -3
     /\
     a0 + a3 - b0 - b1 - b2 + b3 + p0 >= -2
;
predicate sbox_lin_deterministic(var -1..1: x3, var -1..1: x2, var -1..1: x1, var -1..1: x0, var -1..1: y3, var -1..1: y2, var -1..1: y1, var -1..1: y0) =
    if (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == 0 /\ y2 == 0 /\ y1 == 0 /\ y0 == 0)
    elseif (x3 == 0 /\ x2 == 0 /\ x1 == 0 /\ x0 == 1) then (y3 == 1 /\ y2 == 1 /\ y1 == -1 /\ y0 == -1)
    elseif (x3 == 1 /\ x2 == 0 /\ x1 == 0 /\ x0 == 0) then (y3 == -1 /\ y2 == -1 /\ y1 == -1 /\ y0 == 1)
    else (y3 = -1 /\ y2 = -1 /\ y1 = -1 /\ y0 = -1)
    endif
;

