\Differential attack on 7 rounds of LICI
minimize
3 pr_0_0_0 + 2 pr_0_0_1 + 3 pr_0_1_0 + 2 pr_0_1_1 + 3 pr_0_2_0 + 2 pr_0_2_1 + 3 pr_0_3_0 + 2 pr_0_3_1 + 3 pr_0_4_0 + 2 pr_0_4_1 + 3 pr_0_5_0 + 2 pr_0_5_1 + 3 pr_0_6_0 + 2 pr_0_6_1 + 3 pr_0_7_0 + 2 pr_0_7_1 + 3 pr_1_0_0 + 2 pr_1_0_1 + 3 pr_1_1_0 + 2 pr_1_1_1 + 3 pr_1_2_0 + 2 pr_1_2_1 + 3 pr_1_3_0 + 2 pr_1_3_1 + 3 pr_1_4_0 + 2 pr_1_4_1 + 3 pr_1_5_0 + 2 pr_1_5_1 + 3 pr_1_6_0 + 2 pr_1_6_1 + 3 pr_1_7_0 + 2 pr_1_7_1 + 3 pr_2_0_0 + 2 pr_2_0_1 + 3 pr_2_1_0 + 2 pr_2_1_1 + 3 pr_2_2_0 + 2 pr_2_2_1 + 3 pr_2_3_0 + 2 pr_2_3_1 + 3 pr_2_4_0 + 2 pr_2_4_1 + 3 pr_2_5_0 + 2 pr_2_5_1 + 3 pr_2_6_0 + 2 pr_2_6_1 + 3 pr_2_7_0 + 2 pr_2_7_1 + 3 pr_3_0_0 + 2 pr_3_0_1 + 3 pr_3_1_0 + 2 pr_3_1_1 + 3 pr_3_2_0 + 2 pr_3_2_1 + 3 pr_3_3_0 + 2 pr_3_3_1 + 3 pr_3_4_0 + 2 pr_3_4_1 + 3 pr_3_5_0 + 2 pr_3_5_1 + 3 pr_3_6_0 + 2 pr_3_6_1 + 3 pr_3_7_0 + 2 pr_3_7_1 + 3 pr_4_0_0 + 2 pr_4_0_1 + 3 pr_4_1_0 + 2 pr_4_1_1 + 3 pr_4_2_0 + 2 pr_4_2_1 + 3 pr_4_3_0 + 2 pr_4_3_1 + 3 pr_4_4_0 + 2 pr_4_4_1 + 3 pr_4_5_0 + 2 pr_4_5_1 + 3 pr_4_6_0 + 2 pr_4_6_1 + 3 pr_4_7_0 + 2 pr_4_7_1 + 3 pr_5_0_0 + 2 pr_5_0_1 + 3 pr_5_1_0 + 2 pr_5_1_1 + 3 pr_5_2_0 + 2 pr_5_2_1 + 3 pr_5_3_0 + 2 pr_5_3_1 + 3 pr_5_4_0 + 2 pr_5_4_1 + 3 pr_5_5_0 + 2 pr_5_5_1 + 3 pr_5_6_0 + 2 pr_5_6_1 + 3 pr_5_7_0 + 2 pr_5_7_1 + 3 pr_6_0_0 + 2 pr_6_0_1 + 3 pr_6_1_0 + 2 pr_6_1_1 + 3 pr_6_2_0 + 2 pr_6_2_1 + 3 pr_6_3_0 + 2 pr_6_3_1 + 3 pr_6_4_0 + 2 pr_6_4_1 + 3 pr_6_5_0 + 2 pr_6_5_1 + 3 pr_6_6_0 + 2 pr_6_6_1 + 3 pr_6_7_0 + 2 pr_6_7_1
subject to
- pr_0_0_0 - pr_0_0_1 >= -1
- xl_0_2 + middle_0_3 + pr_0_0_0 >= 0
- xl_0_2 + xl_0_3 - pr_0_0_1 >= -1
- middle_0_3 + pr_0_0_0 + pr_0_0_1 >= 0
xl_0_2 - xl_0_3 - middle_0_0 + pr_0_0_0 >= -1
xl_0_3 - middle_0_0 - middle_0_3 - pr_0_0_1 >= -2
- xl_0_2 - xl_0_3 - middle_0_3 + pr_0_0_1 >= -2
- xl_0_1 + xl_0_2 + middle_0_3 + pr_0_0_1 >= 0
xl_0_2 + middle_0_0 - pr_0_0_0 + pr_0_0_1 >= 0
- xl_0_2 - xl_0_3 + middle_0_0 - middle_0_1 - middle_0_2 >= -3
- xl_0_0 - xl_0_1 + xl_0_2 + xl_0_3 - middle_0_3 >= -2
xl_0_0 + xl_0_1 + xl_0_2 + xl_0_3 - middle_0_3 >= 0
- xl_0_0 + xl_0_2 - xl_0_3 - middle_0_0 - middle_0_3 >= -3
xl_0_1 - xl_0_2 - middle_0_0 + middle_0_1 - middle_0_3 >= -2
- xl_0_2 + middle_0_0 + middle_0_1 - middle_0_2 - middle_0_3 >= -2
- xl_0_3 + middle_0_0 - middle_0_1 + middle_0_2 - middle_0_3 >= -2
- xl_0_0 + xl_0_1 + xl_0_2 + xl_0_3 + middle_0_3 >= 0
xl_0_0 + xl_0_2 + xl_0_3 - middle_0_0 + middle_0_3 >= 0
xl_0_3 + middle_0_0 - middle_0_1 + middle_0_2 + middle_0_3 >= 0
xl_0_0 + xl_0_3 + middle_0_2 + middle_0_3 - pr_0_0_0 >= 0
xl_0_3 + middle_0_0 - middle_0_1 - middle_0_2 + pr_0_0_0 >= -1
xl_0_1 + xl_0_2 - xl_0_3 + middle_0_3 + pr_0_0_0 >= 0
middle_0_0 + middle_0_1 - middle_0_2 + middle_0_3 + pr_0_0_0 >= 0
xl_0_0 + xl_0_2 - xl_0_3 - middle_0_3 - pr_0_0_1 >= -2
- xl_0_2 + middle_0_0 + middle_0_1 + middle_0_2 + pr_0_0_1 >= 0
xl_0_2 + middle_0_0 + middle_0_1 + middle_0_2 + pr_0_0_0 - pr_0_0_1 >= 0
- xl_0_0 + xl_0_3 - middle_0_0 - middle_0_2 + middle_0_3 + pr_0_0_1 >= -2
- xl_0_0 + xl_0_1 - xl_0_2 - xl_0_3 - middle_0_0 - middle_0_1 - middle_0_2 >= -5
- xl_0_0 - xl_0_1 - xl_0_2 - xl_0_3 - middle_0_0 + middle_0_1 - middle_0_2 >= -5
xl_0_0 + xl_0_1 - xl_0_2 - xl_0_3 - middle_0_0 - middle_0_1 + middle_0_2 >= -3
xl_0_0 - xl_0_1 - xl_0_2 - xl_0_3 - middle_0_0 + middle_0_1 + middle_0_2 >= -3
- xl_0_0 + xl_0_1 - xl_0_2 - xl_0_3 + middle_0_1 + middle_0_2 + pr_0_0_1 >= -2
xl_0_0 - xl_0_1 - xl_0_3 - middle_0_1 - middle_0_2 + middle_0_3 + pr_0_0_1 >= -3
- xl_0_1 - xl_0_2 - middle_0_0 - middle_0_1 - middle_0_3 >= -4
xl_0_0 + xl_0_1 - xl_0_2 - xl_0_3 - middle_0_0 + middle_0_1 - middle_0_2 >= -3
- xl_0_0 - xl_0_1 - xl_0_3 - middle_0_0 - middle_0_1 + middle_0_2 >= -4
middle_0_0 + xr_0_0 - xl_1_29 >= 0
middle_0_0 - xr_0_0 + xl_1_29 >= 0
-1 middle_0_0 + xr_0_0 + xl_1_29 >= 0
-1 middle_0_0 - xr_0_0 - xl_1_29 >= -2
middle_0_0 + xl_1_0 - xr_1_7 >= 0
middle_0_0 - xl_1_0 + xr_1_7 >= 0
-1 middle_0_0 + xl_1_0 + xr_1_7 >= 0
-1 middle_0_0 - xl_1_0 - xr_1_7 >= -2
middle_0_1 + xr_0_1 - xl_1_30 >= 0
middle_0_1 - xr_0_1 + xl_1_30 >= 0
-1 middle_0_1 + xr_0_1 + xl_1_30 >= 0
-1 middle_0_1 - xr_0_1 - xl_1_30 >= -2
middle_0_1 + xl_1_1 - xr_1_8 >= 0
middle_0_1 - xl_1_1 + xr_1_8 >= 0
-1 middle_0_1 + xl_1_1 + xr_1_8 >= 0
-1 middle_0_1 - xl_1_1 - xr_1_8 >= -2
middle_0_2 + xr_0_2 - xl_1_31 >= 0
middle_0_2 - xr_0_2 + xl_1_31 >= 0
-1 middle_0_2 + xr_0_2 + xl_1_31 >= 0
-1 middle_0_2 - xr_0_2 - xl_1_31 >= -2
middle_0_2 + xl_1_2 - xr_1_9 >= 0
middle_0_2 - xl_1_2 + xr_1_9 >= 0
-1 middle_0_2 + xl_1_2 + xr_1_9 >= 0
-1 middle_0_2 - xl_1_2 - xr_1_9 >= -2
middle_0_3 + xr_0_3 - xl_1_0 >= 0
middle_0_3 - xr_0_3 + xl_1_0 >= 0
-1 middle_0_3 + xr_0_3 + xl_1_0 >= 0
-1 middle_0_3 - xr_0_3 - xl_1_0 >= -2
middle_0_3 + xl_1_3 - xr_1_10 >= 0
middle_0_3 - xl_1_3 + xr_1_10 >= 0
-1 middle_0_3 + xl_1_3 + xr_1_10 >= 0
-1 middle_0_3 - xl_1_3 - xr_1_10 >= -2
- pr_0_1_0 - pr_0_1_1 >= -1
- xl_0_6 + middle_0_7 + pr_0_1_0 >= 0
- xl_0_6 + xl_0_7 - pr_0_1_1 >= -1
- middle_0_7 + pr_0_1_0 + pr_0_1_1 >= 0
xl_0_6 - xl_0_7 - middle_0_4 + pr_0_1_0 >= -1
xl_0_7 - middle_0_4 - middle_0_7 - pr_0_1_1 >= -2
- xl_0_6 - xl_0_7 - middle_0_7 + pr_0_1_1 >= -2
- xl_0_5 + xl_0_6 + middle_0_7 + pr_0_1_1 >= 0
xl_0_6 + middle_0_4 - pr_0_1_0 + pr_0_1_1 >= 0
- xl_0_6 - xl_0_7 + middle_0_4 - middle_0_5 - middle_0_6 >= -3
- xl_0_4 - xl_0_5 + xl_0_6 + xl_0_7 - middle_0_7 >= -2
xl_0_4 + xl_0_5 + xl_0_6 + xl_0_7 - middle_0_7 >= 0
- xl_0_4 + xl_0_6 - xl_0_7 - middle_0_4 - middle_0_7 >= -3
xl_0_5 - xl_0_6 - middle_0_4 + middle_0_5 - middle_0_7 >= -2
- xl_0_6 + middle_0_4 + middle_0_5 - middle_0_6 - middle_0_7 >= -2
- xl_0_7 + middle_0_4 - middle_0_5 + middle_0_6 - middle_0_7 >= -2
- xl_0_4 + xl_0_5 + xl_0_6 + xl_0_7 + middle_0_7 >= 0
xl_0_4 + xl_0_6 + xl_0_7 - middle_0_4 + middle_0_7 >= 0
xl_0_7 + middle_0_4 - middle_0_5 + middle_0_6 + middle_0_7 >= 0
xl_0_4 + xl_0_7 + middle_0_6 + middle_0_7 - pr_0_1_0 >= 0
xl_0_7 + middle_0_4 - middle_0_5 - middle_0_6 + pr_0_1_0 >= -1
xl_0_5 + xl_0_6 - xl_0_7 + middle_0_7 + pr_0_1_0 >= 0
middle_0_4 + middle_0_5 - middle_0_6 + middle_0_7 + pr_0_1_0 >= 0
xl_0_4 + xl_0_6 - xl_0_7 - middle_0_7 - pr_0_1_1 >= -2
- xl_0_6 + middle_0_4 + middle_0_5 + middle_0_6 + pr_0_1_1 >= 0
xl_0_6 + middle_0_4 + middle_0_5 + middle_0_6 + pr_0_1_0 - pr_0_1_1 >= 0
- xl_0_4 + xl_0_7 - middle_0_4 - middle_0_6 + middle_0_7 + pr_0_1_1 >= -2
- xl_0_4 + xl_0_5 - xl_0_6 - xl_0_7 - middle_0_4 - middle_0_5 - middle_0_6 >= -5
- xl_0_4 - xl_0_5 - xl_0_6 - xl_0_7 - middle_0_4 + middle_0_5 - middle_0_6 >= -5
xl_0_4 + xl_0_5 - xl_0_6 - xl_0_7 - middle_0_4 - middle_0_5 + middle_0_6 >= -3
xl_0_4 - xl_0_5 - xl_0_6 - xl_0_7 - middle_0_4 + middle_0_5 + middle_0_6 >= -3
- xl_0_4 + xl_0_5 - xl_0_6 - xl_0_7 + middle_0_5 + middle_0_6 + pr_0_1_1 >= -2
xl_0_4 - xl_0_5 - xl_0_7 - middle_0_5 - middle_0_6 + middle_0_7 + pr_0_1_1 >= -3
- xl_0_5 - xl_0_6 - middle_0_4 - middle_0_5 - middle_0_7 >= -4
xl_0_4 + xl_0_5 - xl_0_6 - xl_0_7 - middle_0_4 + middle_0_5 - middle_0_6 >= -3
- xl_0_4 - xl_0_5 - xl_0_7 - middle_0_4 - middle_0_5 + middle_0_6 >= -4
middle_0_4 + xr_0_4 - xl_1_1 >= 0
middle_0_4 - xr_0_4 + xl_1_1 >= 0
-1 middle_0_4 + xr_0_4 + xl_1_1 >= 0
-1 middle_0_4 - xr_0_4 - xl_1_1 >= -2
middle_0_4 + xl_1_4 - xr_1_11 >= 0
middle_0_4 - xl_1_4 + xr_1_11 >= 0
-1 middle_0_4 + xl_1_4 + xr_1_11 >= 0
-1 middle_0_4 - xl_1_4 - xr_1_11 >= -2
middle_0_5 + xr_0_5 - xl_1_2 >= 0
middle_0_5 - xr_0_5 + xl_1_2 >= 0
-1 middle_0_5 + xr_0_5 + xl_1_2 >= 0
-1 middle_0_5 - xr_0_5 - xl_1_2 >= -2
middle_0_5 + xl_1_5 - xr_1_12 >= 0
middle_0_5 - xl_1_5 + xr_1_12 >= 0
-1 middle_0_5 + xl_1_5 + xr_1_12 >= 0
-1 middle_0_5 - xl_1_5 - xr_1_12 >= -2
middle_0_6 + xr_0_6 - xl_1_3 >= 0
middle_0_6 - xr_0_6 + xl_1_3 >= 0
-1 middle_0_6 + xr_0_6 + xl_1_3 >= 0
-1 middle_0_6 - xr_0_6 - xl_1_3 >= -2
middle_0_6 + xl_1_6 - xr_1_13 >= 0
middle_0_6 - xl_1_6 + xr_1_13 >= 0
-1 middle_0_6 + xl_1_6 + xr_1_13 >= 0
-1 middle_0_6 - xl_1_6 - xr_1_13 >= -2
middle_0_7 + xr_0_7 - xl_1_4 >= 0
middle_0_7 - xr_0_7 + xl_1_4 >= 0
-1 middle_0_7 + xr_0_7 + xl_1_4 >= 0
-1 middle_0_7 - xr_0_7 - xl_1_4 >= -2
middle_0_7 + xl_1_7 - xr_1_14 >= 0
middle_0_7 - xl_1_7 + xr_1_14 >= 0
-1 middle_0_7 + xl_1_7 + xr_1_14 >= 0
-1 middle_0_7 - xl_1_7 - xr_1_14 >= -2
- pr_0_2_0 - pr_0_2_1 >= -1
- xl_0_10 + middle_0_11 + pr_0_2_0 >= 0
- xl_0_10 + xl_0_11 - pr_0_2_1 >= -1
- middle_0_11 + pr_0_2_0 + pr_0_2_1 >= 0
xl_0_10 - xl_0_11 - middle_0_8 + pr_0_2_0 >= -1
xl_0_11 - middle_0_8 - middle_0_11 - pr_0_2_1 >= -2
- xl_0_10 - xl_0_11 - middle_0_11 + pr_0_2_1 >= -2
- xl_0_9 + xl_0_10 + middle_0_11 + pr_0_2_1 >= 0
xl_0_10 + middle_0_8 - pr_0_2_0 + pr_0_2_1 >= 0
- xl_0_10 - xl_0_11 + middle_0_8 - middle_0_9 - middle_0_10 >= -3
- xl_0_8 - xl_0_9 + xl_0_10 + xl_0_11 - middle_0_11 >= -2
xl_0_8 + xl_0_9 + xl_0_10 + xl_0_11 - middle_0_11 >= 0
- xl_0_8 + xl_0_10 - xl_0_11 - middle_0_8 - middle_0_11 >= -3
xl_0_9 - xl_0_10 - middle_0_8 + middle_0_9 - middle_0_11 >= -2
- xl_0_10 + middle_0_8 + middle_0_9 - middle_0_10 - middle_0_11 >= -2
- xl_0_11 + middle_0_8 - middle_0_9 + middle_0_10 - middle_0_11 >= -2
- xl_0_8 + xl_0_9 + xl_0_10 + xl_0_11 + middle_0_11 >= 0
xl_0_8 + xl_0_10 + xl_0_11 - middle_0_8 + middle_0_11 >= 0
xl_0_11 + middle_0_8 - middle_0_9 + middle_0_10 + middle_0_11 >= 0
xl_0_8 + xl_0_11 + middle_0_10 + middle_0_11 - pr_0_2_0 >= 0
xl_0_11 + middle_0_8 - middle_0_9 - middle_0_10 + pr_0_2_0 >= -1
xl_0_9 + xl_0_10 - xl_0_11 + middle_0_11 + pr_0_2_0 >= 0
middle_0_8 + middle_0_9 - middle_0_10 + middle_0_11 + pr_0_2_0 >= 0
xl_0_8 + xl_0_10 - xl_0_11 - middle_0_11 - pr_0_2_1 >= -2
- xl_0_10 + middle_0_8 + middle_0_9 + middle_0_10 + pr_0_2_1 >= 0
xl_0_10 + middle_0_8 + middle_0_9 + middle_0_10 + pr_0_2_0 - pr_0_2_1 >= 0
- xl_0_8 + xl_0_11 - middle_0_8 - middle_0_10 + middle_0_11 + pr_0_2_1 >= -2
- xl_0_8 + xl_0_9 - xl_0_10 - xl_0_11 - middle_0_8 - middle_0_9 - middle_0_10 >= -5
- xl_0_8 - xl_0_9 - xl_0_10 - xl_0_11 - middle_0_8 + middle_0_9 - middle_0_10 >= -5
xl_0_8 + xl_0_9 - xl_0_10 - xl_0_11 - middle_0_8 - middle_0_9 + middle_0_10 >= -3
xl_0_8 - xl_0_9 - xl_0_10 - xl_0_11 - middle_0_8 + middle_0_9 + middle_0_10 >= -3
- xl_0_8 + xl_0_9 - xl_0_10 - xl_0_11 + middle_0_9 + middle_0_10 + pr_0_2_1 >= -2
xl_0_8 - xl_0_9 - xl_0_11 - middle_0_9 - middle_0_10 + middle_0_11 + pr_0_2_1 >= -3
- xl_0_9 - xl_0_10 - middle_0_8 - middle_0_9 - middle_0_11 >= -4
xl_0_8 + xl_0_9 - xl_0_10 - xl_0_11 - middle_0_8 + middle_0_9 - middle_0_10 >= -3
- xl_0_8 - xl_0_9 - xl_0_11 - middle_0_8 - middle_0_9 + middle_0_10 >= -4
middle_0_8 + xr_0_8 - xl_1_5 >= 0
middle_0_8 - xr_0_8 + xl_1_5 >= 0
-1 middle_0_8 + xr_0_8 + xl_1_5 >= 0
-1 middle_0_8 - xr_0_8 - xl_1_5 >= -2
middle_0_8 + xl_1_8 - xr_1_15 >= 0
middle_0_8 - xl_1_8 + xr_1_15 >= 0
-1 middle_0_8 + xl_1_8 + xr_1_15 >= 0
-1 middle_0_8 - xl_1_8 - xr_1_15 >= -2
middle_0_9 + xr_0_9 - xl_1_6 >= 0
middle_0_9 - xr_0_9 + xl_1_6 >= 0
-1 middle_0_9 + xr_0_9 + xl_1_6 >= 0
-1 middle_0_9 - xr_0_9 - xl_1_6 >= -2
middle_0_9 + xl_1_9 - xr_1_16 >= 0
middle_0_9 - xl_1_9 + xr_1_16 >= 0
-1 middle_0_9 + xl_1_9 + xr_1_16 >= 0
-1 middle_0_9 - xl_1_9 - xr_1_16 >= -2
middle_0_10 + xr_0_10 - xl_1_7 >= 0
middle_0_10 - xr_0_10 + xl_1_7 >= 0
-1 middle_0_10 + xr_0_10 + xl_1_7 >= 0
-1 middle_0_10 - xr_0_10 - xl_1_7 >= -2
middle_0_10 + xl_1_10 - xr_1_17 >= 0
middle_0_10 - xl_1_10 + xr_1_17 >= 0
-1 middle_0_10 + xl_1_10 + xr_1_17 >= 0
-1 middle_0_10 - xl_1_10 - xr_1_17 >= -2
middle_0_11 + xr_0_11 - xl_1_8 >= 0
middle_0_11 - xr_0_11 + xl_1_8 >= 0
-1 middle_0_11 + xr_0_11 + xl_1_8 >= 0
-1 middle_0_11 - xr_0_11 - xl_1_8 >= -2
middle_0_11 + xl_1_11 - xr_1_18 >= 0
middle_0_11 - xl_1_11 + xr_1_18 >= 0
-1 middle_0_11 + xl_1_11 + xr_1_18 >= 0
-1 middle_0_11 - xl_1_11 - xr_1_18 >= -2
- pr_0_3_0 - pr_0_3_1 >= -1
- xl_0_14 + middle_0_15 + pr_0_3_0 >= 0
- xl_0_14 + xl_0_15 - pr_0_3_1 >= -1
- middle_0_15 + pr_0_3_0 + pr_0_3_1 >= 0
xl_0_14 - xl_0_15 - middle_0_12 + pr_0_3_0 >= -1
xl_0_15 - middle_0_12 - middle_0_15 - pr_0_3_1 >= -2
- xl_0_14 - xl_0_15 - middle_0_15 + pr_0_3_1 >= -2
- xl_0_13 + xl_0_14 + middle_0_15 + pr_0_3_1 >= 0
xl_0_14 + middle_0_12 - pr_0_3_0 + pr_0_3_1 >= 0
- xl_0_14 - xl_0_15 + middle_0_12 - middle_0_13 - middle_0_14 >= -3
- xl_0_12 - xl_0_13 + xl_0_14 + xl_0_15 - middle_0_15 >= -2
xl_0_12 + xl_0_13 + xl_0_14 + xl_0_15 - middle_0_15 >= 0
- xl_0_12 + xl_0_14 - xl_0_15 - middle_0_12 - middle_0_15 >= -3
xl_0_13 - xl_0_14 - middle_0_12 + middle_0_13 - middle_0_15 >= -2
- xl_0_14 + middle_0_12 + middle_0_13 - middle_0_14 - middle_0_15 >= -2
- xl_0_15 + middle_0_12 - middle_0_13 + middle_0_14 - middle_0_15 >= -2
- xl_0_12 + xl_0_13 + xl_0_14 + xl_0_15 + middle_0_15 >= 0
xl_0_12 + xl_0_14 + xl_0_15 - middle_0_12 + middle_0_15 >= 0
xl_0_15 + middle_0_12 - middle_0_13 + middle_0_14 + middle_0_15 >= 0
xl_0_12 + xl_0_15 + middle_0_14 + middle_0_15 - pr_0_3_0 >= 0
xl_0_15 + middle_0_12 - middle_0_13 - middle_0_14 + pr_0_3_0 >= -1
xl_0_13 + xl_0_14 - xl_0_15 + middle_0_15 + pr_0_3_0 >= 0
middle_0_12 + middle_0_13 - middle_0_14 + middle_0_15 + pr_0_3_0 >= 0
xl_0_12 + xl_0_14 - xl_0_15 - middle_0_15 - pr_0_3_1 >= -2
- xl_0_14 + middle_0_12 + middle_0_13 + middle_0_14 + pr_0_3_1 >= 0
xl_0_14 + middle_0_12 + middle_0_13 + middle_0_14 + pr_0_3_0 - pr_0_3_1 >= 0
- xl_0_12 + xl_0_15 - middle_0_12 - middle_0_14 + middle_0_15 + pr_0_3_1 >= -2
- xl_0_12 + xl_0_13 - xl_0_14 - xl_0_15 - middle_0_12 - middle_0_13 - middle_0_14 >= -5
- xl_0_12 - xl_0_13 - xl_0_14 - xl_0_15 - middle_0_12 + middle_0_13 - middle_0_14 >= -5
xl_0_12 + xl_0_13 - xl_0_14 - xl_0_15 - middle_0_12 - middle_0_13 + middle_0_14 >= -3
xl_0_12 - xl_0_13 - xl_0_14 - xl_0_15 - middle_0_12 + middle_0_13 + middle_0_14 >= -3
- xl_0_12 + xl_0_13 - xl_0_14 - xl_0_15 + middle_0_13 + middle_0_14 + pr_0_3_1 >= -2
xl_0_12 - xl_0_13 - xl_0_15 - middle_0_13 - middle_0_14 + middle_0_15 + pr_0_3_1 >= -3
- xl_0_13 - xl_0_14 - middle_0_12 - middle_0_13 - middle_0_15 >= -4
xl_0_12 + xl_0_13 - xl_0_14 - xl_0_15 - middle_0_12 + middle_0_13 - middle_0_14 >= -3
- xl_0_12 - xl_0_13 - xl_0_15 - middle_0_12 - middle_0_13 + middle_0_14 >= -4
middle_0_12 + xr_0_12 - xl_1_9 >= 0
middle_0_12 - xr_0_12 + xl_1_9 >= 0
-1 middle_0_12 + xr_0_12 + xl_1_9 >= 0
-1 middle_0_12 - xr_0_12 - xl_1_9 >= -2
middle_0_12 + xl_1_12 - xr_1_19 >= 0
middle_0_12 - xl_1_12 + xr_1_19 >= 0
-1 middle_0_12 + xl_1_12 + xr_1_19 >= 0
-1 middle_0_12 - xl_1_12 - xr_1_19 >= -2
middle_0_13 + xr_0_13 - xl_1_10 >= 0
middle_0_13 - xr_0_13 + xl_1_10 >= 0
-1 middle_0_13 + xr_0_13 + xl_1_10 >= 0
-1 middle_0_13 - xr_0_13 - xl_1_10 >= -2
middle_0_13 + xl_1_13 - xr_1_20 >= 0
middle_0_13 - xl_1_13 + xr_1_20 >= 0
-1 middle_0_13 + xl_1_13 + xr_1_20 >= 0
-1 middle_0_13 - xl_1_13 - xr_1_20 >= -2
middle_0_14 + xr_0_14 - xl_1_11 >= 0
middle_0_14 - xr_0_14 + xl_1_11 >= 0
-1 middle_0_14 + xr_0_14 + xl_1_11 >= 0
-1 middle_0_14 - xr_0_14 - xl_1_11 >= -2
middle_0_14 + xl_1_14 - xr_1_21 >= 0
middle_0_14 - xl_1_14 + xr_1_21 >= 0
-1 middle_0_14 + xl_1_14 + xr_1_21 >= 0
-1 middle_0_14 - xl_1_14 - xr_1_21 >= -2
middle_0_15 + xr_0_15 - xl_1_12 >= 0
middle_0_15 - xr_0_15 + xl_1_12 >= 0
-1 middle_0_15 + xr_0_15 + xl_1_12 >= 0
-1 middle_0_15 - xr_0_15 - xl_1_12 >= -2
middle_0_15 + xl_1_15 - xr_1_22 >= 0
middle_0_15 - xl_1_15 + xr_1_22 >= 0
-1 middle_0_15 + xl_1_15 + xr_1_22 >= 0
-1 middle_0_15 - xl_1_15 - xr_1_22 >= -2
- pr_0_4_0 - pr_0_4_1 >= -1
- xl_0_18 + middle_0_19 + pr_0_4_0 >= 0
- xl_0_18 + xl_0_19 - pr_0_4_1 >= -1
- middle_0_19 + pr_0_4_0 + pr_0_4_1 >= 0
xl_0_18 - xl_0_19 - middle_0_16 + pr_0_4_0 >= -1
xl_0_19 - middle_0_16 - middle_0_19 - pr_0_4_1 >= -2
- xl_0_18 - xl_0_19 - middle_0_19 + pr_0_4_1 >= -2
- xl_0_17 + xl_0_18 + middle_0_19 + pr_0_4_1 >= 0
xl_0_18 + middle_0_16 - pr_0_4_0 + pr_0_4_1 >= 0
- xl_0_18 - xl_0_19 + middle_0_16 - middle_0_17 - middle_0_18 >= -3
- xl_0_16 - xl_0_17 + xl_0_18 + xl_0_19 - middle_0_19 >= -2
xl_0_16 + xl_0_17 + xl_0_18 + xl_0_19 - middle_0_19 >= 0
- xl_0_16 + xl_0_18 - xl_0_19 - middle_0_16 - middle_0_19 >= -3
xl_0_17 - xl_0_18 - middle_0_16 + middle_0_17 - middle_0_19 >= -2
- xl_0_18 + middle_0_16 + middle_0_17 - middle_0_18 - middle_0_19 >= -2
- xl_0_19 + middle_0_16 - middle_0_17 + middle_0_18 - middle_0_19 >= -2
- xl_0_16 + xl_0_17 + xl_0_18 + xl_0_19 + middle_0_19 >= 0
xl_0_16 + xl_0_18 + xl_0_19 - middle_0_16 + middle_0_19 >= 0
xl_0_19 + middle_0_16 - middle_0_17 + middle_0_18 + middle_0_19 >= 0
xl_0_16 + xl_0_19 + middle_0_18 + middle_0_19 - pr_0_4_0 >= 0
xl_0_19 + middle_0_16 - middle_0_17 - middle_0_18 + pr_0_4_0 >= -1
xl_0_17 + xl_0_18 - xl_0_19 + middle_0_19 + pr_0_4_0 >= 0
middle_0_16 + middle_0_17 - middle_0_18 + middle_0_19 + pr_0_4_0 >= 0
xl_0_16 + xl_0_18 - xl_0_19 - middle_0_19 - pr_0_4_1 >= -2
- xl_0_18 + middle_0_16 + middle_0_17 + middle_0_18 + pr_0_4_1 >= 0
xl_0_18 + middle_0_16 + middle_0_17 + middle_0_18 + pr_0_4_0 - pr_0_4_1 >= 0
- xl_0_16 + xl_0_19 - middle_0_16 - middle_0_18 + middle_0_19 + pr_0_4_1 >= -2
- xl_0_16 + xl_0_17 - xl_0_18 - xl_0_19 - middle_0_16 - middle_0_17 - middle_0_18 >= -5
- xl_0_16 - xl_0_17 - xl_0_18 - xl_0_19 - middle_0_16 + middle_0_17 - middle_0_18 >= -5
xl_0_16 + xl_0_17 - xl_0_18 - xl_0_19 - middle_0_16 - middle_0_17 + middle_0_18 >= -3
xl_0_16 - xl_0_17 - xl_0_18 - xl_0_19 - middle_0_16 + middle_0_17 + middle_0_18 >= -3
- xl_0_16 + xl_0_17 - xl_0_18 - xl_0_19 + middle_0_17 + middle_0_18 + pr_0_4_1 >= -2
xl_0_16 - xl_0_17 - xl_0_19 - middle_0_17 - middle_0_18 + middle_0_19 + pr_0_4_1 >= -3
- xl_0_17 - xl_0_18 - middle_0_16 - middle_0_17 - middle_0_19 >= -4
xl_0_16 + xl_0_17 - xl_0_18 - xl_0_19 - middle_0_16 + middle_0_17 - middle_0_18 >= -3
- xl_0_16 - xl_0_17 - xl_0_19 - middle_0_16 - middle_0_17 + middle_0_18 >= -4
middle_0_16 + xr_0_16 - xl_1_13 >= 0
middle_0_16 - xr_0_16 + xl_1_13 >= 0
-1 middle_0_16 + xr_0_16 + xl_1_13 >= 0
-1 middle_0_16 - xr_0_16 - xl_1_13 >= -2
middle_0_16 + xl_1_16 - xr_1_23 >= 0
middle_0_16 - xl_1_16 + xr_1_23 >= 0
-1 middle_0_16 + xl_1_16 + xr_1_23 >= 0
-1 middle_0_16 - xl_1_16 - xr_1_23 >= -2
middle_0_17 + xr_0_17 - xl_1_14 >= 0
middle_0_17 - xr_0_17 + xl_1_14 >= 0
-1 middle_0_17 + xr_0_17 + xl_1_14 >= 0
-1 middle_0_17 - xr_0_17 - xl_1_14 >= -2
middle_0_17 + xl_1_17 - xr_1_24 >= 0
middle_0_17 - xl_1_17 + xr_1_24 >= 0
-1 middle_0_17 + xl_1_17 + xr_1_24 >= 0
-1 middle_0_17 - xl_1_17 - xr_1_24 >= -2
middle_0_18 + xr_0_18 - xl_1_15 >= 0
middle_0_18 - xr_0_18 + xl_1_15 >= 0
-1 middle_0_18 + xr_0_18 + xl_1_15 >= 0
-1 middle_0_18 - xr_0_18 - xl_1_15 >= -2
middle_0_18 + xl_1_18 - xr_1_25 >= 0
middle_0_18 - xl_1_18 + xr_1_25 >= 0
-1 middle_0_18 + xl_1_18 + xr_1_25 >= 0
-1 middle_0_18 - xl_1_18 - xr_1_25 >= -2
middle_0_19 + xr_0_19 - xl_1_16 >= 0
middle_0_19 - xr_0_19 + xl_1_16 >= 0
-1 middle_0_19 + xr_0_19 + xl_1_16 >= 0
-1 middle_0_19 - xr_0_19 - xl_1_16 >= -2
middle_0_19 + xl_1_19 - xr_1_26 >= 0
middle_0_19 - xl_1_19 + xr_1_26 >= 0
-1 middle_0_19 + xl_1_19 + xr_1_26 >= 0
-1 middle_0_19 - xl_1_19 - xr_1_26 >= -2
- pr_0_5_0 - pr_0_5_1 >= -1
- xl_0_22 + middle_0_23 + pr_0_5_0 >= 0
- xl_0_22 + xl_0_23 - pr_0_5_1 >= -1
- middle_0_23 + pr_0_5_0 + pr_0_5_1 >= 0
xl_0_22 - xl_0_23 - middle_0_20 + pr_0_5_0 >= -1
xl_0_23 - middle_0_20 - middle_0_23 - pr_0_5_1 >= -2
- xl_0_22 - xl_0_23 - middle_0_23 + pr_0_5_1 >= -2
- xl_0_21 + xl_0_22 + middle_0_23 + pr_0_5_1 >= 0
xl_0_22 + middle_0_20 - pr_0_5_0 + pr_0_5_1 >= 0
- xl_0_22 - xl_0_23 + middle_0_20 - middle_0_21 - middle_0_22 >= -3
- xl_0_20 - xl_0_21 + xl_0_22 + xl_0_23 - middle_0_23 >= -2
xl_0_20 + xl_0_21 + xl_0_22 + xl_0_23 - middle_0_23 >= 0
- xl_0_20 + xl_0_22 - xl_0_23 - middle_0_20 - middle_0_23 >= -3
xl_0_21 - xl_0_22 - middle_0_20 + middle_0_21 - middle_0_23 >= -2
- xl_0_22 + middle_0_20 + middle_0_21 - middle_0_22 - middle_0_23 >= -2
- xl_0_23 + middle_0_20 - middle_0_21 + middle_0_22 - middle_0_23 >= -2
- xl_0_20 + xl_0_21 + xl_0_22 + xl_0_23 + middle_0_23 >= 0
xl_0_20 + xl_0_22 + xl_0_23 - middle_0_20 + middle_0_23 >= 0
xl_0_23 + middle_0_20 - middle_0_21 + middle_0_22 + middle_0_23 >= 0
xl_0_20 + xl_0_23 + middle_0_22 + middle_0_23 - pr_0_5_0 >= 0
xl_0_23 + middle_0_20 - middle_0_21 - middle_0_22 + pr_0_5_0 >= -1
xl_0_21 + xl_0_22 - xl_0_23 + middle_0_23 + pr_0_5_0 >= 0
middle_0_20 + middle_0_21 - middle_0_22 + middle_0_23 + pr_0_5_0 >= 0
xl_0_20 + xl_0_22 - xl_0_23 - middle_0_23 - pr_0_5_1 >= -2
- xl_0_22 + middle_0_20 + middle_0_21 + middle_0_22 + pr_0_5_1 >= 0
xl_0_22 + middle_0_20 + middle_0_21 + middle_0_22 + pr_0_5_0 - pr_0_5_1 >= 0
- xl_0_20 + xl_0_23 - middle_0_20 - middle_0_22 + middle_0_23 + pr_0_5_1 >= -2
- xl_0_20 + xl_0_21 - xl_0_22 - xl_0_23 - middle_0_20 - middle_0_21 - middle_0_22 >= -5
- xl_0_20 - xl_0_21 - xl_0_22 - xl_0_23 - middle_0_20 + middle_0_21 - middle_0_22 >= -5
xl_0_20 + xl_0_21 - xl_0_22 - xl_0_23 - middle_0_20 - middle_0_21 + middle_0_22 >= -3
xl_0_20 - xl_0_21 - xl_0_22 - xl_0_23 - middle_0_20 + middle_0_21 + middle_0_22 >= -3
- xl_0_20 + xl_0_21 - xl_0_22 - xl_0_23 + middle_0_21 + middle_0_22 + pr_0_5_1 >= -2
xl_0_20 - xl_0_21 - xl_0_23 - middle_0_21 - middle_0_22 + middle_0_23 + pr_0_5_1 >= -3
- xl_0_21 - xl_0_22 - middle_0_20 - middle_0_21 - middle_0_23 >= -4
xl_0_20 + xl_0_21 - xl_0_22 - xl_0_23 - middle_0_20 + middle_0_21 - middle_0_22 >= -3
- xl_0_20 - xl_0_21 - xl_0_23 - middle_0_20 - middle_0_21 + middle_0_22 >= -4
middle_0_20 + xr_0_20 - xl_1_17 >= 0
middle_0_20 - xr_0_20 + xl_1_17 >= 0
-1 middle_0_20 + xr_0_20 + xl_1_17 >= 0
-1 middle_0_20 - xr_0_20 - xl_1_17 >= -2
middle_0_20 + xl_1_20 - xr_1_27 >= 0
middle_0_20 - xl_1_20 + xr_1_27 >= 0
-1 middle_0_20 + xl_1_20 + xr_1_27 >= 0
-1 middle_0_20 - xl_1_20 - xr_1_27 >= -2
middle_0_21 + xr_0_21 - xl_1_18 >= 0
middle_0_21 - xr_0_21 + xl_1_18 >= 0
-1 middle_0_21 + xr_0_21 + xl_1_18 >= 0
-1 middle_0_21 - xr_0_21 - xl_1_18 >= -2
middle_0_21 + xl_1_21 - xr_1_28 >= 0
middle_0_21 - xl_1_21 + xr_1_28 >= 0
-1 middle_0_21 + xl_1_21 + xr_1_28 >= 0
-1 middle_0_21 - xl_1_21 - xr_1_28 >= -2
middle_0_22 + xr_0_22 - xl_1_19 >= 0
middle_0_22 - xr_0_22 + xl_1_19 >= 0
-1 middle_0_22 + xr_0_22 + xl_1_19 >= 0
-1 middle_0_22 - xr_0_22 - xl_1_19 >= -2
middle_0_22 + xl_1_22 - xr_1_29 >= 0
middle_0_22 - xl_1_22 + xr_1_29 >= 0
-1 middle_0_22 + xl_1_22 + xr_1_29 >= 0
-1 middle_0_22 - xl_1_22 - xr_1_29 >= -2
middle_0_23 + xr_0_23 - xl_1_20 >= 0
middle_0_23 - xr_0_23 + xl_1_20 >= 0
-1 middle_0_23 + xr_0_23 + xl_1_20 >= 0
-1 middle_0_23 - xr_0_23 - xl_1_20 >= -2
middle_0_23 + xl_1_23 - xr_1_30 >= 0
middle_0_23 - xl_1_23 + xr_1_30 >= 0
-1 middle_0_23 + xl_1_23 + xr_1_30 >= 0
-1 middle_0_23 - xl_1_23 - xr_1_30 >= -2
- pr_0_6_0 - pr_0_6_1 >= -1
- xl_0_26 + middle_0_27 + pr_0_6_0 >= 0
- xl_0_26 + xl_0_27 - pr_0_6_1 >= -1
- middle_0_27 + pr_0_6_0 + pr_0_6_1 >= 0
xl_0_26 - xl_0_27 - middle_0_24 + pr_0_6_0 >= -1
xl_0_27 - middle_0_24 - middle_0_27 - pr_0_6_1 >= -2
- xl_0_26 - xl_0_27 - middle_0_27 + pr_0_6_1 >= -2
- xl_0_25 + xl_0_26 + middle_0_27 + pr_0_6_1 >= 0
xl_0_26 + middle_0_24 - pr_0_6_0 + pr_0_6_1 >= 0
- xl_0_26 - xl_0_27 + middle_0_24 - middle_0_25 - middle_0_26 >= -3
- xl_0_24 - xl_0_25 + xl_0_26 + xl_0_27 - middle_0_27 >= -2
xl_0_24 + xl_0_25 + xl_0_26 + xl_0_27 - middle_0_27 >= 0
- xl_0_24 + xl_0_26 - xl_0_27 - middle_0_24 - middle_0_27 >= -3
xl_0_25 - xl_0_26 - middle_0_24 + middle_0_25 - middle_0_27 >= -2
- xl_0_26 + middle_0_24 + middle_0_25 - middle_0_26 - middle_0_27 >= -2
- xl_0_27 + middle_0_24 - middle_0_25 + middle_0_26 - middle_0_27 >= -2
- xl_0_24 + xl_0_25 + xl_0_26 + xl_0_27 + middle_0_27 >= 0
xl_0_24 + xl_0_26 + xl_0_27 - middle_0_24 + middle_0_27 >= 0
xl_0_27 + middle_0_24 - middle_0_25 + middle_0_26 + middle_0_27 >= 0
xl_0_24 + xl_0_27 + middle_0_26 + middle_0_27 - pr_0_6_0 >= 0
xl_0_27 + middle_0_24 - middle_0_25 - middle_0_26 + pr_0_6_0 >= -1
xl_0_25 + xl_0_26 - xl_0_27 + middle_0_27 + pr_0_6_0 >= 0
middle_0_24 + middle_0_25 - middle_0_26 + middle_0_27 + pr_0_6_0 >= 0
xl_0_24 + xl_0_26 - xl_0_27 - middle_0_27 - pr_0_6_1 >= -2
- xl_0_26 + middle_0_24 + middle_0_25 + middle_0_26 + pr_0_6_1 >= 0
xl_0_26 + middle_0_24 + middle_0_25 + middle_0_26 + pr_0_6_0 - pr_0_6_1 >= 0
- xl_0_24 + xl_0_27 - middle_0_24 - middle_0_26 + middle_0_27 + pr_0_6_1 >= -2
- xl_0_24 + xl_0_25 - xl_0_26 - xl_0_27 - middle_0_24 - middle_0_25 - middle_0_26 >= -5
- xl_0_24 - xl_0_25 - xl_0_26 - xl_0_27 - middle_0_24 + middle_0_25 - middle_0_26 >= -5
xl_0_24 + xl_0_25 - xl_0_26 - xl_0_27 - middle_0_24 - middle_0_25 + middle_0_26 >= -3
xl_0_24 - xl_0_25 - xl_0_26 - xl_0_27 - middle_0_24 + middle_0_25 + middle_0_26 >= -3
- xl_0_24 + xl_0_25 - xl_0_26 - xl_0_27 + middle_0_25 + middle_0_26 + pr_0_6_1 >= -2
xl_0_24 - xl_0_25 - xl_0_27 - middle_0_25 - middle_0_26 + middle_0_27 + pr_0_6_1 >= -3
- xl_0_25 - xl_0_26 - middle_0_24 - middle_0_25 - middle_0_27 >= -4
xl_0_24 + xl_0_25 - xl_0_26 - xl_0_27 - middle_0_24 + middle_0_25 - middle_0_26 >= -3
- xl_0_24 - xl_0_25 - xl_0_27 - middle_0_24 - middle_0_25 + middle_0_26 >= -4
middle_0_24 + xr_0_24 - xl_1_21 >= 0
middle_0_24 - xr_0_24 + xl_1_21 >= 0
-1 middle_0_24 + xr_0_24 + xl_1_21 >= 0
-1 middle_0_24 - xr_0_24 - xl_1_21 >= -2
middle_0_24 + xl_1_24 - xr_1_31 >= 0
middle_0_24 - xl_1_24 + xr_1_31 >= 0
-1 middle_0_24 + xl_1_24 + xr_1_31 >= 0
-1 middle_0_24 - xl_1_24 - xr_1_31 >= -2
middle_0_25 + xr_0_25 - xl_1_22 >= 0
middle_0_25 - xr_0_25 + xl_1_22 >= 0
-1 middle_0_25 + xr_0_25 + xl_1_22 >= 0
-1 middle_0_25 - xr_0_25 - xl_1_22 >= -2
middle_0_25 + xl_1_25 - xr_1_0 >= 0
middle_0_25 - xl_1_25 + xr_1_0 >= 0
-1 middle_0_25 + xl_1_25 + xr_1_0 >= 0
-1 middle_0_25 - xl_1_25 - xr_1_0 >= -2
middle_0_26 + xr_0_26 - xl_1_23 >= 0
middle_0_26 - xr_0_26 + xl_1_23 >= 0
-1 middle_0_26 + xr_0_26 + xl_1_23 >= 0
-1 middle_0_26 - xr_0_26 - xl_1_23 >= -2
middle_0_26 + xl_1_26 - xr_1_1 >= 0
middle_0_26 - xl_1_26 + xr_1_1 >= 0
-1 middle_0_26 + xl_1_26 + xr_1_1 >= 0
-1 middle_0_26 - xl_1_26 - xr_1_1 >= -2
middle_0_27 + xr_0_27 - xl_1_24 >= 0
middle_0_27 - xr_0_27 + xl_1_24 >= 0
-1 middle_0_27 + xr_0_27 + xl_1_24 >= 0
-1 middle_0_27 - xr_0_27 - xl_1_24 >= -2
middle_0_27 + xl_1_27 - xr_1_2 >= 0
middle_0_27 - xl_1_27 + xr_1_2 >= 0
-1 middle_0_27 + xl_1_27 + xr_1_2 >= 0
-1 middle_0_27 - xl_1_27 - xr_1_2 >= -2
- pr_0_7_0 - pr_0_7_1 >= -1
- xl_0_30 + middle_0_31 + pr_0_7_0 >= 0
- xl_0_30 + xl_0_31 - pr_0_7_1 >= -1
- middle_0_31 + pr_0_7_0 + pr_0_7_1 >= 0
xl_0_30 - xl_0_31 - middle_0_28 + pr_0_7_0 >= -1
xl_0_31 - middle_0_28 - middle_0_31 - pr_0_7_1 >= -2
- xl_0_30 - xl_0_31 - middle_0_31 + pr_0_7_1 >= -2
- xl_0_29 + xl_0_30 + middle_0_31 + pr_0_7_1 >= 0
xl_0_30 + middle_0_28 - pr_0_7_0 + pr_0_7_1 >= 0
- xl_0_30 - xl_0_31 + middle_0_28 - middle_0_29 - middle_0_30 >= -3
- xl_0_28 - xl_0_29 + xl_0_30 + xl_0_31 - middle_0_31 >= -2
xl_0_28 + xl_0_29 + xl_0_30 + xl_0_31 - middle_0_31 >= 0
- xl_0_28 + xl_0_30 - xl_0_31 - middle_0_28 - middle_0_31 >= -3
xl_0_29 - xl_0_30 - middle_0_28 + middle_0_29 - middle_0_31 >= -2
- xl_0_30 + middle_0_28 + middle_0_29 - middle_0_30 - middle_0_31 >= -2
- xl_0_31 + middle_0_28 - middle_0_29 + middle_0_30 - middle_0_31 >= -2
- xl_0_28 + xl_0_29 + xl_0_30 + xl_0_31 + middle_0_31 >= 0
xl_0_28 + xl_0_30 + xl_0_31 - middle_0_28 + middle_0_31 >= 0
xl_0_31 + middle_0_28 - middle_0_29 + middle_0_30 + middle_0_31 >= 0
xl_0_28 + xl_0_31 + middle_0_30 + middle_0_31 - pr_0_7_0 >= 0
xl_0_31 + middle_0_28 - middle_0_29 - middle_0_30 + pr_0_7_0 >= -1
xl_0_29 + xl_0_30 - xl_0_31 + middle_0_31 + pr_0_7_0 >= 0
middle_0_28 + middle_0_29 - middle_0_30 + middle_0_31 + pr_0_7_0 >= 0
xl_0_28 + xl_0_30 - xl_0_31 - middle_0_31 - pr_0_7_1 >= -2
- xl_0_30 + middle_0_28 + middle_0_29 + middle_0_30 + pr_0_7_1 >= 0
xl_0_30 + middle_0_28 + middle_0_29 + middle_0_30 + pr_0_7_0 - pr_0_7_1 >= 0
- xl_0_28 + xl_0_31 - middle_0_28 - middle_0_30 + middle_0_31 + pr_0_7_1 >= -2
- xl_0_28 + xl_0_29 - xl_0_30 - xl_0_31 - middle_0_28 - middle_0_29 - middle_0_30 >= -5
- xl_0_28 - xl_0_29 - xl_0_30 - xl_0_31 - middle_0_28 + middle_0_29 - middle_0_30 >= -5
xl_0_28 + xl_0_29 - xl_0_30 - xl_0_31 - middle_0_28 - middle_0_29 + middle_0_30 >= -3
xl_0_28 - xl_0_29 - xl_0_30 - xl_0_31 - middle_0_28 + middle_0_29 + middle_0_30 >= -3
- xl_0_28 + xl_0_29 - xl_0_30 - xl_0_31 + middle_0_29 + middle_0_30 + pr_0_7_1 >= -2
xl_0_28 - xl_0_29 - xl_0_31 - middle_0_29 - middle_0_30 + middle_0_31 + pr_0_7_1 >= -3
- xl_0_29 - xl_0_30 - middle_0_28 - middle_0_29 - middle_0_31 >= -4
xl_0_28 + xl_0_29 - xl_0_30 - xl_0_31 - middle_0_28 + middle_0_29 - middle_0_30 >= -3
- xl_0_28 - xl_0_29 - xl_0_31 - middle_0_28 - middle_0_29 + middle_0_30 >= -4
middle_0_28 + xr_0_28 - xl_1_25 >= 0
middle_0_28 - xr_0_28 + xl_1_25 >= 0
-1 middle_0_28 + xr_0_28 + xl_1_25 >= 0
-1 middle_0_28 - xr_0_28 - xl_1_25 >= -2
middle_0_28 + xl_1_28 - xr_1_3 >= 0
middle_0_28 - xl_1_28 + xr_1_3 >= 0
-1 middle_0_28 + xl_1_28 + xr_1_3 >= 0
-1 middle_0_28 - xl_1_28 - xr_1_3 >= -2
middle_0_29 + xr_0_29 - xl_1_26 >= 0
middle_0_29 - xr_0_29 + xl_1_26 >= 0
-1 middle_0_29 + xr_0_29 + xl_1_26 >= 0
-1 middle_0_29 - xr_0_29 - xl_1_26 >= -2
middle_0_29 + xl_1_29 - xr_1_4 >= 0
middle_0_29 - xl_1_29 + xr_1_4 >= 0
-1 middle_0_29 + xl_1_29 + xr_1_4 >= 0
-1 middle_0_29 - xl_1_29 - xr_1_4 >= -2
middle_0_30 + xr_0_30 - xl_1_27 >= 0
middle_0_30 - xr_0_30 + xl_1_27 >= 0
-1 middle_0_30 + xr_0_30 + xl_1_27 >= 0
-1 middle_0_30 - xr_0_30 - xl_1_27 >= -2
middle_0_30 + xl_1_30 - xr_1_5 >= 0
middle_0_30 - xl_1_30 + xr_1_5 >= 0
-1 middle_0_30 + xl_1_30 + xr_1_5 >= 0
-1 middle_0_30 - xl_1_30 - xr_1_5 >= -2
middle_0_31 + xr_0_31 - xl_1_28 >= 0
middle_0_31 - xr_0_31 + xl_1_28 >= 0
-1 middle_0_31 + xr_0_31 + xl_1_28 >= 0
-1 middle_0_31 - xr_0_31 - xl_1_28 >= -2
middle_0_31 + xl_1_31 - xr_1_6 >= 0
middle_0_31 - xl_1_31 + xr_1_6 >= 0
-1 middle_0_31 + xl_1_31 + xr_1_6 >= 0
-1 middle_0_31 - xl_1_31 - xr_1_6 >= -2
- pr_1_0_0 - pr_1_0_1 >= -1
- xl_1_2 + middle_1_3 + pr_1_0_0 >= 0
- xl_1_2 + xl_1_3 - pr_1_0_1 >= -1
- middle_1_3 + pr_1_0_0 + pr_1_0_1 >= 0
xl_1_2 - xl_1_3 - middle_1_0 + pr_1_0_0 >= -1
xl_1_3 - middle_1_0 - middle_1_3 - pr_1_0_1 >= -2
- xl_1_2 - xl_1_3 - middle_1_3 + pr_1_0_1 >= -2
- xl_1_1 + xl_1_2 + middle_1_3 + pr_1_0_1 >= 0
xl_1_2 + middle_1_0 - pr_1_0_0 + pr_1_0_1 >= 0
- xl_1_2 - xl_1_3 + middle_1_0 - middle_1_1 - middle_1_2 >= -3
- xl_1_0 - xl_1_1 + xl_1_2 + xl_1_3 - middle_1_3 >= -2
xl_1_0 + xl_1_1 + xl_1_2 + xl_1_3 - middle_1_3 >= 0
- xl_1_0 + xl_1_2 - xl_1_3 - middle_1_0 - middle_1_3 >= -3
xl_1_1 - xl_1_2 - middle_1_0 + middle_1_1 - middle_1_3 >= -2
- xl_1_2 + middle_1_0 + middle_1_1 - middle_1_2 - middle_1_3 >= -2
- xl_1_3 + middle_1_0 - middle_1_1 + middle_1_2 - middle_1_3 >= -2
- xl_1_0 + xl_1_1 + xl_1_2 + xl_1_3 + middle_1_3 >= 0
xl_1_0 + xl_1_2 + xl_1_3 - middle_1_0 + middle_1_3 >= 0
xl_1_3 + middle_1_0 - middle_1_1 + middle_1_2 + middle_1_3 >= 0
xl_1_0 + xl_1_3 + middle_1_2 + middle_1_3 - pr_1_0_0 >= 0
xl_1_3 + middle_1_0 - middle_1_1 - middle_1_2 + pr_1_0_0 >= -1
xl_1_1 + xl_1_2 - xl_1_3 + middle_1_3 + pr_1_0_0 >= 0
middle_1_0 + middle_1_1 - middle_1_2 + middle_1_3 + pr_1_0_0 >= 0
xl_1_0 + xl_1_2 - xl_1_3 - middle_1_3 - pr_1_0_1 >= -2
- xl_1_2 + middle_1_0 + middle_1_1 + middle_1_2 + pr_1_0_1 >= 0
xl_1_2 + middle_1_0 + middle_1_1 + middle_1_2 + pr_1_0_0 - pr_1_0_1 >= 0
- xl_1_0 + xl_1_3 - middle_1_0 - middle_1_2 + middle_1_3 + pr_1_0_1 >= -2
- xl_1_0 + xl_1_1 - xl_1_2 - xl_1_3 - middle_1_0 - middle_1_1 - middle_1_2 >= -5
- xl_1_0 - xl_1_1 - xl_1_2 - xl_1_3 - middle_1_0 + middle_1_1 - middle_1_2 >= -5
xl_1_0 + xl_1_1 - xl_1_2 - xl_1_3 - middle_1_0 - middle_1_1 + middle_1_2 >= -3
xl_1_0 - xl_1_1 - xl_1_2 - xl_1_3 - middle_1_0 + middle_1_1 + middle_1_2 >= -3
- xl_1_0 + xl_1_1 - xl_1_2 - xl_1_3 + middle_1_1 + middle_1_2 + pr_1_0_1 >= -2
xl_1_0 - xl_1_1 - xl_1_3 - middle_1_1 - middle_1_2 + middle_1_3 + pr_1_0_1 >= -3
- xl_1_1 - xl_1_2 - middle_1_0 - middle_1_1 - middle_1_3 >= -4
xl_1_0 + xl_1_1 - xl_1_2 - xl_1_3 - middle_1_0 + middle_1_1 - middle_1_2 >= -3
- xl_1_0 - xl_1_1 - xl_1_3 - middle_1_0 - middle_1_1 + middle_1_2 >= -4
middle_1_0 + xr_1_0 - xl_2_29 >= 0
middle_1_0 - xr_1_0 + xl_2_29 >= 0
-1 middle_1_0 + xr_1_0 + xl_2_29 >= 0
-1 middle_1_0 - xr_1_0 - xl_2_29 >= -2
middle_1_0 + xl_2_0 - xr_2_7 >= 0
middle_1_0 - xl_2_0 + xr_2_7 >= 0
-1 middle_1_0 + xl_2_0 + xr_2_7 >= 0
-1 middle_1_0 - xl_2_0 - xr_2_7 >= -2
middle_1_1 + xr_1_1 - xl_2_30 >= 0
middle_1_1 - xr_1_1 + xl_2_30 >= 0
-1 middle_1_1 + xr_1_1 + xl_2_30 >= 0
-1 middle_1_1 - xr_1_1 - xl_2_30 >= -2
middle_1_1 + xl_2_1 - xr_2_8 >= 0
middle_1_1 - xl_2_1 + xr_2_8 >= 0
-1 middle_1_1 + xl_2_1 + xr_2_8 >= 0
-1 middle_1_1 - xl_2_1 - xr_2_8 >= -2
middle_1_2 + xr_1_2 - xl_2_31 >= 0
middle_1_2 - xr_1_2 + xl_2_31 >= 0
-1 middle_1_2 + xr_1_2 + xl_2_31 >= 0
-1 middle_1_2 - xr_1_2 - xl_2_31 >= -2
middle_1_2 + xl_2_2 - xr_2_9 >= 0
middle_1_2 - xl_2_2 + xr_2_9 >= 0
-1 middle_1_2 + xl_2_2 + xr_2_9 >= 0
-1 middle_1_2 - xl_2_2 - xr_2_9 >= -2
middle_1_3 + xr_1_3 - xl_2_0 >= 0
middle_1_3 - xr_1_3 + xl_2_0 >= 0
-1 middle_1_3 + xr_1_3 + xl_2_0 >= 0
-1 middle_1_3 - xr_1_3 - xl_2_0 >= -2
middle_1_3 + xl_2_3 - xr_2_10 >= 0
middle_1_3 - xl_2_3 + xr_2_10 >= 0
-1 middle_1_3 + xl_2_3 + xr_2_10 >= 0
-1 middle_1_3 - xl_2_3 - xr_2_10 >= -2
- pr_1_1_0 - pr_1_1_1 >= -1
- xl_1_6 + middle_1_7 + pr_1_1_0 >= 0
- xl_1_6 + xl_1_7 - pr_1_1_1 >= -1
- middle_1_7 + pr_1_1_0 + pr_1_1_1 >= 0
xl_1_6 - xl_1_7 - middle_1_4 + pr_1_1_0 >= -1
xl_1_7 - middle_1_4 - middle_1_7 - pr_1_1_1 >= -2
- xl_1_6 - xl_1_7 - middle_1_7 + pr_1_1_1 >= -2
- xl_1_5 + xl_1_6 + middle_1_7 + pr_1_1_1 >= 0
xl_1_6 + middle_1_4 - pr_1_1_0 + pr_1_1_1 >= 0
- xl_1_6 - xl_1_7 + middle_1_4 - middle_1_5 - middle_1_6 >= -3
- xl_1_4 - xl_1_5 + xl_1_6 + xl_1_7 - middle_1_7 >= -2
xl_1_4 + xl_1_5 + xl_1_6 + xl_1_7 - middle_1_7 >= 0
- xl_1_4 + xl_1_6 - xl_1_7 - middle_1_4 - middle_1_7 >= -3
xl_1_5 - xl_1_6 - middle_1_4 + middle_1_5 - middle_1_7 >= -2
- xl_1_6 + middle_1_4 + middle_1_5 - middle_1_6 - middle_1_7 >= -2
- xl_1_7 + middle_1_4 - middle_1_5 + middle_1_6 - middle_1_7 >= -2
- xl_1_4 + xl_1_5 + xl_1_6 + xl_1_7 + middle_1_7 >= 0
xl_1_4 + xl_1_6 + xl_1_7 - middle_1_4 + middle_1_7 >= 0
xl_1_7 + middle_1_4 - middle_1_5 + middle_1_6 + middle_1_7 >= 0
xl_1_4 + xl_1_7 + middle_1_6 + middle_1_7 - pr_1_1_0 >= 0
xl_1_7 + middle_1_4 - middle_1_5 - middle_1_6 + pr_1_1_0 >= -1
xl_1_5 + xl_1_6 - xl_1_7 + middle_1_7 + pr_1_1_0 >= 0
middle_1_4 + middle_1_5 - middle_1_6 + middle_1_7 + pr_1_1_0 >= 0
xl_1_4 + xl_1_6 - xl_1_7 - middle_1_7 - pr_1_1_1 >= -2
- xl_1_6 + middle_1_4 + middle_1_5 + middle_1_6 + pr_1_1_1 >= 0
xl_1_6 + middle_1_4 + middle_1_5 + middle_1_6 + pr_1_1_0 - pr_1_1_1 >= 0
- xl_1_4 + xl_1_7 - middle_1_4 - middle_1_6 + middle_1_7 + pr_1_1_1 >= -2
- xl_1_4 + xl_1_5 - xl_1_6 - xl_1_7 - middle_1_4 - middle_1_5 - middle_1_6 >= -5
- xl_1_4 - xl_1_5 - xl_1_6 - xl_1_7 - middle_1_4 + middle_1_5 - middle_1_6 >= -5
xl_1_4 + xl_1_5 - xl_1_6 - xl_1_7 - middle_1_4 - middle_1_5 + middle_1_6 >= -3
xl_1_4 - xl_1_5 - xl_1_6 - xl_1_7 - middle_1_4 + middle_1_5 + middle_1_6 >= -3
- xl_1_4 + xl_1_5 - xl_1_6 - xl_1_7 + middle_1_5 + middle_1_6 + pr_1_1_1 >= -2
xl_1_4 - xl_1_5 - xl_1_7 - middle_1_5 - middle_1_6 + middle_1_7 + pr_1_1_1 >= -3
- xl_1_5 - xl_1_6 - middle_1_4 - middle_1_5 - middle_1_7 >= -4
xl_1_4 + xl_1_5 - xl_1_6 - xl_1_7 - middle_1_4 + middle_1_5 - middle_1_6 >= -3
- xl_1_4 - xl_1_5 - xl_1_7 - middle_1_4 - middle_1_5 + middle_1_6 >= -4
middle_1_4 + xr_1_4 - xl_2_1 >= 0
middle_1_4 - xr_1_4 + xl_2_1 >= 0
-1 middle_1_4 + xr_1_4 + xl_2_1 >= 0
-1 middle_1_4 - xr_1_4 - xl_2_1 >= -2
middle_1_4 + xl_2_4 - xr_2_11 >= 0
middle_1_4 - xl_2_4 + xr_2_11 >= 0
-1 middle_1_4 + xl_2_4 + xr_2_11 >= 0
-1 middle_1_4 - xl_2_4 - xr_2_11 >= -2
middle_1_5 + xr_1_5 - xl_2_2 >= 0
middle_1_5 - xr_1_5 + xl_2_2 >= 0
-1 middle_1_5 + xr_1_5 + xl_2_2 >= 0
-1 middle_1_5 - xr_1_5 - xl_2_2 >= -2
middle_1_5 + xl_2_5 - xr_2_12 >= 0
middle_1_5 - xl_2_5 + xr_2_12 >= 0
-1 middle_1_5 + xl_2_5 + xr_2_12 >= 0
-1 middle_1_5 - xl_2_5 - xr_2_12 >= -2
middle_1_6 + xr_1_6 - xl_2_3 >= 0
middle_1_6 - xr_1_6 + xl_2_3 >= 0
-1 middle_1_6 + xr_1_6 + xl_2_3 >= 0
-1 middle_1_6 - xr_1_6 - xl_2_3 >= -2
middle_1_6 + xl_2_6 - xr_2_13 >= 0
middle_1_6 - xl_2_6 + xr_2_13 >= 0
-1 middle_1_6 + xl_2_6 + xr_2_13 >= 0
-1 middle_1_6 - xl_2_6 - xr_2_13 >= -2
middle_1_7 + xr_1_7 - xl_2_4 >= 0
middle_1_7 - xr_1_7 + xl_2_4 >= 0
-1 middle_1_7 + xr_1_7 + xl_2_4 >= 0
-1 middle_1_7 - xr_1_7 - xl_2_4 >= -2
middle_1_7 + xl_2_7 - xr_2_14 >= 0
middle_1_7 - xl_2_7 + xr_2_14 >= 0
-1 middle_1_7 + xl_2_7 + xr_2_14 >= 0
-1 middle_1_7 - xl_2_7 - xr_2_14 >= -2
- pr_1_2_0 - pr_1_2_1 >= -1
- xl_1_10 + middle_1_11 + pr_1_2_0 >= 0
- xl_1_10 + xl_1_11 - pr_1_2_1 >= -1
- middle_1_11 + pr_1_2_0 + pr_1_2_1 >= 0
xl_1_10 - xl_1_11 - middle_1_8 + pr_1_2_0 >= -1
xl_1_11 - middle_1_8 - middle_1_11 - pr_1_2_1 >= -2
- xl_1_10 - xl_1_11 - middle_1_11 + pr_1_2_1 >= -2
- xl_1_9 + xl_1_10 + middle_1_11 + pr_1_2_1 >= 0
xl_1_10 + middle_1_8 - pr_1_2_0 + pr_1_2_1 >= 0
- xl_1_10 - xl_1_11 + middle_1_8 - middle_1_9 - middle_1_10 >= -3
- xl_1_8 - xl_1_9 + xl_1_10 + xl_1_11 - middle_1_11 >= -2
xl_1_8 + xl_1_9 + xl_1_10 + xl_1_11 - middle_1_11 >= 0
- xl_1_8 + xl_1_10 - xl_1_11 - middle_1_8 - middle_1_11 >= -3
xl_1_9 - xl_1_10 - middle_1_8 + middle_1_9 - middle_1_11 >= -2
- xl_1_10 + middle_1_8 + middle_1_9 - middle_1_10 - middle_1_11 >= -2
- xl_1_11 + middle_1_8 - middle_1_9 + middle_1_10 - middle_1_11 >= -2
- xl_1_8 + xl_1_9 + xl_1_10 + xl_1_11 + middle_1_11 >= 0
xl_1_8 + xl_1_10 + xl_1_11 - middle_1_8 + middle_1_11 >= 0
xl_1_11 + middle_1_8 - middle_1_9 + middle_1_10 + middle_1_11 >= 0
xl_1_8 + xl_1_11 + middle_1_10 + middle_1_11 - pr_1_2_0 >= 0
xl_1_11 + middle_1_8 - middle_1_9 - middle_1_10 + pr_1_2_0 >= -1
xl_1_9 + xl_1_10 - xl_1_11 + middle_1_11 + pr_1_2_0 >= 0
middle_1_8 + middle_1_9 - middle_1_10 + middle_1_11 + pr_1_2_0 >= 0
xl_1_8 + xl_1_10 - xl_1_11 - middle_1_11 - pr_1_2_1 >= -2
- xl_1_10 + middle_1_8 + middle_1_9 + middle_1_10 + pr_1_2_1 >= 0
xl_1_10 + middle_1_8 + middle_1_9 + middle_1_10 + pr_1_2_0 - pr_1_2_1 >= 0
- xl_1_8 + xl_1_11 - middle_1_8 - middle_1_10 + middle_1_11 + pr_1_2_1 >= -2
- xl_1_8 + xl_1_9 - xl_1_10 - xl_1_11 - middle_1_8 - middle_1_9 - middle_1_10 >= -5
- xl_1_8 - xl_1_9 - xl_1_10 - xl_1_11 - middle_1_8 + middle_1_9 - middle_1_10 >= -5
xl_1_8 + xl_1_9 - xl_1_10 - xl_1_11 - middle_1_8 - middle_1_9 + middle_1_10 >= -3
xl_1_8 - xl_1_9 - xl_1_10 - xl_1_11 - middle_1_8 + middle_1_9 + middle_1_10 >= -3
- xl_1_8 + xl_1_9 - xl_1_10 - xl_1_11 + middle_1_9 + middle_1_10 + pr_1_2_1 >= -2
xl_1_8 - xl_1_9 - xl_1_11 - middle_1_9 - middle_1_10 + middle_1_11 + pr_1_2_1 >= -3
- xl_1_9 - xl_1_10 - middle_1_8 - middle_1_9 - middle_1_11 >= -4
xl_1_8 + xl_1_9 - xl_1_10 - xl_1_11 - middle_1_8 + middle_1_9 - middle_1_10 >= -3
- xl_1_8 - xl_1_9 - xl_1_11 - middle_1_8 - middle_1_9 + middle_1_10 >= -4
middle_1_8 + xr_1_8 - xl_2_5 >= 0
middle_1_8 - xr_1_8 + xl_2_5 >= 0
-1 middle_1_8 + xr_1_8 + xl_2_5 >= 0
-1 middle_1_8 - xr_1_8 - xl_2_5 >= -2
middle_1_8 + xl_2_8 - xr_2_15 >= 0
middle_1_8 - xl_2_8 + xr_2_15 >= 0
-1 middle_1_8 + xl_2_8 + xr_2_15 >= 0
-1 middle_1_8 - xl_2_8 - xr_2_15 >= -2
middle_1_9 + xr_1_9 - xl_2_6 >= 0
middle_1_9 - xr_1_9 + xl_2_6 >= 0
-1 middle_1_9 + xr_1_9 + xl_2_6 >= 0
-1 middle_1_9 - xr_1_9 - xl_2_6 >= -2
middle_1_9 + xl_2_9 - xr_2_16 >= 0
middle_1_9 - xl_2_9 + xr_2_16 >= 0
-1 middle_1_9 + xl_2_9 + xr_2_16 >= 0
-1 middle_1_9 - xl_2_9 - xr_2_16 >= -2
middle_1_10 + xr_1_10 - xl_2_7 >= 0
middle_1_10 - xr_1_10 + xl_2_7 >= 0
-1 middle_1_10 + xr_1_10 + xl_2_7 >= 0
-1 middle_1_10 - xr_1_10 - xl_2_7 >= -2
middle_1_10 + xl_2_10 - xr_2_17 >= 0
middle_1_10 - xl_2_10 + xr_2_17 >= 0
-1 middle_1_10 + xl_2_10 + xr_2_17 >= 0
-1 middle_1_10 - xl_2_10 - xr_2_17 >= -2
middle_1_11 + xr_1_11 - xl_2_8 >= 0
middle_1_11 - xr_1_11 + xl_2_8 >= 0
-1 middle_1_11 + xr_1_11 + xl_2_8 >= 0
-1 middle_1_11 - xr_1_11 - xl_2_8 >= -2
middle_1_11 + xl_2_11 - xr_2_18 >= 0
middle_1_11 - xl_2_11 + xr_2_18 >= 0
-1 middle_1_11 + xl_2_11 + xr_2_18 >= 0
-1 middle_1_11 - xl_2_11 - xr_2_18 >= -2
- pr_1_3_0 - pr_1_3_1 >= -1
- xl_1_14 + middle_1_15 + pr_1_3_0 >= 0
- xl_1_14 + xl_1_15 - pr_1_3_1 >= -1
- middle_1_15 + pr_1_3_0 + pr_1_3_1 >= 0
xl_1_14 - xl_1_15 - middle_1_12 + pr_1_3_0 >= -1
xl_1_15 - middle_1_12 - middle_1_15 - pr_1_3_1 >= -2
- xl_1_14 - xl_1_15 - middle_1_15 + pr_1_3_1 >= -2
- xl_1_13 + xl_1_14 + middle_1_15 + pr_1_3_1 >= 0
xl_1_14 + middle_1_12 - pr_1_3_0 + pr_1_3_1 >= 0
- xl_1_14 - xl_1_15 + middle_1_12 - middle_1_13 - middle_1_14 >= -3
- xl_1_12 - xl_1_13 + xl_1_14 + xl_1_15 - middle_1_15 >= -2
xl_1_12 + xl_1_13 + xl_1_14 + xl_1_15 - middle_1_15 >= 0
- xl_1_12 + xl_1_14 - xl_1_15 - middle_1_12 - middle_1_15 >= -3
xl_1_13 - xl_1_14 - middle_1_12 + middle_1_13 - middle_1_15 >= -2
- xl_1_14 + middle_1_12 + middle_1_13 - middle_1_14 - middle_1_15 >= -2
- xl_1_15 + middle_1_12 - middle_1_13 + middle_1_14 - middle_1_15 >= -2
- xl_1_12 + xl_1_13 + xl_1_14 + xl_1_15 + middle_1_15 >= 0
xl_1_12 + xl_1_14 + xl_1_15 - middle_1_12 + middle_1_15 >= 0
xl_1_15 + middle_1_12 - middle_1_13 + middle_1_14 + middle_1_15 >= 0
xl_1_12 + xl_1_15 + middle_1_14 + middle_1_15 - pr_1_3_0 >= 0
xl_1_15 + middle_1_12 - middle_1_13 - middle_1_14 + pr_1_3_0 >= -1
xl_1_13 + xl_1_14 - xl_1_15 + middle_1_15 + pr_1_3_0 >= 0
middle_1_12 + middle_1_13 - middle_1_14 + middle_1_15 + pr_1_3_0 >= 0
xl_1_12 + xl_1_14 - xl_1_15 - middle_1_15 - pr_1_3_1 >= -2
- xl_1_14 + middle_1_12 + middle_1_13 + middle_1_14 + pr_1_3_1 >= 0
xl_1_14 + middle_1_12 + middle_1_13 + middle_1_14 + pr_1_3_0 - pr_1_3_1 >= 0
- xl_1_12 + xl_1_15 - middle_1_12 - middle_1_14 + middle_1_15 + pr_1_3_1 >= -2
- xl_1_12 + xl_1_13 - xl_1_14 - xl_1_15 - middle_1_12 - middle_1_13 - middle_1_14 >= -5
- xl_1_12 - xl_1_13 - xl_1_14 - xl_1_15 - middle_1_12 + middle_1_13 - middle_1_14 >= -5
xl_1_12 + xl_1_13 - xl_1_14 - xl_1_15 - middle_1_12 - middle_1_13 + middle_1_14 >= -3
xl_1_12 - xl_1_13 - xl_1_14 - xl_1_15 - middle_1_12 + middle_1_13 + middle_1_14 >= -3
- xl_1_12 + xl_1_13 - xl_1_14 - xl_1_15 + middle_1_13 + middle_1_14 + pr_1_3_1 >= -2
xl_1_12 - xl_1_13 - xl_1_15 - middle_1_13 - middle_1_14 + middle_1_15 + pr_1_3_1 >= -3
- xl_1_13 - xl_1_14 - middle_1_12 - middle_1_13 - middle_1_15 >= -4
xl_1_12 + xl_1_13 - xl_1_14 - xl_1_15 - middle_1_12 + middle_1_13 - middle_1_14 >= -3
- xl_1_12 - xl_1_13 - xl_1_15 - middle_1_12 - middle_1_13 + middle_1_14 >= -4
middle_1_12 + xr_1_12 - xl_2_9 >= 0
middle_1_12 - xr_1_12 + xl_2_9 >= 0
-1 middle_1_12 + xr_1_12 + xl_2_9 >= 0
-1 middle_1_12 - xr_1_12 - xl_2_9 >= -2
middle_1_12 + xl_2_12 - xr_2_19 >= 0
middle_1_12 - xl_2_12 + xr_2_19 >= 0
-1 middle_1_12 + xl_2_12 + xr_2_19 >= 0
-1 middle_1_12 - xl_2_12 - xr_2_19 >= -2
middle_1_13 + xr_1_13 - xl_2_10 >= 0
middle_1_13 - xr_1_13 + xl_2_10 >= 0
-1 middle_1_13 + xr_1_13 + xl_2_10 >= 0
-1 middle_1_13 - xr_1_13 - xl_2_10 >= -2
middle_1_13 + xl_2_13 - xr_2_20 >= 0
middle_1_13 - xl_2_13 + xr_2_20 >= 0
-1 middle_1_13 + xl_2_13 + xr_2_20 >= 0
-1 middle_1_13 - xl_2_13 - xr_2_20 >= -2
middle_1_14 + xr_1_14 - xl_2_11 >= 0
middle_1_14 - xr_1_14 + xl_2_11 >= 0
-1 middle_1_14 + xr_1_14 + xl_2_11 >= 0
-1 middle_1_14 - xr_1_14 - xl_2_11 >= -2
middle_1_14 + xl_2_14 - xr_2_21 >= 0
middle_1_14 - xl_2_14 + xr_2_21 >= 0
-1 middle_1_14 + xl_2_14 + xr_2_21 >= 0
-1 middle_1_14 - xl_2_14 - xr_2_21 >= -2
middle_1_15 + xr_1_15 - xl_2_12 >= 0
middle_1_15 - xr_1_15 + xl_2_12 >= 0
-1 middle_1_15 + xr_1_15 + xl_2_12 >= 0
-1 middle_1_15 - xr_1_15 - xl_2_12 >= -2
middle_1_15 + xl_2_15 - xr_2_22 >= 0
middle_1_15 - xl_2_15 + xr_2_22 >= 0
-1 middle_1_15 + xl_2_15 + xr_2_22 >= 0
-1 middle_1_15 - xl_2_15 - xr_2_22 >= -2
- pr_1_4_0 - pr_1_4_1 >= -1
- xl_1_18 + middle_1_19 + pr_1_4_0 >= 0
- xl_1_18 + xl_1_19 - pr_1_4_1 >= -1
- middle_1_19 + pr_1_4_0 + pr_1_4_1 >= 0
xl_1_18 - xl_1_19 - middle_1_16 + pr_1_4_0 >= -1
xl_1_19 - middle_1_16 - middle_1_19 - pr_1_4_1 >= -2
- xl_1_18 - xl_1_19 - middle_1_19 + pr_1_4_1 >= -2
- xl_1_17 + xl_1_18 + middle_1_19 + pr_1_4_1 >= 0
xl_1_18 + middle_1_16 - pr_1_4_0 + pr_1_4_1 >= 0
- xl_1_18 - xl_1_19 + middle_1_16 - middle_1_17 - middle_1_18 >= -3
- xl_1_16 - xl_1_17 + xl_1_18 + xl_1_19 - middle_1_19 >= -2
xl_1_16 + xl_1_17 + xl_1_18 + xl_1_19 - middle_1_19 >= 0
- xl_1_16 + xl_1_18 - xl_1_19 - middle_1_16 - middle_1_19 >= -3
xl_1_17 - xl_1_18 - middle_1_16 + middle_1_17 - middle_1_19 >= -2
- xl_1_18 + middle_1_16 + middle_1_17 - middle_1_18 - middle_1_19 >= -2
- xl_1_19 + middle_1_16 - middle_1_17 + middle_1_18 - middle_1_19 >= -2
- xl_1_16 + xl_1_17 + xl_1_18 + xl_1_19 + middle_1_19 >= 0
xl_1_16 + xl_1_18 + xl_1_19 - middle_1_16 + middle_1_19 >= 0
xl_1_19 + middle_1_16 - middle_1_17 + middle_1_18 + middle_1_19 >= 0
xl_1_16 + xl_1_19 + middle_1_18 + middle_1_19 - pr_1_4_0 >= 0
xl_1_19 + middle_1_16 - middle_1_17 - middle_1_18 + pr_1_4_0 >= -1
xl_1_17 + xl_1_18 - xl_1_19 + middle_1_19 + pr_1_4_0 >= 0
middle_1_16 + middle_1_17 - middle_1_18 + middle_1_19 + pr_1_4_0 >= 0
xl_1_16 + xl_1_18 - xl_1_19 - middle_1_19 - pr_1_4_1 >= -2
- xl_1_18 + middle_1_16 + middle_1_17 + middle_1_18 + pr_1_4_1 >= 0
xl_1_18 + middle_1_16 + middle_1_17 + middle_1_18 + pr_1_4_0 - pr_1_4_1 >= 0
- xl_1_16 + xl_1_19 - middle_1_16 - middle_1_18 + middle_1_19 + pr_1_4_1 >= -2
- xl_1_16 + xl_1_17 - xl_1_18 - xl_1_19 - middle_1_16 - middle_1_17 - middle_1_18 >= -5
- xl_1_16 - xl_1_17 - xl_1_18 - xl_1_19 - middle_1_16 + middle_1_17 - middle_1_18 >= -5
xl_1_16 + xl_1_17 - xl_1_18 - xl_1_19 - middle_1_16 - middle_1_17 + middle_1_18 >= -3
xl_1_16 - xl_1_17 - xl_1_18 - xl_1_19 - middle_1_16 + middle_1_17 + middle_1_18 >= -3
- xl_1_16 + xl_1_17 - xl_1_18 - xl_1_19 + middle_1_17 + middle_1_18 + pr_1_4_1 >= -2
xl_1_16 - xl_1_17 - xl_1_19 - middle_1_17 - middle_1_18 + middle_1_19 + pr_1_4_1 >= -3
- xl_1_17 - xl_1_18 - middle_1_16 - middle_1_17 - middle_1_19 >= -4
xl_1_16 + xl_1_17 - xl_1_18 - xl_1_19 - middle_1_16 + middle_1_17 - middle_1_18 >= -3
- xl_1_16 - xl_1_17 - xl_1_19 - middle_1_16 - middle_1_17 + middle_1_18 >= -4
middle_1_16 + xr_1_16 - xl_2_13 >= 0
middle_1_16 - xr_1_16 + xl_2_13 >= 0
-1 middle_1_16 + xr_1_16 + xl_2_13 >= 0
-1 middle_1_16 - xr_1_16 - xl_2_13 >= -2
middle_1_16 + xl_2_16 - xr_2_23 >= 0
middle_1_16 - xl_2_16 + xr_2_23 >= 0
-1 middle_1_16 + xl_2_16 + xr_2_23 >= 0
-1 middle_1_16 - xl_2_16 - xr_2_23 >= -2
middle_1_17 + xr_1_17 - xl_2_14 >= 0
middle_1_17 - xr_1_17 + xl_2_14 >= 0
-1 middle_1_17 + xr_1_17 + xl_2_14 >= 0
-1 middle_1_17 - xr_1_17 - xl_2_14 >= -2
middle_1_17 + xl_2_17 - xr_2_24 >= 0
middle_1_17 - xl_2_17 + xr_2_24 >= 0
-1 middle_1_17 + xl_2_17 + xr_2_24 >= 0
-1 middle_1_17 - xl_2_17 - xr_2_24 >= -2
middle_1_18 + xr_1_18 - xl_2_15 >= 0
middle_1_18 - xr_1_18 + xl_2_15 >= 0
-1 middle_1_18 + xr_1_18 + xl_2_15 >= 0
-1 middle_1_18 - xr_1_18 - xl_2_15 >= -2
middle_1_18 + xl_2_18 - xr_2_25 >= 0
middle_1_18 - xl_2_18 + xr_2_25 >= 0
-1 middle_1_18 + xl_2_18 + xr_2_25 >= 0
-1 middle_1_18 - xl_2_18 - xr_2_25 >= -2
middle_1_19 + xr_1_19 - xl_2_16 >= 0
middle_1_19 - xr_1_19 + xl_2_16 >= 0
-1 middle_1_19 + xr_1_19 + xl_2_16 >= 0
-1 middle_1_19 - xr_1_19 - xl_2_16 >= -2
middle_1_19 + xl_2_19 - xr_2_26 >= 0
middle_1_19 - xl_2_19 + xr_2_26 >= 0
-1 middle_1_19 + xl_2_19 + xr_2_26 >= 0
-1 middle_1_19 - xl_2_19 - xr_2_26 >= -2
- pr_1_5_0 - pr_1_5_1 >= -1
- xl_1_22 + middle_1_23 + pr_1_5_0 >= 0
- xl_1_22 + xl_1_23 - pr_1_5_1 >= -1
- middle_1_23 + pr_1_5_0 + pr_1_5_1 >= 0
xl_1_22 - xl_1_23 - middle_1_20 + pr_1_5_0 >= -1
xl_1_23 - middle_1_20 - middle_1_23 - pr_1_5_1 >= -2
- xl_1_22 - xl_1_23 - middle_1_23 + pr_1_5_1 >= -2
- xl_1_21 + xl_1_22 + middle_1_23 + pr_1_5_1 >= 0
xl_1_22 + middle_1_20 - pr_1_5_0 + pr_1_5_1 >= 0
- xl_1_22 - xl_1_23 + middle_1_20 - middle_1_21 - middle_1_22 >= -3
- xl_1_20 - xl_1_21 + xl_1_22 + xl_1_23 - middle_1_23 >= -2
xl_1_20 + xl_1_21 + xl_1_22 + xl_1_23 - middle_1_23 >= 0
- xl_1_20 + xl_1_22 - xl_1_23 - middle_1_20 - middle_1_23 >= -3
xl_1_21 - xl_1_22 - middle_1_20 + middle_1_21 - middle_1_23 >= -2
- xl_1_22 + middle_1_20 + middle_1_21 - middle_1_22 - middle_1_23 >= -2
- xl_1_23 + middle_1_20 - middle_1_21 + middle_1_22 - middle_1_23 >= -2
- xl_1_20 + xl_1_21 + xl_1_22 + xl_1_23 + middle_1_23 >= 0
xl_1_20 + xl_1_22 + xl_1_23 - middle_1_20 + middle_1_23 >= 0
xl_1_23 + middle_1_20 - middle_1_21 + middle_1_22 + middle_1_23 >= 0
xl_1_20 + xl_1_23 + middle_1_22 + middle_1_23 - pr_1_5_0 >= 0
xl_1_23 + middle_1_20 - middle_1_21 - middle_1_22 + pr_1_5_0 >= -1
xl_1_21 + xl_1_22 - xl_1_23 + middle_1_23 + pr_1_5_0 >= 0
middle_1_20 + middle_1_21 - middle_1_22 + middle_1_23 + pr_1_5_0 >= 0
xl_1_20 + xl_1_22 - xl_1_23 - middle_1_23 - pr_1_5_1 >= -2
- xl_1_22 + middle_1_20 + middle_1_21 + middle_1_22 + pr_1_5_1 >= 0
xl_1_22 + middle_1_20 + middle_1_21 + middle_1_22 + pr_1_5_0 - pr_1_5_1 >= 0
- xl_1_20 + xl_1_23 - middle_1_20 - middle_1_22 + middle_1_23 + pr_1_5_1 >= -2
- xl_1_20 + xl_1_21 - xl_1_22 - xl_1_23 - middle_1_20 - middle_1_21 - middle_1_22 >= -5
- xl_1_20 - xl_1_21 - xl_1_22 - xl_1_23 - middle_1_20 + middle_1_21 - middle_1_22 >= -5
xl_1_20 + xl_1_21 - xl_1_22 - xl_1_23 - middle_1_20 - middle_1_21 + middle_1_22 >= -3
xl_1_20 - xl_1_21 - xl_1_22 - xl_1_23 - middle_1_20 + middle_1_21 + middle_1_22 >= -3
- xl_1_20 + xl_1_21 - xl_1_22 - xl_1_23 + middle_1_21 + middle_1_22 + pr_1_5_1 >= -2
xl_1_20 - xl_1_21 - xl_1_23 - middle_1_21 - middle_1_22 + middle_1_23 + pr_1_5_1 >= -3
- xl_1_21 - xl_1_22 - middle_1_20 - middle_1_21 - middle_1_23 >= -4
xl_1_20 + xl_1_21 - xl_1_22 - xl_1_23 - middle_1_20 + middle_1_21 - middle_1_22 >= -3
- xl_1_20 - xl_1_21 - xl_1_23 - middle_1_20 - middle_1_21 + middle_1_22 >= -4
middle_1_20 + xr_1_20 - xl_2_17 >= 0
middle_1_20 - xr_1_20 + xl_2_17 >= 0
-1 middle_1_20 + xr_1_20 + xl_2_17 >= 0
-1 middle_1_20 - xr_1_20 - xl_2_17 >= -2
middle_1_20 + xl_2_20 - xr_2_27 >= 0
middle_1_20 - xl_2_20 + xr_2_27 >= 0
-1 middle_1_20 + xl_2_20 + xr_2_27 >= 0
-1 middle_1_20 - xl_2_20 - xr_2_27 >= -2
middle_1_21 + xr_1_21 - xl_2_18 >= 0
middle_1_21 - xr_1_21 + xl_2_18 >= 0
-1 middle_1_21 + xr_1_21 + xl_2_18 >= 0
-1 middle_1_21 - xr_1_21 - xl_2_18 >= -2
middle_1_21 + xl_2_21 - xr_2_28 >= 0
middle_1_21 - xl_2_21 + xr_2_28 >= 0
-1 middle_1_21 + xl_2_21 + xr_2_28 >= 0
-1 middle_1_21 - xl_2_21 - xr_2_28 >= -2
middle_1_22 + xr_1_22 - xl_2_19 >= 0
middle_1_22 - xr_1_22 + xl_2_19 >= 0
-1 middle_1_22 + xr_1_22 + xl_2_19 >= 0
-1 middle_1_22 - xr_1_22 - xl_2_19 >= -2
middle_1_22 + xl_2_22 - xr_2_29 >= 0
middle_1_22 - xl_2_22 + xr_2_29 >= 0
-1 middle_1_22 + xl_2_22 + xr_2_29 >= 0
-1 middle_1_22 - xl_2_22 - xr_2_29 >= -2
middle_1_23 + xr_1_23 - xl_2_20 >= 0
middle_1_23 - xr_1_23 + xl_2_20 >= 0
-1 middle_1_23 + xr_1_23 + xl_2_20 >= 0
-1 middle_1_23 - xr_1_23 - xl_2_20 >= -2
middle_1_23 + xl_2_23 - xr_2_30 >= 0
middle_1_23 - xl_2_23 + xr_2_30 >= 0
-1 middle_1_23 + xl_2_23 + xr_2_30 >= 0
-1 middle_1_23 - xl_2_23 - xr_2_30 >= -2
- pr_1_6_0 - pr_1_6_1 >= -1
- xl_1_26 + middle_1_27 + pr_1_6_0 >= 0
- xl_1_26 + xl_1_27 - pr_1_6_1 >= -1
- middle_1_27 + pr_1_6_0 + pr_1_6_1 >= 0
xl_1_26 - xl_1_27 - middle_1_24 + pr_1_6_0 >= -1
xl_1_27 - middle_1_24 - middle_1_27 - pr_1_6_1 >= -2
- xl_1_26 - xl_1_27 - middle_1_27 + pr_1_6_1 >= -2
- xl_1_25 + xl_1_26 + middle_1_27 + pr_1_6_1 >= 0
xl_1_26 + middle_1_24 - pr_1_6_0 + pr_1_6_1 >= 0
- xl_1_26 - xl_1_27 + middle_1_24 - middle_1_25 - middle_1_26 >= -3
- xl_1_24 - xl_1_25 + xl_1_26 + xl_1_27 - middle_1_27 >= -2
xl_1_24 + xl_1_25 + xl_1_26 + xl_1_27 - middle_1_27 >= 0
- xl_1_24 + xl_1_26 - xl_1_27 - middle_1_24 - middle_1_27 >= -3
xl_1_25 - xl_1_26 - middle_1_24 + middle_1_25 - middle_1_27 >= -2
- xl_1_26 + middle_1_24 + middle_1_25 - middle_1_26 - middle_1_27 >= -2
- xl_1_27 + middle_1_24 - middle_1_25 + middle_1_26 - middle_1_27 >= -2
- xl_1_24 + xl_1_25 + xl_1_26 + xl_1_27 + middle_1_27 >= 0
xl_1_24 + xl_1_26 + xl_1_27 - middle_1_24 + middle_1_27 >= 0
xl_1_27 + middle_1_24 - middle_1_25 + middle_1_26 + middle_1_27 >= 0
xl_1_24 + xl_1_27 + middle_1_26 + middle_1_27 - pr_1_6_0 >= 0
xl_1_27 + middle_1_24 - middle_1_25 - middle_1_26 + pr_1_6_0 >= -1
xl_1_25 + xl_1_26 - xl_1_27 + middle_1_27 + pr_1_6_0 >= 0
middle_1_24 + middle_1_25 - middle_1_26 + middle_1_27 + pr_1_6_0 >= 0
xl_1_24 + xl_1_26 - xl_1_27 - middle_1_27 - pr_1_6_1 >= -2
- xl_1_26 + middle_1_24 + middle_1_25 + middle_1_26 + pr_1_6_1 >= 0
xl_1_26 + middle_1_24 + middle_1_25 + middle_1_26 + pr_1_6_0 - pr_1_6_1 >= 0
- xl_1_24 + xl_1_27 - middle_1_24 - middle_1_26 + middle_1_27 + pr_1_6_1 >= -2
- xl_1_24 + xl_1_25 - xl_1_26 - xl_1_27 - middle_1_24 - middle_1_25 - middle_1_26 >= -5
- xl_1_24 - xl_1_25 - xl_1_26 - xl_1_27 - middle_1_24 + middle_1_25 - middle_1_26 >= -5
xl_1_24 + xl_1_25 - xl_1_26 - xl_1_27 - middle_1_24 - middle_1_25 + middle_1_26 >= -3
xl_1_24 - xl_1_25 - xl_1_26 - xl_1_27 - middle_1_24 + middle_1_25 + middle_1_26 >= -3
- xl_1_24 + xl_1_25 - xl_1_26 - xl_1_27 + middle_1_25 + middle_1_26 + pr_1_6_1 >= -2
xl_1_24 - xl_1_25 - xl_1_27 - middle_1_25 - middle_1_26 + middle_1_27 + pr_1_6_1 >= -3
- xl_1_25 - xl_1_26 - middle_1_24 - middle_1_25 - middle_1_27 >= -4
xl_1_24 + xl_1_25 - xl_1_26 - xl_1_27 - middle_1_24 + middle_1_25 - middle_1_26 >= -3
- xl_1_24 - xl_1_25 - xl_1_27 - middle_1_24 - middle_1_25 + middle_1_26 >= -4
middle_1_24 + xr_1_24 - xl_2_21 >= 0
middle_1_24 - xr_1_24 + xl_2_21 >= 0
-1 middle_1_24 + xr_1_24 + xl_2_21 >= 0
-1 middle_1_24 - xr_1_24 - xl_2_21 >= -2
middle_1_24 + xl_2_24 - xr_2_31 >= 0
middle_1_24 - xl_2_24 + xr_2_31 >= 0
-1 middle_1_24 + xl_2_24 + xr_2_31 >= 0
-1 middle_1_24 - xl_2_24 - xr_2_31 >= -2
middle_1_25 + xr_1_25 - xl_2_22 >= 0
middle_1_25 - xr_1_25 + xl_2_22 >= 0
-1 middle_1_25 + xr_1_25 + xl_2_22 >= 0
-1 middle_1_25 - xr_1_25 - xl_2_22 >= -2
middle_1_25 + xl_2_25 - xr_2_0 >= 0
middle_1_25 - xl_2_25 + xr_2_0 >= 0
-1 middle_1_25 + xl_2_25 + xr_2_0 >= 0
-1 middle_1_25 - xl_2_25 - xr_2_0 >= -2
middle_1_26 + xr_1_26 - xl_2_23 >= 0
middle_1_26 - xr_1_26 + xl_2_23 >= 0
-1 middle_1_26 + xr_1_26 + xl_2_23 >= 0
-1 middle_1_26 - xr_1_26 - xl_2_23 >= -2
middle_1_26 + xl_2_26 - xr_2_1 >= 0
middle_1_26 - xl_2_26 + xr_2_1 >= 0
-1 middle_1_26 + xl_2_26 + xr_2_1 >= 0
-1 middle_1_26 - xl_2_26 - xr_2_1 >= -2
middle_1_27 + xr_1_27 - xl_2_24 >= 0
middle_1_27 - xr_1_27 + xl_2_24 >= 0
-1 middle_1_27 + xr_1_27 + xl_2_24 >= 0
-1 middle_1_27 - xr_1_27 - xl_2_24 >= -2
middle_1_27 + xl_2_27 - xr_2_2 >= 0
middle_1_27 - xl_2_27 + xr_2_2 >= 0
-1 middle_1_27 + xl_2_27 + xr_2_2 >= 0
-1 middle_1_27 - xl_2_27 - xr_2_2 >= -2
- pr_1_7_0 - pr_1_7_1 >= -1
- xl_1_30 + middle_1_31 + pr_1_7_0 >= 0
- xl_1_30 + xl_1_31 - pr_1_7_1 >= -1
- middle_1_31 + pr_1_7_0 + pr_1_7_1 >= 0
xl_1_30 - xl_1_31 - middle_1_28 + pr_1_7_0 >= -1
xl_1_31 - middle_1_28 - middle_1_31 - pr_1_7_1 >= -2
- xl_1_30 - xl_1_31 - middle_1_31 + pr_1_7_1 >= -2
- xl_1_29 + xl_1_30 + middle_1_31 + pr_1_7_1 >= 0
xl_1_30 + middle_1_28 - pr_1_7_0 + pr_1_7_1 >= 0
- xl_1_30 - xl_1_31 + middle_1_28 - middle_1_29 - middle_1_30 >= -3
- xl_1_28 - xl_1_29 + xl_1_30 + xl_1_31 - middle_1_31 >= -2
xl_1_28 + xl_1_29 + xl_1_30 + xl_1_31 - middle_1_31 >= 0
- xl_1_28 + xl_1_30 - xl_1_31 - middle_1_28 - middle_1_31 >= -3
xl_1_29 - xl_1_30 - middle_1_28 + middle_1_29 - middle_1_31 >= -2
- xl_1_30 + middle_1_28 + middle_1_29 - middle_1_30 - middle_1_31 >= -2
- xl_1_31 + middle_1_28 - middle_1_29 + middle_1_30 - middle_1_31 >= -2
- xl_1_28 + xl_1_29 + xl_1_30 + xl_1_31 + middle_1_31 >= 0
xl_1_28 + xl_1_30 + xl_1_31 - middle_1_28 + middle_1_31 >= 0
xl_1_31 + middle_1_28 - middle_1_29 + middle_1_30 + middle_1_31 >= 0
xl_1_28 + xl_1_31 + middle_1_30 + middle_1_31 - pr_1_7_0 >= 0
xl_1_31 + middle_1_28 - middle_1_29 - middle_1_30 + pr_1_7_0 >= -1
xl_1_29 + xl_1_30 - xl_1_31 + middle_1_31 + pr_1_7_0 >= 0
middle_1_28 + middle_1_29 - middle_1_30 + middle_1_31 + pr_1_7_0 >= 0
xl_1_28 + xl_1_30 - xl_1_31 - middle_1_31 - pr_1_7_1 >= -2
- xl_1_30 + middle_1_28 + middle_1_29 + middle_1_30 + pr_1_7_1 >= 0
xl_1_30 + middle_1_28 + middle_1_29 + middle_1_30 + pr_1_7_0 - pr_1_7_1 >= 0
- xl_1_28 + xl_1_31 - middle_1_28 - middle_1_30 + middle_1_31 + pr_1_7_1 >= -2
- xl_1_28 + xl_1_29 - xl_1_30 - xl_1_31 - middle_1_28 - middle_1_29 - middle_1_30 >= -5
- xl_1_28 - xl_1_29 - xl_1_30 - xl_1_31 - middle_1_28 + middle_1_29 - middle_1_30 >= -5
xl_1_28 + xl_1_29 - xl_1_30 - xl_1_31 - middle_1_28 - middle_1_29 + middle_1_30 >= -3
xl_1_28 - xl_1_29 - xl_1_30 - xl_1_31 - middle_1_28 + middle_1_29 + middle_1_30 >= -3
- xl_1_28 + xl_1_29 - xl_1_30 - xl_1_31 + middle_1_29 + middle_1_30 + pr_1_7_1 >= -2
xl_1_28 - xl_1_29 - xl_1_31 - middle_1_29 - middle_1_30 + middle_1_31 + pr_1_7_1 >= -3
- xl_1_29 - xl_1_30 - middle_1_28 - middle_1_29 - middle_1_31 >= -4
xl_1_28 + xl_1_29 - xl_1_30 - xl_1_31 - middle_1_28 + middle_1_29 - middle_1_30 >= -3
- xl_1_28 - xl_1_29 - xl_1_31 - middle_1_28 - middle_1_29 + middle_1_30 >= -4
middle_1_28 + xr_1_28 - xl_2_25 >= 0
middle_1_28 - xr_1_28 + xl_2_25 >= 0
-1 middle_1_28 + xr_1_28 + xl_2_25 >= 0
-1 middle_1_28 - xr_1_28 - xl_2_25 >= -2
middle_1_28 + xl_2_28 - xr_2_3 >= 0
middle_1_28 - xl_2_28 + xr_2_3 >= 0
-1 middle_1_28 + xl_2_28 + xr_2_3 >= 0
-1 middle_1_28 - xl_2_28 - xr_2_3 >= -2
middle_1_29 + xr_1_29 - xl_2_26 >= 0
middle_1_29 - xr_1_29 + xl_2_26 >= 0
-1 middle_1_29 + xr_1_29 + xl_2_26 >= 0
-1 middle_1_29 - xr_1_29 - xl_2_26 >= -2
middle_1_29 + xl_2_29 - xr_2_4 >= 0
middle_1_29 - xl_2_29 + xr_2_4 >= 0
-1 middle_1_29 + xl_2_29 + xr_2_4 >= 0
-1 middle_1_29 - xl_2_29 - xr_2_4 >= -2
middle_1_30 + xr_1_30 - xl_2_27 >= 0
middle_1_30 - xr_1_30 + xl_2_27 >= 0
-1 middle_1_30 + xr_1_30 + xl_2_27 >= 0
-1 middle_1_30 - xr_1_30 - xl_2_27 >= -2
middle_1_30 + xl_2_30 - xr_2_5 >= 0
middle_1_30 - xl_2_30 + xr_2_5 >= 0
-1 middle_1_30 + xl_2_30 + xr_2_5 >= 0
-1 middle_1_30 - xl_2_30 - xr_2_5 >= -2
middle_1_31 + xr_1_31 - xl_2_28 >= 0
middle_1_31 - xr_1_31 + xl_2_28 >= 0
-1 middle_1_31 + xr_1_31 + xl_2_28 >= 0
-1 middle_1_31 - xr_1_31 - xl_2_28 >= -2
middle_1_31 + xl_2_31 - xr_2_6 >= 0
middle_1_31 - xl_2_31 + xr_2_6 >= 0
-1 middle_1_31 + xl_2_31 + xr_2_6 >= 0
-1 middle_1_31 - xl_2_31 - xr_2_6 >= -2
- pr_2_0_0 - pr_2_0_1 >= -1
- xl_2_2 + middle_2_3 + pr_2_0_0 >= 0
- xl_2_2 + xl_2_3 - pr_2_0_1 >= -1
- middle_2_3 + pr_2_0_0 + pr_2_0_1 >= 0
xl_2_2 - xl_2_3 - middle_2_0 + pr_2_0_0 >= -1
xl_2_3 - middle_2_0 - middle_2_3 - pr_2_0_1 >= -2
- xl_2_2 - xl_2_3 - middle_2_3 + pr_2_0_1 >= -2
- xl_2_1 + xl_2_2 + middle_2_3 + pr_2_0_1 >= 0
xl_2_2 + middle_2_0 - pr_2_0_0 + pr_2_0_1 >= 0
- xl_2_2 - xl_2_3 + middle_2_0 - middle_2_1 - middle_2_2 >= -3
- xl_2_0 - xl_2_1 + xl_2_2 + xl_2_3 - middle_2_3 >= -2
xl_2_0 + xl_2_1 + xl_2_2 + xl_2_3 - middle_2_3 >= 0
- xl_2_0 + xl_2_2 - xl_2_3 - middle_2_0 - middle_2_3 >= -3
xl_2_1 - xl_2_2 - middle_2_0 + middle_2_1 - middle_2_3 >= -2
- xl_2_2 + middle_2_0 + middle_2_1 - middle_2_2 - middle_2_3 >= -2
- xl_2_3 + middle_2_0 - middle_2_1 + middle_2_2 - middle_2_3 >= -2
- xl_2_0 + xl_2_1 + xl_2_2 + xl_2_3 + middle_2_3 >= 0
xl_2_0 + xl_2_2 + xl_2_3 - middle_2_0 + middle_2_3 >= 0
xl_2_3 + middle_2_0 - middle_2_1 + middle_2_2 + middle_2_3 >= 0
xl_2_0 + xl_2_3 + middle_2_2 + middle_2_3 - pr_2_0_0 >= 0
xl_2_3 + middle_2_0 - middle_2_1 - middle_2_2 + pr_2_0_0 >= -1
xl_2_1 + xl_2_2 - xl_2_3 + middle_2_3 + pr_2_0_0 >= 0
middle_2_0 + middle_2_1 - middle_2_2 + middle_2_3 + pr_2_0_0 >= 0
xl_2_0 + xl_2_2 - xl_2_3 - middle_2_3 - pr_2_0_1 >= -2
- xl_2_2 + middle_2_0 + middle_2_1 + middle_2_2 + pr_2_0_1 >= 0
xl_2_2 + middle_2_0 + middle_2_1 + middle_2_2 + pr_2_0_0 - pr_2_0_1 >= 0
- xl_2_0 + xl_2_3 - middle_2_0 - middle_2_2 + middle_2_3 + pr_2_0_1 >= -2
- xl_2_0 + xl_2_1 - xl_2_2 - xl_2_3 - middle_2_0 - middle_2_1 - middle_2_2 >= -5
- xl_2_0 - xl_2_1 - xl_2_2 - xl_2_3 - middle_2_0 + middle_2_1 - middle_2_2 >= -5
xl_2_0 + xl_2_1 - xl_2_2 - xl_2_3 - middle_2_0 - middle_2_1 + middle_2_2 >= -3
xl_2_0 - xl_2_1 - xl_2_2 - xl_2_3 - middle_2_0 + middle_2_1 + middle_2_2 >= -3
- xl_2_0 + xl_2_1 - xl_2_2 - xl_2_3 + middle_2_1 + middle_2_2 + pr_2_0_1 >= -2
xl_2_0 - xl_2_1 - xl_2_3 - middle_2_1 - middle_2_2 + middle_2_3 + pr_2_0_1 >= -3
- xl_2_1 - xl_2_2 - middle_2_0 - middle_2_1 - middle_2_3 >= -4
xl_2_0 + xl_2_1 - xl_2_2 - xl_2_3 - middle_2_0 + middle_2_1 - middle_2_2 >= -3
- xl_2_0 - xl_2_1 - xl_2_3 - middle_2_0 - middle_2_1 + middle_2_2 >= -4
middle_2_0 + xr_2_0 - xl_3_29 >= 0
middle_2_0 - xr_2_0 + xl_3_29 >= 0
-1 middle_2_0 + xr_2_0 + xl_3_29 >= 0
-1 middle_2_0 - xr_2_0 - xl_3_29 >= -2
middle_2_0 + xl_3_0 - xr_3_7 >= 0
middle_2_0 - xl_3_0 + xr_3_7 >= 0
-1 middle_2_0 + xl_3_0 + xr_3_7 >= 0
-1 middle_2_0 - xl_3_0 - xr_3_7 >= -2
middle_2_1 + xr_2_1 - xl_3_30 >= 0
middle_2_1 - xr_2_1 + xl_3_30 >= 0
-1 middle_2_1 + xr_2_1 + xl_3_30 >= 0
-1 middle_2_1 - xr_2_1 - xl_3_30 >= -2
middle_2_1 + xl_3_1 - xr_3_8 >= 0
middle_2_1 - xl_3_1 + xr_3_8 >= 0
-1 middle_2_1 + xl_3_1 + xr_3_8 >= 0
-1 middle_2_1 - xl_3_1 - xr_3_8 >= -2
middle_2_2 + xr_2_2 - xl_3_31 >= 0
middle_2_2 - xr_2_2 + xl_3_31 >= 0
-1 middle_2_2 + xr_2_2 + xl_3_31 >= 0
-1 middle_2_2 - xr_2_2 - xl_3_31 >= -2
middle_2_2 + xl_3_2 - xr_3_9 >= 0
middle_2_2 - xl_3_2 + xr_3_9 >= 0
-1 middle_2_2 + xl_3_2 + xr_3_9 >= 0
-1 middle_2_2 - xl_3_2 - xr_3_9 >= -2
middle_2_3 + xr_2_3 - xl_3_0 >= 0
middle_2_3 - xr_2_3 + xl_3_0 >= 0
-1 middle_2_3 + xr_2_3 + xl_3_0 >= 0
-1 middle_2_3 - xr_2_3 - xl_3_0 >= -2
middle_2_3 + xl_3_3 - xr_3_10 >= 0
middle_2_3 - xl_3_3 + xr_3_10 >= 0
-1 middle_2_3 + xl_3_3 + xr_3_10 >= 0
-1 middle_2_3 - xl_3_3 - xr_3_10 >= -2
- pr_2_1_0 - pr_2_1_1 >= -1
- xl_2_6 + middle_2_7 + pr_2_1_0 >= 0
- xl_2_6 + xl_2_7 - pr_2_1_1 >= -1
- middle_2_7 + pr_2_1_0 + pr_2_1_1 >= 0
xl_2_6 - xl_2_7 - middle_2_4 + pr_2_1_0 >= -1
xl_2_7 - middle_2_4 - middle_2_7 - pr_2_1_1 >= -2
- xl_2_6 - xl_2_7 - middle_2_7 + pr_2_1_1 >= -2
- xl_2_5 + xl_2_6 + middle_2_7 + pr_2_1_1 >= 0
xl_2_6 + middle_2_4 - pr_2_1_0 + pr_2_1_1 >= 0
- xl_2_6 - xl_2_7 + middle_2_4 - middle_2_5 - middle_2_6 >= -3
- xl_2_4 - xl_2_5 + xl_2_6 + xl_2_7 - middle_2_7 >= -2
xl_2_4 + xl_2_5 + xl_2_6 + xl_2_7 - middle_2_7 >= 0
- xl_2_4 + xl_2_6 - xl_2_7 - middle_2_4 - middle_2_7 >= -3
xl_2_5 - xl_2_6 - middle_2_4 + middle_2_5 - middle_2_7 >= -2
- xl_2_6 + middle_2_4 + middle_2_5 - middle_2_6 - middle_2_7 >= -2
- xl_2_7 + middle_2_4 - middle_2_5 + middle_2_6 - middle_2_7 >= -2
- xl_2_4 + xl_2_5 + xl_2_6 + xl_2_7 + middle_2_7 >= 0
xl_2_4 + xl_2_6 + xl_2_7 - middle_2_4 + middle_2_7 >= 0
xl_2_7 + middle_2_4 - middle_2_5 + middle_2_6 + middle_2_7 >= 0
xl_2_4 + xl_2_7 + middle_2_6 + middle_2_7 - pr_2_1_0 >= 0
xl_2_7 + middle_2_4 - middle_2_5 - middle_2_6 + pr_2_1_0 >= -1
xl_2_5 + xl_2_6 - xl_2_7 + middle_2_7 + pr_2_1_0 >= 0
middle_2_4 + middle_2_5 - middle_2_6 + middle_2_7 + pr_2_1_0 >= 0
xl_2_4 + xl_2_6 - xl_2_7 - middle_2_7 - pr_2_1_1 >= -2
- xl_2_6 + middle_2_4 + middle_2_5 + middle_2_6 + pr_2_1_1 >= 0
xl_2_6 + middle_2_4 + middle_2_5 + middle_2_6 + pr_2_1_0 - pr_2_1_1 >= 0
- xl_2_4 + xl_2_7 - middle_2_4 - middle_2_6 + middle_2_7 + pr_2_1_1 >= -2
- xl_2_4 + xl_2_5 - xl_2_6 - xl_2_7 - middle_2_4 - middle_2_5 - middle_2_6 >= -5
- xl_2_4 - xl_2_5 - xl_2_6 - xl_2_7 - middle_2_4 + middle_2_5 - middle_2_6 >= -5
xl_2_4 + xl_2_5 - xl_2_6 - xl_2_7 - middle_2_4 - middle_2_5 + middle_2_6 >= -3
xl_2_4 - xl_2_5 - xl_2_6 - xl_2_7 - middle_2_4 + middle_2_5 + middle_2_6 >= -3
- xl_2_4 + xl_2_5 - xl_2_6 - xl_2_7 + middle_2_5 + middle_2_6 + pr_2_1_1 >= -2
xl_2_4 - xl_2_5 - xl_2_7 - middle_2_5 - middle_2_6 + middle_2_7 + pr_2_1_1 >= -3
- xl_2_5 - xl_2_6 - middle_2_4 - middle_2_5 - middle_2_7 >= -4
xl_2_4 + xl_2_5 - xl_2_6 - xl_2_7 - middle_2_4 + middle_2_5 - middle_2_6 >= -3
- xl_2_4 - xl_2_5 - xl_2_7 - middle_2_4 - middle_2_5 + middle_2_6 >= -4
middle_2_4 + xr_2_4 - xl_3_1 >= 0
middle_2_4 - xr_2_4 + xl_3_1 >= 0
-1 middle_2_4 + xr_2_4 + xl_3_1 >= 0
-1 middle_2_4 - xr_2_4 - xl_3_1 >= -2
middle_2_4 + xl_3_4 - xr_3_11 >= 0
middle_2_4 - xl_3_4 + xr_3_11 >= 0
-1 middle_2_4 + xl_3_4 + xr_3_11 >= 0
-1 middle_2_4 - xl_3_4 - xr_3_11 >= -2
middle_2_5 + xr_2_5 - xl_3_2 >= 0
middle_2_5 - xr_2_5 + xl_3_2 >= 0
-1 middle_2_5 + xr_2_5 + xl_3_2 >= 0
-1 middle_2_5 - xr_2_5 - xl_3_2 >= -2
middle_2_5 + xl_3_5 - xr_3_12 >= 0
middle_2_5 - xl_3_5 + xr_3_12 >= 0
-1 middle_2_5 + xl_3_5 + xr_3_12 >= 0
-1 middle_2_5 - xl_3_5 - xr_3_12 >= -2
middle_2_6 + xr_2_6 - xl_3_3 >= 0
middle_2_6 - xr_2_6 + xl_3_3 >= 0
-1 middle_2_6 + xr_2_6 + xl_3_3 >= 0
-1 middle_2_6 - xr_2_6 - xl_3_3 >= -2
middle_2_6 + xl_3_6 - xr_3_13 >= 0
middle_2_6 - xl_3_6 + xr_3_13 >= 0
-1 middle_2_6 + xl_3_6 + xr_3_13 >= 0
-1 middle_2_6 - xl_3_6 - xr_3_13 >= -2
middle_2_7 + xr_2_7 - xl_3_4 >= 0
middle_2_7 - xr_2_7 + xl_3_4 >= 0
-1 middle_2_7 + xr_2_7 + xl_3_4 >= 0
-1 middle_2_7 - xr_2_7 - xl_3_4 >= -2
middle_2_7 + xl_3_7 - xr_3_14 >= 0
middle_2_7 - xl_3_7 + xr_3_14 >= 0
-1 middle_2_7 + xl_3_7 + xr_3_14 >= 0
-1 middle_2_7 - xl_3_7 - xr_3_14 >= -2
- pr_2_2_0 - pr_2_2_1 >= -1
- xl_2_10 + middle_2_11 + pr_2_2_0 >= 0
- xl_2_10 + xl_2_11 - pr_2_2_1 >= -1
- middle_2_11 + pr_2_2_0 + pr_2_2_1 >= 0
xl_2_10 - xl_2_11 - middle_2_8 + pr_2_2_0 >= -1
xl_2_11 - middle_2_8 - middle_2_11 - pr_2_2_1 >= -2
- xl_2_10 - xl_2_11 - middle_2_11 + pr_2_2_1 >= -2
- xl_2_9 + xl_2_10 + middle_2_11 + pr_2_2_1 >= 0
xl_2_10 + middle_2_8 - pr_2_2_0 + pr_2_2_1 >= 0
- xl_2_10 - xl_2_11 + middle_2_8 - middle_2_9 - middle_2_10 >= -3
- xl_2_8 - xl_2_9 + xl_2_10 + xl_2_11 - middle_2_11 >= -2
xl_2_8 + xl_2_9 + xl_2_10 + xl_2_11 - middle_2_11 >= 0
- xl_2_8 + xl_2_10 - xl_2_11 - middle_2_8 - middle_2_11 >= -3
xl_2_9 - xl_2_10 - middle_2_8 + middle_2_9 - middle_2_11 >= -2
- xl_2_10 + middle_2_8 + middle_2_9 - middle_2_10 - middle_2_11 >= -2
- xl_2_11 + middle_2_8 - middle_2_9 + middle_2_10 - middle_2_11 >= -2
- xl_2_8 + xl_2_9 + xl_2_10 + xl_2_11 + middle_2_11 >= 0
xl_2_8 + xl_2_10 + xl_2_11 - middle_2_8 + middle_2_11 >= 0
xl_2_11 + middle_2_8 - middle_2_9 + middle_2_10 + middle_2_11 >= 0
xl_2_8 + xl_2_11 + middle_2_10 + middle_2_11 - pr_2_2_0 >= 0
xl_2_11 + middle_2_8 - middle_2_9 - middle_2_10 + pr_2_2_0 >= -1
xl_2_9 + xl_2_10 - xl_2_11 + middle_2_11 + pr_2_2_0 >= 0
middle_2_8 + middle_2_9 - middle_2_10 + middle_2_11 + pr_2_2_0 >= 0
xl_2_8 + xl_2_10 - xl_2_11 - middle_2_11 - pr_2_2_1 >= -2
- xl_2_10 + middle_2_8 + middle_2_9 + middle_2_10 + pr_2_2_1 >= 0
xl_2_10 + middle_2_8 + middle_2_9 + middle_2_10 + pr_2_2_0 - pr_2_2_1 >= 0
- xl_2_8 + xl_2_11 - middle_2_8 - middle_2_10 + middle_2_11 + pr_2_2_1 >= -2
- xl_2_8 + xl_2_9 - xl_2_10 - xl_2_11 - middle_2_8 - middle_2_9 - middle_2_10 >= -5
- xl_2_8 - xl_2_9 - xl_2_10 - xl_2_11 - middle_2_8 + middle_2_9 - middle_2_10 >= -5
xl_2_8 + xl_2_9 - xl_2_10 - xl_2_11 - middle_2_8 - middle_2_9 + middle_2_10 >= -3
xl_2_8 - xl_2_9 - xl_2_10 - xl_2_11 - middle_2_8 + middle_2_9 + middle_2_10 >= -3
- xl_2_8 + xl_2_9 - xl_2_10 - xl_2_11 + middle_2_9 + middle_2_10 + pr_2_2_1 >= -2
xl_2_8 - xl_2_9 - xl_2_11 - middle_2_9 - middle_2_10 + middle_2_11 + pr_2_2_1 >= -3
- xl_2_9 - xl_2_10 - middle_2_8 - middle_2_9 - middle_2_11 >= -4
xl_2_8 + xl_2_9 - xl_2_10 - xl_2_11 - middle_2_8 + middle_2_9 - middle_2_10 >= -3
- xl_2_8 - xl_2_9 - xl_2_11 - middle_2_8 - middle_2_9 + middle_2_10 >= -4
middle_2_8 + xr_2_8 - xl_3_5 >= 0
middle_2_8 - xr_2_8 + xl_3_5 >= 0
-1 middle_2_8 + xr_2_8 + xl_3_5 >= 0
-1 middle_2_8 - xr_2_8 - xl_3_5 >= -2
middle_2_8 + xl_3_8 - xr_3_15 >= 0
middle_2_8 - xl_3_8 + xr_3_15 >= 0
-1 middle_2_8 + xl_3_8 + xr_3_15 >= 0
-1 middle_2_8 - xl_3_8 - xr_3_15 >= -2
middle_2_9 + xr_2_9 - xl_3_6 >= 0
middle_2_9 - xr_2_9 + xl_3_6 >= 0
-1 middle_2_9 + xr_2_9 + xl_3_6 >= 0
-1 middle_2_9 - xr_2_9 - xl_3_6 >= -2
middle_2_9 + xl_3_9 - xr_3_16 >= 0
middle_2_9 - xl_3_9 + xr_3_16 >= 0
-1 middle_2_9 + xl_3_9 + xr_3_16 >= 0
-1 middle_2_9 - xl_3_9 - xr_3_16 >= -2
middle_2_10 + xr_2_10 - xl_3_7 >= 0
middle_2_10 - xr_2_10 + xl_3_7 >= 0
-1 middle_2_10 + xr_2_10 + xl_3_7 >= 0
-1 middle_2_10 - xr_2_10 - xl_3_7 >= -2
middle_2_10 + xl_3_10 - xr_3_17 >= 0
middle_2_10 - xl_3_10 + xr_3_17 >= 0
-1 middle_2_10 + xl_3_10 + xr_3_17 >= 0
-1 middle_2_10 - xl_3_10 - xr_3_17 >= -2
middle_2_11 + xr_2_11 - xl_3_8 >= 0
middle_2_11 - xr_2_11 + xl_3_8 >= 0
-1 middle_2_11 + xr_2_11 + xl_3_8 >= 0
-1 middle_2_11 - xr_2_11 - xl_3_8 >= -2
middle_2_11 + xl_3_11 - xr_3_18 >= 0
middle_2_11 - xl_3_11 + xr_3_18 >= 0
-1 middle_2_11 + xl_3_11 + xr_3_18 >= 0
-1 middle_2_11 - xl_3_11 - xr_3_18 >= -2
- pr_2_3_0 - pr_2_3_1 >= -1
- xl_2_14 + middle_2_15 + pr_2_3_0 >= 0
- xl_2_14 + xl_2_15 - pr_2_3_1 >= -1
- middle_2_15 + pr_2_3_0 + pr_2_3_1 >= 0
xl_2_14 - xl_2_15 - middle_2_12 + pr_2_3_0 >= -1
xl_2_15 - middle_2_12 - middle_2_15 - pr_2_3_1 >= -2
- xl_2_14 - xl_2_15 - middle_2_15 + pr_2_3_1 >= -2
- xl_2_13 + xl_2_14 + middle_2_15 + pr_2_3_1 >= 0
xl_2_14 + middle_2_12 - pr_2_3_0 + pr_2_3_1 >= 0
- xl_2_14 - xl_2_15 + middle_2_12 - middle_2_13 - middle_2_14 >= -3
- xl_2_12 - xl_2_13 + xl_2_14 + xl_2_15 - middle_2_15 >= -2
xl_2_12 + xl_2_13 + xl_2_14 + xl_2_15 - middle_2_15 >= 0
- xl_2_12 + xl_2_14 - xl_2_15 - middle_2_12 - middle_2_15 >= -3
xl_2_13 - xl_2_14 - middle_2_12 + middle_2_13 - middle_2_15 >= -2
- xl_2_14 + middle_2_12 + middle_2_13 - middle_2_14 - middle_2_15 >= -2
- xl_2_15 + middle_2_12 - middle_2_13 + middle_2_14 - middle_2_15 >= -2
- xl_2_12 + xl_2_13 + xl_2_14 + xl_2_15 + middle_2_15 >= 0
xl_2_12 + xl_2_14 + xl_2_15 - middle_2_12 + middle_2_15 >= 0
xl_2_15 + middle_2_12 - middle_2_13 + middle_2_14 + middle_2_15 >= 0
xl_2_12 + xl_2_15 + middle_2_14 + middle_2_15 - pr_2_3_0 >= 0
xl_2_15 + middle_2_12 - middle_2_13 - middle_2_14 + pr_2_3_0 >= -1
xl_2_13 + xl_2_14 - xl_2_15 + middle_2_15 + pr_2_3_0 >= 0
middle_2_12 + middle_2_13 - middle_2_14 + middle_2_15 + pr_2_3_0 >= 0
xl_2_12 + xl_2_14 - xl_2_15 - middle_2_15 - pr_2_3_1 >= -2
- xl_2_14 + middle_2_12 + middle_2_13 + middle_2_14 + pr_2_3_1 >= 0
xl_2_14 + middle_2_12 + middle_2_13 + middle_2_14 + pr_2_3_0 - pr_2_3_1 >= 0
- xl_2_12 + xl_2_15 - middle_2_12 - middle_2_14 + middle_2_15 + pr_2_3_1 >= -2
- xl_2_12 + xl_2_13 - xl_2_14 - xl_2_15 - middle_2_12 - middle_2_13 - middle_2_14 >= -5
- xl_2_12 - xl_2_13 - xl_2_14 - xl_2_15 - middle_2_12 + middle_2_13 - middle_2_14 >= -5
xl_2_12 + xl_2_13 - xl_2_14 - xl_2_15 - middle_2_12 - middle_2_13 + middle_2_14 >= -3
xl_2_12 - xl_2_13 - xl_2_14 - xl_2_15 - middle_2_12 + middle_2_13 + middle_2_14 >= -3
- xl_2_12 + xl_2_13 - xl_2_14 - xl_2_15 + middle_2_13 + middle_2_14 + pr_2_3_1 >= -2
xl_2_12 - xl_2_13 - xl_2_15 - middle_2_13 - middle_2_14 + middle_2_15 + pr_2_3_1 >= -3
- xl_2_13 - xl_2_14 - middle_2_12 - middle_2_13 - middle_2_15 >= -4
xl_2_12 + xl_2_13 - xl_2_14 - xl_2_15 - middle_2_12 + middle_2_13 - middle_2_14 >= -3
- xl_2_12 - xl_2_13 - xl_2_15 - middle_2_12 - middle_2_13 + middle_2_14 >= -4
middle_2_12 + xr_2_12 - xl_3_9 >= 0
middle_2_12 - xr_2_12 + xl_3_9 >= 0
-1 middle_2_12 + xr_2_12 + xl_3_9 >= 0
-1 middle_2_12 - xr_2_12 - xl_3_9 >= -2
middle_2_12 + xl_3_12 - xr_3_19 >= 0
middle_2_12 - xl_3_12 + xr_3_19 >= 0
-1 middle_2_12 + xl_3_12 + xr_3_19 >= 0
-1 middle_2_12 - xl_3_12 - xr_3_19 >= -2
middle_2_13 + xr_2_13 - xl_3_10 >= 0
middle_2_13 - xr_2_13 + xl_3_10 >= 0
-1 middle_2_13 + xr_2_13 + xl_3_10 >= 0
-1 middle_2_13 - xr_2_13 - xl_3_10 >= -2
middle_2_13 + xl_3_13 - xr_3_20 >= 0
middle_2_13 - xl_3_13 + xr_3_20 >= 0
-1 middle_2_13 + xl_3_13 + xr_3_20 >= 0
-1 middle_2_13 - xl_3_13 - xr_3_20 >= -2
middle_2_14 + xr_2_14 - xl_3_11 >= 0
middle_2_14 - xr_2_14 + xl_3_11 >= 0
-1 middle_2_14 + xr_2_14 + xl_3_11 >= 0
-1 middle_2_14 - xr_2_14 - xl_3_11 >= -2
middle_2_14 + xl_3_14 - xr_3_21 >= 0
middle_2_14 - xl_3_14 + xr_3_21 >= 0
-1 middle_2_14 + xl_3_14 + xr_3_21 >= 0
-1 middle_2_14 - xl_3_14 - xr_3_21 >= -2
middle_2_15 + xr_2_15 - xl_3_12 >= 0
middle_2_15 - xr_2_15 + xl_3_12 >= 0
-1 middle_2_15 + xr_2_15 + xl_3_12 >= 0
-1 middle_2_15 - xr_2_15 - xl_3_12 >= -2
middle_2_15 + xl_3_15 - xr_3_22 >= 0
middle_2_15 - xl_3_15 + xr_3_22 >= 0
-1 middle_2_15 + xl_3_15 + xr_3_22 >= 0
-1 middle_2_15 - xl_3_15 - xr_3_22 >= -2
- pr_2_4_0 - pr_2_4_1 >= -1
- xl_2_18 + middle_2_19 + pr_2_4_0 >= 0
- xl_2_18 + xl_2_19 - pr_2_4_1 >= -1
- middle_2_19 + pr_2_4_0 + pr_2_4_1 >= 0
xl_2_18 - xl_2_19 - middle_2_16 + pr_2_4_0 >= -1
xl_2_19 - middle_2_16 - middle_2_19 - pr_2_4_1 >= -2
- xl_2_18 - xl_2_19 - middle_2_19 + pr_2_4_1 >= -2
- xl_2_17 + xl_2_18 + middle_2_19 + pr_2_4_1 >= 0
xl_2_18 + middle_2_16 - pr_2_4_0 + pr_2_4_1 >= 0
- xl_2_18 - xl_2_19 + middle_2_16 - middle_2_17 - middle_2_18 >= -3
- xl_2_16 - xl_2_17 + xl_2_18 + xl_2_19 - middle_2_19 >= -2
xl_2_16 + xl_2_17 + xl_2_18 + xl_2_19 - middle_2_19 >= 0
- xl_2_16 + xl_2_18 - xl_2_19 - middle_2_16 - middle_2_19 >= -3
xl_2_17 - xl_2_18 - middle_2_16 + middle_2_17 - middle_2_19 >= -2
- xl_2_18 + middle_2_16 + middle_2_17 - middle_2_18 - middle_2_19 >= -2
- xl_2_19 + middle_2_16 - middle_2_17 + middle_2_18 - middle_2_19 >= -2
- xl_2_16 + xl_2_17 + xl_2_18 + xl_2_19 + middle_2_19 >= 0
xl_2_16 + xl_2_18 + xl_2_19 - middle_2_16 + middle_2_19 >= 0
xl_2_19 + middle_2_16 - middle_2_17 + middle_2_18 + middle_2_19 >= 0
xl_2_16 + xl_2_19 + middle_2_18 + middle_2_19 - pr_2_4_0 >= 0
xl_2_19 + middle_2_16 - middle_2_17 - middle_2_18 + pr_2_4_0 >= -1
xl_2_17 + xl_2_18 - xl_2_19 + middle_2_19 + pr_2_4_0 >= 0
middle_2_16 + middle_2_17 - middle_2_18 + middle_2_19 + pr_2_4_0 >= 0
xl_2_16 + xl_2_18 - xl_2_19 - middle_2_19 - pr_2_4_1 >= -2
- xl_2_18 + middle_2_16 + middle_2_17 + middle_2_18 + pr_2_4_1 >= 0
xl_2_18 + middle_2_16 + middle_2_17 + middle_2_18 + pr_2_4_0 - pr_2_4_1 >= 0
- xl_2_16 + xl_2_19 - middle_2_16 - middle_2_18 + middle_2_19 + pr_2_4_1 >= -2
- xl_2_16 + xl_2_17 - xl_2_18 - xl_2_19 - middle_2_16 - middle_2_17 - middle_2_18 >= -5
- xl_2_16 - xl_2_17 - xl_2_18 - xl_2_19 - middle_2_16 + middle_2_17 - middle_2_18 >= -5
xl_2_16 + xl_2_17 - xl_2_18 - xl_2_19 - middle_2_16 - middle_2_17 + middle_2_18 >= -3
xl_2_16 - xl_2_17 - xl_2_18 - xl_2_19 - middle_2_16 + middle_2_17 + middle_2_18 >= -3
- xl_2_16 + xl_2_17 - xl_2_18 - xl_2_19 + middle_2_17 + middle_2_18 + pr_2_4_1 >= -2
xl_2_16 - xl_2_17 - xl_2_19 - middle_2_17 - middle_2_18 + middle_2_19 + pr_2_4_1 >= -3
- xl_2_17 - xl_2_18 - middle_2_16 - middle_2_17 - middle_2_19 >= -4
xl_2_16 + xl_2_17 - xl_2_18 - xl_2_19 - middle_2_16 + middle_2_17 - middle_2_18 >= -3
- xl_2_16 - xl_2_17 - xl_2_19 - middle_2_16 - middle_2_17 + middle_2_18 >= -4
middle_2_16 + xr_2_16 - xl_3_13 >= 0
middle_2_16 - xr_2_16 + xl_3_13 >= 0
-1 middle_2_16 + xr_2_16 + xl_3_13 >= 0
-1 middle_2_16 - xr_2_16 - xl_3_13 >= -2
middle_2_16 + xl_3_16 - xr_3_23 >= 0
middle_2_16 - xl_3_16 + xr_3_23 >= 0
-1 middle_2_16 + xl_3_16 + xr_3_23 >= 0
-1 middle_2_16 - xl_3_16 - xr_3_23 >= -2
middle_2_17 + xr_2_17 - xl_3_14 >= 0
middle_2_17 - xr_2_17 + xl_3_14 >= 0
-1 middle_2_17 + xr_2_17 + xl_3_14 >= 0
-1 middle_2_17 - xr_2_17 - xl_3_14 >= -2
middle_2_17 + xl_3_17 - xr_3_24 >= 0
middle_2_17 - xl_3_17 + xr_3_24 >= 0
-1 middle_2_17 + xl_3_17 + xr_3_24 >= 0
-1 middle_2_17 - xl_3_17 - xr_3_24 >= -2
middle_2_18 + xr_2_18 - xl_3_15 >= 0
middle_2_18 - xr_2_18 + xl_3_15 >= 0
-1 middle_2_18 + xr_2_18 + xl_3_15 >= 0
-1 middle_2_18 - xr_2_18 - xl_3_15 >= -2
middle_2_18 + xl_3_18 - xr_3_25 >= 0
middle_2_18 - xl_3_18 + xr_3_25 >= 0
-1 middle_2_18 + xl_3_18 + xr_3_25 >= 0
-1 middle_2_18 - xl_3_18 - xr_3_25 >= -2
middle_2_19 + xr_2_19 - xl_3_16 >= 0
middle_2_19 - xr_2_19 + xl_3_16 >= 0
-1 middle_2_19 + xr_2_19 + xl_3_16 >= 0
-1 middle_2_19 - xr_2_19 - xl_3_16 >= -2
middle_2_19 + xl_3_19 - xr_3_26 >= 0
middle_2_19 - xl_3_19 + xr_3_26 >= 0
-1 middle_2_19 + xl_3_19 + xr_3_26 >= 0
-1 middle_2_19 - xl_3_19 - xr_3_26 >= -2
- pr_2_5_0 - pr_2_5_1 >= -1
- xl_2_22 + middle_2_23 + pr_2_5_0 >= 0
- xl_2_22 + xl_2_23 - pr_2_5_1 >= -1
- middle_2_23 + pr_2_5_0 + pr_2_5_1 >= 0
xl_2_22 - xl_2_23 - middle_2_20 + pr_2_5_0 >= -1
xl_2_23 - middle_2_20 - middle_2_23 - pr_2_5_1 >= -2
- xl_2_22 - xl_2_23 - middle_2_23 + pr_2_5_1 >= -2
- xl_2_21 + xl_2_22 + middle_2_23 + pr_2_5_1 >= 0
xl_2_22 + middle_2_20 - pr_2_5_0 + pr_2_5_1 >= 0
- xl_2_22 - xl_2_23 + middle_2_20 - middle_2_21 - middle_2_22 >= -3
- xl_2_20 - xl_2_21 + xl_2_22 + xl_2_23 - middle_2_23 >= -2
xl_2_20 + xl_2_21 + xl_2_22 + xl_2_23 - middle_2_23 >= 0
- xl_2_20 + xl_2_22 - xl_2_23 - middle_2_20 - middle_2_23 >= -3
xl_2_21 - xl_2_22 - middle_2_20 + middle_2_21 - middle_2_23 >= -2
- xl_2_22 + middle_2_20 + middle_2_21 - middle_2_22 - middle_2_23 >= -2
- xl_2_23 + middle_2_20 - middle_2_21 + middle_2_22 - middle_2_23 >= -2
- xl_2_20 + xl_2_21 + xl_2_22 + xl_2_23 + middle_2_23 >= 0
xl_2_20 + xl_2_22 + xl_2_23 - middle_2_20 + middle_2_23 >= 0
xl_2_23 + middle_2_20 - middle_2_21 + middle_2_22 + middle_2_23 >= 0
xl_2_20 + xl_2_23 + middle_2_22 + middle_2_23 - pr_2_5_0 >= 0
xl_2_23 + middle_2_20 - middle_2_21 - middle_2_22 + pr_2_5_0 >= -1
xl_2_21 + xl_2_22 - xl_2_23 + middle_2_23 + pr_2_5_0 >= 0
middle_2_20 + middle_2_21 - middle_2_22 + middle_2_23 + pr_2_5_0 >= 0
xl_2_20 + xl_2_22 - xl_2_23 - middle_2_23 - pr_2_5_1 >= -2
- xl_2_22 + middle_2_20 + middle_2_21 + middle_2_22 + pr_2_5_1 >= 0
xl_2_22 + middle_2_20 + middle_2_21 + middle_2_22 + pr_2_5_0 - pr_2_5_1 >= 0
- xl_2_20 + xl_2_23 - middle_2_20 - middle_2_22 + middle_2_23 + pr_2_5_1 >= -2
- xl_2_20 + xl_2_21 - xl_2_22 - xl_2_23 - middle_2_20 - middle_2_21 - middle_2_22 >= -5
- xl_2_20 - xl_2_21 - xl_2_22 - xl_2_23 - middle_2_20 + middle_2_21 - middle_2_22 >= -5
xl_2_20 + xl_2_21 - xl_2_22 - xl_2_23 - middle_2_20 - middle_2_21 + middle_2_22 >= -3
xl_2_20 - xl_2_21 - xl_2_22 - xl_2_23 - middle_2_20 + middle_2_21 + middle_2_22 >= -3
- xl_2_20 + xl_2_21 - xl_2_22 - xl_2_23 + middle_2_21 + middle_2_22 + pr_2_5_1 >= -2
xl_2_20 - xl_2_21 - xl_2_23 - middle_2_21 - middle_2_22 + middle_2_23 + pr_2_5_1 >= -3
- xl_2_21 - xl_2_22 - middle_2_20 - middle_2_21 - middle_2_23 >= -4
xl_2_20 + xl_2_21 - xl_2_22 - xl_2_23 - middle_2_20 + middle_2_21 - middle_2_22 >= -3
- xl_2_20 - xl_2_21 - xl_2_23 - middle_2_20 - middle_2_21 + middle_2_22 >= -4
middle_2_20 + xr_2_20 - xl_3_17 >= 0
middle_2_20 - xr_2_20 + xl_3_17 >= 0
-1 middle_2_20 + xr_2_20 + xl_3_17 >= 0
-1 middle_2_20 - xr_2_20 - xl_3_17 >= -2
middle_2_20 + xl_3_20 - xr_3_27 >= 0
middle_2_20 - xl_3_20 + xr_3_27 >= 0
-1 middle_2_20 + xl_3_20 + xr_3_27 >= 0
-1 middle_2_20 - xl_3_20 - xr_3_27 >= -2
middle_2_21 + xr_2_21 - xl_3_18 >= 0
middle_2_21 - xr_2_21 + xl_3_18 >= 0
-1 middle_2_21 + xr_2_21 + xl_3_18 >= 0
-1 middle_2_21 - xr_2_21 - xl_3_18 >= -2
middle_2_21 + xl_3_21 - xr_3_28 >= 0
middle_2_21 - xl_3_21 + xr_3_28 >= 0
-1 middle_2_21 + xl_3_21 + xr_3_28 >= 0
-1 middle_2_21 - xl_3_21 - xr_3_28 >= -2
middle_2_22 + xr_2_22 - xl_3_19 >= 0
middle_2_22 - xr_2_22 + xl_3_19 >= 0
-1 middle_2_22 + xr_2_22 + xl_3_19 >= 0
-1 middle_2_22 - xr_2_22 - xl_3_19 >= -2
middle_2_22 + xl_3_22 - xr_3_29 >= 0
middle_2_22 - xl_3_22 + xr_3_29 >= 0
-1 middle_2_22 + xl_3_22 + xr_3_29 >= 0
-1 middle_2_22 - xl_3_22 - xr_3_29 >= -2
middle_2_23 + xr_2_23 - xl_3_20 >= 0
middle_2_23 - xr_2_23 + xl_3_20 >= 0
-1 middle_2_23 + xr_2_23 + xl_3_20 >= 0
-1 middle_2_23 - xr_2_23 - xl_3_20 >= -2
middle_2_23 + xl_3_23 - xr_3_30 >= 0
middle_2_23 - xl_3_23 + xr_3_30 >= 0
-1 middle_2_23 + xl_3_23 + xr_3_30 >= 0
-1 middle_2_23 - xl_3_23 - xr_3_30 >= -2
- pr_2_6_0 - pr_2_6_1 >= -1
- xl_2_26 + middle_2_27 + pr_2_6_0 >= 0
- xl_2_26 + xl_2_27 - pr_2_6_1 >= -1
- middle_2_27 + pr_2_6_0 + pr_2_6_1 >= 0
xl_2_26 - xl_2_27 - middle_2_24 + pr_2_6_0 >= -1
xl_2_27 - middle_2_24 - middle_2_27 - pr_2_6_1 >= -2
- xl_2_26 - xl_2_27 - middle_2_27 + pr_2_6_1 >= -2
- xl_2_25 + xl_2_26 + middle_2_27 + pr_2_6_1 >= 0
xl_2_26 + middle_2_24 - pr_2_6_0 + pr_2_6_1 >= 0
- xl_2_26 - xl_2_27 + middle_2_24 - middle_2_25 - middle_2_26 >= -3
- xl_2_24 - xl_2_25 + xl_2_26 + xl_2_27 - middle_2_27 >= -2
xl_2_24 + xl_2_25 + xl_2_26 + xl_2_27 - middle_2_27 >= 0
- xl_2_24 + xl_2_26 - xl_2_27 - middle_2_24 - middle_2_27 >= -3
xl_2_25 - xl_2_26 - middle_2_24 + middle_2_25 - middle_2_27 >= -2
- xl_2_26 + middle_2_24 + middle_2_25 - middle_2_26 - middle_2_27 >= -2
- xl_2_27 + middle_2_24 - middle_2_25 + middle_2_26 - middle_2_27 >= -2
- xl_2_24 + xl_2_25 + xl_2_26 + xl_2_27 + middle_2_27 >= 0
xl_2_24 + xl_2_26 + xl_2_27 - middle_2_24 + middle_2_27 >= 0
xl_2_27 + middle_2_24 - middle_2_25 + middle_2_26 + middle_2_27 >= 0
xl_2_24 + xl_2_27 + middle_2_26 + middle_2_27 - pr_2_6_0 >= 0
xl_2_27 + middle_2_24 - middle_2_25 - middle_2_26 + pr_2_6_0 >= -1
xl_2_25 + xl_2_26 - xl_2_27 + middle_2_27 + pr_2_6_0 >= 0
middle_2_24 + middle_2_25 - middle_2_26 + middle_2_27 + pr_2_6_0 >= 0
xl_2_24 + xl_2_26 - xl_2_27 - middle_2_27 - pr_2_6_1 >= -2
- xl_2_26 + middle_2_24 + middle_2_25 + middle_2_26 + pr_2_6_1 >= 0
xl_2_26 + middle_2_24 + middle_2_25 + middle_2_26 + pr_2_6_0 - pr_2_6_1 >= 0
- xl_2_24 + xl_2_27 - middle_2_24 - middle_2_26 + middle_2_27 + pr_2_6_1 >= -2
- xl_2_24 + xl_2_25 - xl_2_26 - xl_2_27 - middle_2_24 - middle_2_25 - middle_2_26 >= -5
- xl_2_24 - xl_2_25 - xl_2_26 - xl_2_27 - middle_2_24 + middle_2_25 - middle_2_26 >= -5
xl_2_24 + xl_2_25 - xl_2_26 - xl_2_27 - middle_2_24 - middle_2_25 + middle_2_26 >= -3
xl_2_24 - xl_2_25 - xl_2_26 - xl_2_27 - middle_2_24 + middle_2_25 + middle_2_26 >= -3
- xl_2_24 + xl_2_25 - xl_2_26 - xl_2_27 + middle_2_25 + middle_2_26 + pr_2_6_1 >= -2
xl_2_24 - xl_2_25 - xl_2_27 - middle_2_25 - middle_2_26 + middle_2_27 + pr_2_6_1 >= -3
- xl_2_25 - xl_2_26 - middle_2_24 - middle_2_25 - middle_2_27 >= -4
xl_2_24 + xl_2_25 - xl_2_26 - xl_2_27 - middle_2_24 + middle_2_25 - middle_2_26 >= -3
- xl_2_24 - xl_2_25 - xl_2_27 - middle_2_24 - middle_2_25 + middle_2_26 >= -4
middle_2_24 + xr_2_24 - xl_3_21 >= 0
middle_2_24 - xr_2_24 + xl_3_21 >= 0
-1 middle_2_24 + xr_2_24 + xl_3_21 >= 0
-1 middle_2_24 - xr_2_24 - xl_3_21 >= -2
middle_2_24 + xl_3_24 - xr_3_31 >= 0
middle_2_24 - xl_3_24 + xr_3_31 >= 0
-1 middle_2_24 + xl_3_24 + xr_3_31 >= 0
-1 middle_2_24 - xl_3_24 - xr_3_31 >= -2
middle_2_25 + xr_2_25 - xl_3_22 >= 0
middle_2_25 - xr_2_25 + xl_3_22 >= 0
-1 middle_2_25 + xr_2_25 + xl_3_22 >= 0
-1 middle_2_25 - xr_2_25 - xl_3_22 >= -2
middle_2_25 + xl_3_25 - xr_3_0 >= 0
middle_2_25 - xl_3_25 + xr_3_0 >= 0
-1 middle_2_25 + xl_3_25 + xr_3_0 >= 0
-1 middle_2_25 - xl_3_25 - xr_3_0 >= -2
middle_2_26 + xr_2_26 - xl_3_23 >= 0
middle_2_26 - xr_2_26 + xl_3_23 >= 0
-1 middle_2_26 + xr_2_26 + xl_3_23 >= 0
-1 middle_2_26 - xr_2_26 - xl_3_23 >= -2
middle_2_26 + xl_3_26 - xr_3_1 >= 0
middle_2_26 - xl_3_26 + xr_3_1 >= 0
-1 middle_2_26 + xl_3_26 + xr_3_1 >= 0
-1 middle_2_26 - xl_3_26 - xr_3_1 >= -2
middle_2_27 + xr_2_27 - xl_3_24 >= 0
middle_2_27 - xr_2_27 + xl_3_24 >= 0
-1 middle_2_27 + xr_2_27 + xl_3_24 >= 0
-1 middle_2_27 - xr_2_27 - xl_3_24 >= -2
middle_2_27 + xl_3_27 - xr_3_2 >= 0
middle_2_27 - xl_3_27 + xr_3_2 >= 0
-1 middle_2_27 + xl_3_27 + xr_3_2 >= 0
-1 middle_2_27 - xl_3_27 - xr_3_2 >= -2
- pr_2_7_0 - pr_2_7_1 >= -1
- xl_2_30 + middle_2_31 + pr_2_7_0 >= 0
- xl_2_30 + xl_2_31 - pr_2_7_1 >= -1
- middle_2_31 + pr_2_7_0 + pr_2_7_1 >= 0
xl_2_30 - xl_2_31 - middle_2_28 + pr_2_7_0 >= -1
xl_2_31 - middle_2_28 - middle_2_31 - pr_2_7_1 >= -2
- xl_2_30 - xl_2_31 - middle_2_31 + pr_2_7_1 >= -2
- xl_2_29 + xl_2_30 + middle_2_31 + pr_2_7_1 >= 0
xl_2_30 + middle_2_28 - pr_2_7_0 + pr_2_7_1 >= 0
- xl_2_30 - xl_2_31 + middle_2_28 - middle_2_29 - middle_2_30 >= -3
- xl_2_28 - xl_2_29 + xl_2_30 + xl_2_31 - middle_2_31 >= -2
xl_2_28 + xl_2_29 + xl_2_30 + xl_2_31 - middle_2_31 >= 0
- xl_2_28 + xl_2_30 - xl_2_31 - middle_2_28 - middle_2_31 >= -3
xl_2_29 - xl_2_30 - middle_2_28 + middle_2_29 - middle_2_31 >= -2
- xl_2_30 + middle_2_28 + middle_2_29 - middle_2_30 - middle_2_31 >= -2
- xl_2_31 + middle_2_28 - middle_2_29 + middle_2_30 - middle_2_31 >= -2
- xl_2_28 + xl_2_29 + xl_2_30 + xl_2_31 + middle_2_31 >= 0
xl_2_28 + xl_2_30 + xl_2_31 - middle_2_28 + middle_2_31 >= 0
xl_2_31 + middle_2_28 - middle_2_29 + middle_2_30 + middle_2_31 >= 0
xl_2_28 + xl_2_31 + middle_2_30 + middle_2_31 - pr_2_7_0 >= 0
xl_2_31 + middle_2_28 - middle_2_29 - middle_2_30 + pr_2_7_0 >= -1
xl_2_29 + xl_2_30 - xl_2_31 + middle_2_31 + pr_2_7_0 >= 0
middle_2_28 + middle_2_29 - middle_2_30 + middle_2_31 + pr_2_7_0 >= 0
xl_2_28 + xl_2_30 - xl_2_31 - middle_2_31 - pr_2_7_1 >= -2
- xl_2_30 + middle_2_28 + middle_2_29 + middle_2_30 + pr_2_7_1 >= 0
xl_2_30 + middle_2_28 + middle_2_29 + middle_2_30 + pr_2_7_0 - pr_2_7_1 >= 0
- xl_2_28 + xl_2_31 - middle_2_28 - middle_2_30 + middle_2_31 + pr_2_7_1 >= -2
- xl_2_28 + xl_2_29 - xl_2_30 - xl_2_31 - middle_2_28 - middle_2_29 - middle_2_30 >= -5
- xl_2_28 - xl_2_29 - xl_2_30 - xl_2_31 - middle_2_28 + middle_2_29 - middle_2_30 >= -5
xl_2_28 + xl_2_29 - xl_2_30 - xl_2_31 - middle_2_28 - middle_2_29 + middle_2_30 >= -3
xl_2_28 - xl_2_29 - xl_2_30 - xl_2_31 - middle_2_28 + middle_2_29 + middle_2_30 >= -3
- xl_2_28 + xl_2_29 - xl_2_30 - xl_2_31 + middle_2_29 + middle_2_30 + pr_2_7_1 >= -2
xl_2_28 - xl_2_29 - xl_2_31 - middle_2_29 - middle_2_30 + middle_2_31 + pr_2_7_1 >= -3
- xl_2_29 - xl_2_30 - middle_2_28 - middle_2_29 - middle_2_31 >= -4
xl_2_28 + xl_2_29 - xl_2_30 - xl_2_31 - middle_2_28 + middle_2_29 - middle_2_30 >= -3
- xl_2_28 - xl_2_29 - xl_2_31 - middle_2_28 - middle_2_29 + middle_2_30 >= -4
middle_2_28 + xr_2_28 - xl_3_25 >= 0
middle_2_28 - xr_2_28 + xl_3_25 >= 0
-1 middle_2_28 + xr_2_28 + xl_3_25 >= 0
-1 middle_2_28 - xr_2_28 - xl_3_25 >= -2
middle_2_28 + xl_3_28 - xr_3_3 >= 0
middle_2_28 - xl_3_28 + xr_3_3 >= 0
-1 middle_2_28 + xl_3_28 + xr_3_3 >= 0
-1 middle_2_28 - xl_3_28 - xr_3_3 >= -2
middle_2_29 + xr_2_29 - xl_3_26 >= 0
middle_2_29 - xr_2_29 + xl_3_26 >= 0
-1 middle_2_29 + xr_2_29 + xl_3_26 >= 0
-1 middle_2_29 - xr_2_29 - xl_3_26 >= -2
middle_2_29 + xl_3_29 - xr_3_4 >= 0
middle_2_29 - xl_3_29 + xr_3_4 >= 0
-1 middle_2_29 + xl_3_29 + xr_3_4 >= 0
-1 middle_2_29 - xl_3_29 - xr_3_4 >= -2
middle_2_30 + xr_2_30 - xl_3_27 >= 0
middle_2_30 - xr_2_30 + xl_3_27 >= 0
-1 middle_2_30 + xr_2_30 + xl_3_27 >= 0
-1 middle_2_30 - xr_2_30 - xl_3_27 >= -2
middle_2_30 + xl_3_30 - xr_3_5 >= 0
middle_2_30 - xl_3_30 + xr_3_5 >= 0
-1 middle_2_30 + xl_3_30 + xr_3_5 >= 0
-1 middle_2_30 - xl_3_30 - xr_3_5 >= -2
middle_2_31 + xr_2_31 - xl_3_28 >= 0
middle_2_31 - xr_2_31 + xl_3_28 >= 0
-1 middle_2_31 + xr_2_31 + xl_3_28 >= 0
-1 middle_2_31 - xr_2_31 - xl_3_28 >= -2
middle_2_31 + xl_3_31 - xr_3_6 >= 0
middle_2_31 - xl_3_31 + xr_3_6 >= 0
-1 middle_2_31 + xl_3_31 + xr_3_6 >= 0
-1 middle_2_31 - xl_3_31 - xr_3_6 >= -2
- pr_3_0_0 - pr_3_0_1 >= -1
- xl_3_2 + middle_3_3 + pr_3_0_0 >= 0
- xl_3_2 + xl_3_3 - pr_3_0_1 >= -1
- middle_3_3 + pr_3_0_0 + pr_3_0_1 >= 0
xl_3_2 - xl_3_3 - middle_3_0 + pr_3_0_0 >= -1
xl_3_3 - middle_3_0 - middle_3_3 - pr_3_0_1 >= -2
- xl_3_2 - xl_3_3 - middle_3_3 + pr_3_0_1 >= -2
- xl_3_1 + xl_3_2 + middle_3_3 + pr_3_0_1 >= 0
xl_3_2 + middle_3_0 - pr_3_0_0 + pr_3_0_1 >= 0
- xl_3_2 - xl_3_3 + middle_3_0 - middle_3_1 - middle_3_2 >= -3
- xl_3_0 - xl_3_1 + xl_3_2 + xl_3_3 - middle_3_3 >= -2
xl_3_0 + xl_3_1 + xl_3_2 + xl_3_3 - middle_3_3 >= 0
- xl_3_0 + xl_3_2 - xl_3_3 - middle_3_0 - middle_3_3 >= -3
xl_3_1 - xl_3_2 - middle_3_0 + middle_3_1 - middle_3_3 >= -2
- xl_3_2 + middle_3_0 + middle_3_1 - middle_3_2 - middle_3_3 >= -2
- xl_3_3 + middle_3_0 - middle_3_1 + middle_3_2 - middle_3_3 >= -2
- xl_3_0 + xl_3_1 + xl_3_2 + xl_3_3 + middle_3_3 >= 0
xl_3_0 + xl_3_2 + xl_3_3 - middle_3_0 + middle_3_3 >= 0
xl_3_3 + middle_3_0 - middle_3_1 + middle_3_2 + middle_3_3 >= 0
xl_3_0 + xl_3_3 + middle_3_2 + middle_3_3 - pr_3_0_0 >= 0
xl_3_3 + middle_3_0 - middle_3_1 - middle_3_2 + pr_3_0_0 >= -1
xl_3_1 + xl_3_2 - xl_3_3 + middle_3_3 + pr_3_0_0 >= 0
middle_3_0 + middle_3_1 - middle_3_2 + middle_3_3 + pr_3_0_0 >= 0
xl_3_0 + xl_3_2 - xl_3_3 - middle_3_3 - pr_3_0_1 >= -2
- xl_3_2 + middle_3_0 + middle_3_1 + middle_3_2 + pr_3_0_1 >= 0
xl_3_2 + middle_3_0 + middle_3_1 + middle_3_2 + pr_3_0_0 - pr_3_0_1 >= 0
- xl_3_0 + xl_3_3 - middle_3_0 - middle_3_2 + middle_3_3 + pr_3_0_1 >= -2
- xl_3_0 + xl_3_1 - xl_3_2 - xl_3_3 - middle_3_0 - middle_3_1 - middle_3_2 >= -5
- xl_3_0 - xl_3_1 - xl_3_2 - xl_3_3 - middle_3_0 + middle_3_1 - middle_3_2 >= -5
xl_3_0 + xl_3_1 - xl_3_2 - xl_3_3 - middle_3_0 - middle_3_1 + middle_3_2 >= -3
xl_3_0 - xl_3_1 - xl_3_2 - xl_3_3 - middle_3_0 + middle_3_1 + middle_3_2 >= -3
- xl_3_0 + xl_3_1 - xl_3_2 - xl_3_3 + middle_3_1 + middle_3_2 + pr_3_0_1 >= -2
xl_3_0 - xl_3_1 - xl_3_3 - middle_3_1 - middle_3_2 + middle_3_3 + pr_3_0_1 >= -3
- xl_3_1 - xl_3_2 - middle_3_0 - middle_3_1 - middle_3_3 >= -4
xl_3_0 + xl_3_1 - xl_3_2 - xl_3_3 - middle_3_0 + middle_3_1 - middle_3_2 >= -3
- xl_3_0 - xl_3_1 - xl_3_3 - middle_3_0 - middle_3_1 + middle_3_2 >= -4
middle_3_0 + xr_3_0 - xl_4_29 >= 0
middle_3_0 - xr_3_0 + xl_4_29 >= 0
-1 middle_3_0 + xr_3_0 + xl_4_29 >= 0
-1 middle_3_0 - xr_3_0 - xl_4_29 >= -2
middle_3_0 + xl_4_0 - xr_4_7 >= 0
middle_3_0 - xl_4_0 + xr_4_7 >= 0
-1 middle_3_0 + xl_4_0 + xr_4_7 >= 0
-1 middle_3_0 - xl_4_0 - xr_4_7 >= -2
middle_3_1 + xr_3_1 - xl_4_30 >= 0
middle_3_1 - xr_3_1 + xl_4_30 >= 0
-1 middle_3_1 + xr_3_1 + xl_4_30 >= 0
-1 middle_3_1 - xr_3_1 - xl_4_30 >= -2
middle_3_1 + xl_4_1 - xr_4_8 >= 0
middle_3_1 - xl_4_1 + xr_4_8 >= 0
-1 middle_3_1 + xl_4_1 + xr_4_8 >= 0
-1 middle_3_1 - xl_4_1 - xr_4_8 >= -2
middle_3_2 + xr_3_2 - xl_4_31 >= 0
middle_3_2 - xr_3_2 + xl_4_31 >= 0
-1 middle_3_2 + xr_3_2 + xl_4_31 >= 0
-1 middle_3_2 - xr_3_2 - xl_4_31 >= -2
middle_3_2 + xl_4_2 - xr_4_9 >= 0
middle_3_2 - xl_4_2 + xr_4_9 >= 0
-1 middle_3_2 + xl_4_2 + xr_4_9 >= 0
-1 middle_3_2 - xl_4_2 - xr_4_9 >= -2
middle_3_3 + xr_3_3 - xl_4_0 >= 0
middle_3_3 - xr_3_3 + xl_4_0 >= 0
-1 middle_3_3 + xr_3_3 + xl_4_0 >= 0
-1 middle_3_3 - xr_3_3 - xl_4_0 >= -2
middle_3_3 + xl_4_3 - xr_4_10 >= 0
middle_3_3 - xl_4_3 + xr_4_10 >= 0
-1 middle_3_3 + xl_4_3 + xr_4_10 >= 0
-1 middle_3_3 - xl_4_3 - xr_4_10 >= -2
- pr_3_1_0 - pr_3_1_1 >= -1
- xl_3_6 + middle_3_7 + pr_3_1_0 >= 0
- xl_3_6 + xl_3_7 - pr_3_1_1 >= -1
- middle_3_7 + pr_3_1_0 + pr_3_1_1 >= 0
xl_3_6 - xl_3_7 - middle_3_4 + pr_3_1_0 >= -1
xl_3_7 - middle_3_4 - middle_3_7 - pr_3_1_1 >= -2
- xl_3_6 - xl_3_7 - middle_3_7 + pr_3_1_1 >= -2
- xl_3_5 + xl_3_6 + middle_3_7 + pr_3_1_1 >= 0
xl_3_6 + middle_3_4 - pr_3_1_0 + pr_3_1_1 >= 0
- xl_3_6 - xl_3_7 + middle_3_4 - middle_3_5 - middle_3_6 >= -3
- xl_3_4 - xl_3_5 + xl_3_6 + xl_3_7 - middle_3_7 >= -2
xl_3_4 + xl_3_5 + xl_3_6 + xl_3_7 - middle_3_7 >= 0
- xl_3_4 + xl_3_6 - xl_3_7 - middle_3_4 - middle_3_7 >= -3
xl_3_5 - xl_3_6 - middle_3_4 + middle_3_5 - middle_3_7 >= -2
- xl_3_6 + middle_3_4 + middle_3_5 - middle_3_6 - middle_3_7 >= -2
- xl_3_7 + middle_3_4 - middle_3_5 + middle_3_6 - middle_3_7 >= -2
- xl_3_4 + xl_3_5 + xl_3_6 + xl_3_7 + middle_3_7 >= 0
xl_3_4 + xl_3_6 + xl_3_7 - middle_3_4 + middle_3_7 >= 0
xl_3_7 + middle_3_4 - middle_3_5 + middle_3_6 + middle_3_7 >= 0
xl_3_4 + xl_3_7 + middle_3_6 + middle_3_7 - pr_3_1_0 >= 0
xl_3_7 + middle_3_4 - middle_3_5 - middle_3_6 + pr_3_1_0 >= -1
xl_3_5 + xl_3_6 - xl_3_7 + middle_3_7 + pr_3_1_0 >= 0
middle_3_4 + middle_3_5 - middle_3_6 + middle_3_7 + pr_3_1_0 >= 0
xl_3_4 + xl_3_6 - xl_3_7 - middle_3_7 - pr_3_1_1 >= -2
- xl_3_6 + middle_3_4 + middle_3_5 + middle_3_6 + pr_3_1_1 >= 0
xl_3_6 + middle_3_4 + middle_3_5 + middle_3_6 + pr_3_1_0 - pr_3_1_1 >= 0
- xl_3_4 + xl_3_7 - middle_3_4 - middle_3_6 + middle_3_7 + pr_3_1_1 >= -2
- xl_3_4 + xl_3_5 - xl_3_6 - xl_3_7 - middle_3_4 - middle_3_5 - middle_3_6 >= -5
- xl_3_4 - xl_3_5 - xl_3_6 - xl_3_7 - middle_3_4 + middle_3_5 - middle_3_6 >= -5
xl_3_4 + xl_3_5 - xl_3_6 - xl_3_7 - middle_3_4 - middle_3_5 + middle_3_6 >= -3
xl_3_4 - xl_3_5 - xl_3_6 - xl_3_7 - middle_3_4 + middle_3_5 + middle_3_6 >= -3
- xl_3_4 + xl_3_5 - xl_3_6 - xl_3_7 + middle_3_5 + middle_3_6 + pr_3_1_1 >= -2
xl_3_4 - xl_3_5 - xl_3_7 - middle_3_5 - middle_3_6 + middle_3_7 + pr_3_1_1 >= -3
- xl_3_5 - xl_3_6 - middle_3_4 - middle_3_5 - middle_3_7 >= -4
xl_3_4 + xl_3_5 - xl_3_6 - xl_3_7 - middle_3_4 + middle_3_5 - middle_3_6 >= -3
- xl_3_4 - xl_3_5 - xl_3_7 - middle_3_4 - middle_3_5 + middle_3_6 >= -4
middle_3_4 + xr_3_4 - xl_4_1 >= 0
middle_3_4 - xr_3_4 + xl_4_1 >= 0
-1 middle_3_4 + xr_3_4 + xl_4_1 >= 0
-1 middle_3_4 - xr_3_4 - xl_4_1 >= -2
middle_3_4 + xl_4_4 - xr_4_11 >= 0
middle_3_4 - xl_4_4 + xr_4_11 >= 0
-1 middle_3_4 + xl_4_4 + xr_4_11 >= 0
-1 middle_3_4 - xl_4_4 - xr_4_11 >= -2
middle_3_5 + xr_3_5 - xl_4_2 >= 0
middle_3_5 - xr_3_5 + xl_4_2 >= 0
-1 middle_3_5 + xr_3_5 + xl_4_2 >= 0
-1 middle_3_5 - xr_3_5 - xl_4_2 >= -2
middle_3_5 + xl_4_5 - xr_4_12 >= 0
middle_3_5 - xl_4_5 + xr_4_12 >= 0
-1 middle_3_5 + xl_4_5 + xr_4_12 >= 0
-1 middle_3_5 - xl_4_5 - xr_4_12 >= -2
middle_3_6 + xr_3_6 - xl_4_3 >= 0
middle_3_6 - xr_3_6 + xl_4_3 >= 0
-1 middle_3_6 + xr_3_6 + xl_4_3 >= 0
-1 middle_3_6 - xr_3_6 - xl_4_3 >= -2
middle_3_6 + xl_4_6 - xr_4_13 >= 0
middle_3_6 - xl_4_6 + xr_4_13 >= 0
-1 middle_3_6 + xl_4_6 + xr_4_13 >= 0
-1 middle_3_6 - xl_4_6 - xr_4_13 >= -2
middle_3_7 + xr_3_7 - xl_4_4 >= 0
middle_3_7 - xr_3_7 + xl_4_4 >= 0
-1 middle_3_7 + xr_3_7 + xl_4_4 >= 0
-1 middle_3_7 - xr_3_7 - xl_4_4 >= -2
middle_3_7 + xl_4_7 - xr_4_14 >= 0
middle_3_7 - xl_4_7 + xr_4_14 >= 0
-1 middle_3_7 + xl_4_7 + xr_4_14 >= 0
-1 middle_3_7 - xl_4_7 - xr_4_14 >= -2
- pr_3_2_0 - pr_3_2_1 >= -1
- xl_3_10 + middle_3_11 + pr_3_2_0 >= 0
- xl_3_10 + xl_3_11 - pr_3_2_1 >= -1
- middle_3_11 + pr_3_2_0 + pr_3_2_1 >= 0
xl_3_10 - xl_3_11 - middle_3_8 + pr_3_2_0 >= -1
xl_3_11 - middle_3_8 - middle_3_11 - pr_3_2_1 >= -2
- xl_3_10 - xl_3_11 - middle_3_11 + pr_3_2_1 >= -2
- xl_3_9 + xl_3_10 + middle_3_11 + pr_3_2_1 >= 0
xl_3_10 + middle_3_8 - pr_3_2_0 + pr_3_2_1 >= 0
- xl_3_10 - xl_3_11 + middle_3_8 - middle_3_9 - middle_3_10 >= -3
- xl_3_8 - xl_3_9 + xl_3_10 + xl_3_11 - middle_3_11 >= -2
xl_3_8 + xl_3_9 + xl_3_10 + xl_3_11 - middle_3_11 >= 0
- xl_3_8 + xl_3_10 - xl_3_11 - middle_3_8 - middle_3_11 >= -3
xl_3_9 - xl_3_10 - middle_3_8 + middle_3_9 - middle_3_11 >= -2
- xl_3_10 + middle_3_8 + middle_3_9 - middle_3_10 - middle_3_11 >= -2
- xl_3_11 + middle_3_8 - middle_3_9 + middle_3_10 - middle_3_11 >= -2
- xl_3_8 + xl_3_9 + xl_3_10 + xl_3_11 + middle_3_11 >= 0
xl_3_8 + xl_3_10 + xl_3_11 - middle_3_8 + middle_3_11 >= 0
xl_3_11 + middle_3_8 - middle_3_9 + middle_3_10 + middle_3_11 >= 0
xl_3_8 + xl_3_11 + middle_3_10 + middle_3_11 - pr_3_2_0 >= 0
xl_3_11 + middle_3_8 - middle_3_9 - middle_3_10 + pr_3_2_0 >= -1
xl_3_9 + xl_3_10 - xl_3_11 + middle_3_11 + pr_3_2_0 >= 0
middle_3_8 + middle_3_9 - middle_3_10 + middle_3_11 + pr_3_2_0 >= 0
xl_3_8 + xl_3_10 - xl_3_11 - middle_3_11 - pr_3_2_1 >= -2
- xl_3_10 + middle_3_8 + middle_3_9 + middle_3_10 + pr_3_2_1 >= 0
xl_3_10 + middle_3_8 + middle_3_9 + middle_3_10 + pr_3_2_0 - pr_3_2_1 >= 0
- xl_3_8 + xl_3_11 - middle_3_8 - middle_3_10 + middle_3_11 + pr_3_2_1 >= -2
- xl_3_8 + xl_3_9 - xl_3_10 - xl_3_11 - middle_3_8 - middle_3_9 - middle_3_10 >= -5
- xl_3_8 - xl_3_9 - xl_3_10 - xl_3_11 - middle_3_8 + middle_3_9 - middle_3_10 >= -5
xl_3_8 + xl_3_9 - xl_3_10 - xl_3_11 - middle_3_8 - middle_3_9 + middle_3_10 >= -3
xl_3_8 - xl_3_9 - xl_3_10 - xl_3_11 - middle_3_8 + middle_3_9 + middle_3_10 >= -3
- xl_3_8 + xl_3_9 - xl_3_10 - xl_3_11 + middle_3_9 + middle_3_10 + pr_3_2_1 >= -2
xl_3_8 - xl_3_9 - xl_3_11 - middle_3_9 - middle_3_10 + middle_3_11 + pr_3_2_1 >= -3
- xl_3_9 - xl_3_10 - middle_3_8 - middle_3_9 - middle_3_11 >= -4
xl_3_8 + xl_3_9 - xl_3_10 - xl_3_11 - middle_3_8 + middle_3_9 - middle_3_10 >= -3
- xl_3_8 - xl_3_9 - xl_3_11 - middle_3_8 - middle_3_9 + middle_3_10 >= -4
middle_3_8 + xr_3_8 - xl_4_5 >= 0
middle_3_8 - xr_3_8 + xl_4_5 >= 0
-1 middle_3_8 + xr_3_8 + xl_4_5 >= 0
-1 middle_3_8 - xr_3_8 - xl_4_5 >= -2
middle_3_8 + xl_4_8 - xr_4_15 >= 0
middle_3_8 - xl_4_8 + xr_4_15 >= 0
-1 middle_3_8 + xl_4_8 + xr_4_15 >= 0
-1 middle_3_8 - xl_4_8 - xr_4_15 >= -2
middle_3_9 + xr_3_9 - xl_4_6 >= 0
middle_3_9 - xr_3_9 + xl_4_6 >= 0
-1 middle_3_9 + xr_3_9 + xl_4_6 >= 0
-1 middle_3_9 - xr_3_9 - xl_4_6 >= -2
middle_3_9 + xl_4_9 - xr_4_16 >= 0
middle_3_9 - xl_4_9 + xr_4_16 >= 0
-1 middle_3_9 + xl_4_9 + xr_4_16 >= 0
-1 middle_3_9 - xl_4_9 - xr_4_16 >= -2
middle_3_10 + xr_3_10 - xl_4_7 >= 0
middle_3_10 - xr_3_10 + xl_4_7 >= 0
-1 middle_3_10 + xr_3_10 + xl_4_7 >= 0
-1 middle_3_10 - xr_3_10 - xl_4_7 >= -2
middle_3_10 + xl_4_10 - xr_4_17 >= 0
middle_3_10 - xl_4_10 + xr_4_17 >= 0
-1 middle_3_10 + xl_4_10 + xr_4_17 >= 0
-1 middle_3_10 - xl_4_10 - xr_4_17 >= -2
middle_3_11 + xr_3_11 - xl_4_8 >= 0
middle_3_11 - xr_3_11 + xl_4_8 >= 0
-1 middle_3_11 + xr_3_11 + xl_4_8 >= 0
-1 middle_3_11 - xr_3_11 - xl_4_8 >= -2
middle_3_11 + xl_4_11 - xr_4_18 >= 0
middle_3_11 - xl_4_11 + xr_4_18 >= 0
-1 middle_3_11 + xl_4_11 + xr_4_18 >= 0
-1 middle_3_11 - xl_4_11 - xr_4_18 >= -2
- pr_3_3_0 - pr_3_3_1 >= -1
- xl_3_14 + middle_3_15 + pr_3_3_0 >= 0
- xl_3_14 + xl_3_15 - pr_3_3_1 >= -1
- middle_3_15 + pr_3_3_0 + pr_3_3_1 >= 0
xl_3_14 - xl_3_15 - middle_3_12 + pr_3_3_0 >= -1
xl_3_15 - middle_3_12 - middle_3_15 - pr_3_3_1 >= -2
- xl_3_14 - xl_3_15 - middle_3_15 + pr_3_3_1 >= -2
- xl_3_13 + xl_3_14 + middle_3_15 + pr_3_3_1 >= 0
xl_3_14 + middle_3_12 - pr_3_3_0 + pr_3_3_1 >= 0
- xl_3_14 - xl_3_15 + middle_3_12 - middle_3_13 - middle_3_14 >= -3
- xl_3_12 - xl_3_13 + xl_3_14 + xl_3_15 - middle_3_15 >= -2
xl_3_12 + xl_3_13 + xl_3_14 + xl_3_15 - middle_3_15 >= 0
- xl_3_12 + xl_3_14 - xl_3_15 - middle_3_12 - middle_3_15 >= -3
xl_3_13 - xl_3_14 - middle_3_12 + middle_3_13 - middle_3_15 >= -2
- xl_3_14 + middle_3_12 + middle_3_13 - middle_3_14 - middle_3_15 >= -2
- xl_3_15 + middle_3_12 - middle_3_13 + middle_3_14 - middle_3_15 >= -2
- xl_3_12 + xl_3_13 + xl_3_14 + xl_3_15 + middle_3_15 >= 0
xl_3_12 + xl_3_14 + xl_3_15 - middle_3_12 + middle_3_15 >= 0
xl_3_15 + middle_3_12 - middle_3_13 + middle_3_14 + middle_3_15 >= 0
xl_3_12 + xl_3_15 + middle_3_14 + middle_3_15 - pr_3_3_0 >= 0
xl_3_15 + middle_3_12 - middle_3_13 - middle_3_14 + pr_3_3_0 >= -1
xl_3_13 + xl_3_14 - xl_3_15 + middle_3_15 + pr_3_3_0 >= 0
middle_3_12 + middle_3_13 - middle_3_14 + middle_3_15 + pr_3_3_0 >= 0
xl_3_12 + xl_3_14 - xl_3_15 - middle_3_15 - pr_3_3_1 >= -2
- xl_3_14 + middle_3_12 + middle_3_13 + middle_3_14 + pr_3_3_1 >= 0
xl_3_14 + middle_3_12 + middle_3_13 + middle_3_14 + pr_3_3_0 - pr_3_3_1 >= 0
- xl_3_12 + xl_3_15 - middle_3_12 - middle_3_14 + middle_3_15 + pr_3_3_1 >= -2
- xl_3_12 + xl_3_13 - xl_3_14 - xl_3_15 - middle_3_12 - middle_3_13 - middle_3_14 >= -5
- xl_3_12 - xl_3_13 - xl_3_14 - xl_3_15 - middle_3_12 + middle_3_13 - middle_3_14 >= -5
xl_3_12 + xl_3_13 - xl_3_14 - xl_3_15 - middle_3_12 - middle_3_13 + middle_3_14 >= -3
xl_3_12 - xl_3_13 - xl_3_14 - xl_3_15 - middle_3_12 + middle_3_13 + middle_3_14 >= -3
- xl_3_12 + xl_3_13 - xl_3_14 - xl_3_15 + middle_3_13 + middle_3_14 + pr_3_3_1 >= -2
xl_3_12 - xl_3_13 - xl_3_15 - middle_3_13 - middle_3_14 + middle_3_15 + pr_3_3_1 >= -3
- xl_3_13 - xl_3_14 - middle_3_12 - middle_3_13 - middle_3_15 >= -4
xl_3_12 + xl_3_13 - xl_3_14 - xl_3_15 - middle_3_12 + middle_3_13 - middle_3_14 >= -3
- xl_3_12 - xl_3_13 - xl_3_15 - middle_3_12 - middle_3_13 + middle_3_14 >= -4
middle_3_12 + xr_3_12 - xl_4_9 >= 0
middle_3_12 - xr_3_12 + xl_4_9 >= 0
-1 middle_3_12 + xr_3_12 + xl_4_9 >= 0
-1 middle_3_12 - xr_3_12 - xl_4_9 >= -2
middle_3_12 + xl_4_12 - xr_4_19 >= 0
middle_3_12 - xl_4_12 + xr_4_19 >= 0
-1 middle_3_12 + xl_4_12 + xr_4_19 >= 0
-1 middle_3_12 - xl_4_12 - xr_4_19 >= -2
middle_3_13 + xr_3_13 - xl_4_10 >= 0
middle_3_13 - xr_3_13 + xl_4_10 >= 0
-1 middle_3_13 + xr_3_13 + xl_4_10 >= 0
-1 middle_3_13 - xr_3_13 - xl_4_10 >= -2
middle_3_13 + xl_4_13 - xr_4_20 >= 0
middle_3_13 - xl_4_13 + xr_4_20 >= 0
-1 middle_3_13 + xl_4_13 + xr_4_20 >= 0
-1 middle_3_13 - xl_4_13 - xr_4_20 >= -2
middle_3_14 + xr_3_14 - xl_4_11 >= 0
middle_3_14 - xr_3_14 + xl_4_11 >= 0
-1 middle_3_14 + xr_3_14 + xl_4_11 >= 0
-1 middle_3_14 - xr_3_14 - xl_4_11 >= -2
middle_3_14 + xl_4_14 - xr_4_21 >= 0
middle_3_14 - xl_4_14 + xr_4_21 >= 0
-1 middle_3_14 + xl_4_14 + xr_4_21 >= 0
-1 middle_3_14 - xl_4_14 - xr_4_21 >= -2
middle_3_15 + xr_3_15 - xl_4_12 >= 0
middle_3_15 - xr_3_15 + xl_4_12 >= 0
-1 middle_3_15 + xr_3_15 + xl_4_12 >= 0
-1 middle_3_15 - xr_3_15 - xl_4_12 >= -2
middle_3_15 + xl_4_15 - xr_4_22 >= 0
middle_3_15 - xl_4_15 + xr_4_22 >= 0
-1 middle_3_15 + xl_4_15 + xr_4_22 >= 0
-1 middle_3_15 - xl_4_15 - xr_4_22 >= -2
- pr_3_4_0 - pr_3_4_1 >= -1
- xl_3_18 + middle_3_19 + pr_3_4_0 >= 0
- xl_3_18 + xl_3_19 - pr_3_4_1 >= -1
- middle_3_19 + pr_3_4_0 + pr_3_4_1 >= 0
xl_3_18 - xl_3_19 - middle_3_16 + pr_3_4_0 >= -1
xl_3_19 - middle_3_16 - middle_3_19 - pr_3_4_1 >= -2
- xl_3_18 - xl_3_19 - middle_3_19 + pr_3_4_1 >= -2
- xl_3_17 + xl_3_18 + middle_3_19 + pr_3_4_1 >= 0
xl_3_18 + middle_3_16 - pr_3_4_0 + pr_3_4_1 >= 0
- xl_3_18 - xl_3_19 + middle_3_16 - middle_3_17 - middle_3_18 >= -3
- xl_3_16 - xl_3_17 + xl_3_18 + xl_3_19 - middle_3_19 >= -2
xl_3_16 + xl_3_17 + xl_3_18 + xl_3_19 - middle_3_19 >= 0
- xl_3_16 + xl_3_18 - xl_3_19 - middle_3_16 - middle_3_19 >= -3
xl_3_17 - xl_3_18 - middle_3_16 + middle_3_17 - middle_3_19 >= -2
- xl_3_18 + middle_3_16 + middle_3_17 - middle_3_18 - middle_3_19 >= -2
- xl_3_19 + middle_3_16 - middle_3_17 + middle_3_18 - middle_3_19 >= -2
- xl_3_16 + xl_3_17 + xl_3_18 + xl_3_19 + middle_3_19 >= 0
xl_3_16 + xl_3_18 + xl_3_19 - middle_3_16 + middle_3_19 >= 0
xl_3_19 + middle_3_16 - middle_3_17 + middle_3_18 + middle_3_19 >= 0
xl_3_16 + xl_3_19 + middle_3_18 + middle_3_19 - pr_3_4_0 >= 0
xl_3_19 + middle_3_16 - middle_3_17 - middle_3_18 + pr_3_4_0 >= -1
xl_3_17 + xl_3_18 - xl_3_19 + middle_3_19 + pr_3_4_0 >= 0
middle_3_16 + middle_3_17 - middle_3_18 + middle_3_19 + pr_3_4_0 >= 0
xl_3_16 + xl_3_18 - xl_3_19 - middle_3_19 - pr_3_4_1 >= -2
- xl_3_18 + middle_3_16 + middle_3_17 + middle_3_18 + pr_3_4_1 >= 0
xl_3_18 + middle_3_16 + middle_3_17 + middle_3_18 + pr_3_4_0 - pr_3_4_1 >= 0
- xl_3_16 + xl_3_19 - middle_3_16 - middle_3_18 + middle_3_19 + pr_3_4_1 >= -2
- xl_3_16 + xl_3_17 - xl_3_18 - xl_3_19 - middle_3_16 - middle_3_17 - middle_3_18 >= -5
- xl_3_16 - xl_3_17 - xl_3_18 - xl_3_19 - middle_3_16 + middle_3_17 - middle_3_18 >= -5
xl_3_16 + xl_3_17 - xl_3_18 - xl_3_19 - middle_3_16 - middle_3_17 + middle_3_18 >= -3
xl_3_16 - xl_3_17 - xl_3_18 - xl_3_19 - middle_3_16 + middle_3_17 + middle_3_18 >= -3
- xl_3_16 + xl_3_17 - xl_3_18 - xl_3_19 + middle_3_17 + middle_3_18 + pr_3_4_1 >= -2
xl_3_16 - xl_3_17 - xl_3_19 - middle_3_17 - middle_3_18 + middle_3_19 + pr_3_4_1 >= -3
- xl_3_17 - xl_3_18 - middle_3_16 - middle_3_17 - middle_3_19 >= -4
xl_3_16 + xl_3_17 - xl_3_18 - xl_3_19 - middle_3_16 + middle_3_17 - middle_3_18 >= -3
- xl_3_16 - xl_3_17 - xl_3_19 - middle_3_16 - middle_3_17 + middle_3_18 >= -4
middle_3_16 + xr_3_16 - xl_4_13 >= 0
middle_3_16 - xr_3_16 + xl_4_13 >= 0
-1 middle_3_16 + xr_3_16 + xl_4_13 >= 0
-1 middle_3_16 - xr_3_16 - xl_4_13 >= -2
middle_3_16 + xl_4_16 - xr_4_23 >= 0
middle_3_16 - xl_4_16 + xr_4_23 >= 0
-1 middle_3_16 + xl_4_16 + xr_4_23 >= 0
-1 middle_3_16 - xl_4_16 - xr_4_23 >= -2
middle_3_17 + xr_3_17 - xl_4_14 >= 0
middle_3_17 - xr_3_17 + xl_4_14 >= 0
-1 middle_3_17 + xr_3_17 + xl_4_14 >= 0
-1 middle_3_17 - xr_3_17 - xl_4_14 >= -2
middle_3_17 + xl_4_17 - xr_4_24 >= 0
middle_3_17 - xl_4_17 + xr_4_24 >= 0
-1 middle_3_17 + xl_4_17 + xr_4_24 >= 0
-1 middle_3_17 - xl_4_17 - xr_4_24 >= -2
middle_3_18 + xr_3_18 - xl_4_15 >= 0
middle_3_18 - xr_3_18 + xl_4_15 >= 0
-1 middle_3_18 + xr_3_18 + xl_4_15 >= 0
-1 middle_3_18 - xr_3_18 - xl_4_15 >= -2
middle_3_18 + xl_4_18 - xr_4_25 >= 0
middle_3_18 - xl_4_18 + xr_4_25 >= 0
-1 middle_3_18 + xl_4_18 + xr_4_25 >= 0
-1 middle_3_18 - xl_4_18 - xr_4_25 >= -2
middle_3_19 + xr_3_19 - xl_4_16 >= 0
middle_3_19 - xr_3_19 + xl_4_16 >= 0
-1 middle_3_19 + xr_3_19 + xl_4_16 >= 0
-1 middle_3_19 - xr_3_19 - xl_4_16 >= -2
middle_3_19 + xl_4_19 - xr_4_26 >= 0
middle_3_19 - xl_4_19 + xr_4_26 >= 0
-1 middle_3_19 + xl_4_19 + xr_4_26 >= 0
-1 middle_3_19 - xl_4_19 - xr_4_26 >= -2
- pr_3_5_0 - pr_3_5_1 >= -1
- xl_3_22 + middle_3_23 + pr_3_5_0 >= 0
- xl_3_22 + xl_3_23 - pr_3_5_1 >= -1
- middle_3_23 + pr_3_5_0 + pr_3_5_1 >= 0
xl_3_22 - xl_3_23 - middle_3_20 + pr_3_5_0 >= -1
xl_3_23 - middle_3_20 - middle_3_23 - pr_3_5_1 >= -2
- xl_3_22 - xl_3_23 - middle_3_23 + pr_3_5_1 >= -2
- xl_3_21 + xl_3_22 + middle_3_23 + pr_3_5_1 >= 0
xl_3_22 + middle_3_20 - pr_3_5_0 + pr_3_5_1 >= 0
- xl_3_22 - xl_3_23 + middle_3_20 - middle_3_21 - middle_3_22 >= -3
- xl_3_20 - xl_3_21 + xl_3_22 + xl_3_23 - middle_3_23 >= -2
xl_3_20 + xl_3_21 + xl_3_22 + xl_3_23 - middle_3_23 >= 0
- xl_3_20 + xl_3_22 - xl_3_23 - middle_3_20 - middle_3_23 >= -3
xl_3_21 - xl_3_22 - middle_3_20 + middle_3_21 - middle_3_23 >= -2
- xl_3_22 + middle_3_20 + middle_3_21 - middle_3_22 - middle_3_23 >= -2
- xl_3_23 + middle_3_20 - middle_3_21 + middle_3_22 - middle_3_23 >= -2
- xl_3_20 + xl_3_21 + xl_3_22 + xl_3_23 + middle_3_23 >= 0
xl_3_20 + xl_3_22 + xl_3_23 - middle_3_20 + middle_3_23 >= 0
xl_3_23 + middle_3_20 - middle_3_21 + middle_3_22 + middle_3_23 >= 0
xl_3_20 + xl_3_23 + middle_3_22 + middle_3_23 - pr_3_5_0 >= 0
xl_3_23 + middle_3_20 - middle_3_21 - middle_3_22 + pr_3_5_0 >= -1
xl_3_21 + xl_3_22 - xl_3_23 + middle_3_23 + pr_3_5_0 >= 0
middle_3_20 + middle_3_21 - middle_3_22 + middle_3_23 + pr_3_5_0 >= 0
xl_3_20 + xl_3_22 - xl_3_23 - middle_3_23 - pr_3_5_1 >= -2
- xl_3_22 + middle_3_20 + middle_3_21 + middle_3_22 + pr_3_5_1 >= 0
xl_3_22 + middle_3_20 + middle_3_21 + middle_3_22 + pr_3_5_0 - pr_3_5_1 >= 0
- xl_3_20 + xl_3_23 - middle_3_20 - middle_3_22 + middle_3_23 + pr_3_5_1 >= -2
- xl_3_20 + xl_3_21 - xl_3_22 - xl_3_23 - middle_3_20 - middle_3_21 - middle_3_22 >= -5
- xl_3_20 - xl_3_21 - xl_3_22 - xl_3_23 - middle_3_20 + middle_3_21 - middle_3_22 >= -5
xl_3_20 + xl_3_21 - xl_3_22 - xl_3_23 - middle_3_20 - middle_3_21 + middle_3_22 >= -3
xl_3_20 - xl_3_21 - xl_3_22 - xl_3_23 - middle_3_20 + middle_3_21 + middle_3_22 >= -3
- xl_3_20 + xl_3_21 - xl_3_22 - xl_3_23 + middle_3_21 + middle_3_22 + pr_3_5_1 >= -2
xl_3_20 - xl_3_21 - xl_3_23 - middle_3_21 - middle_3_22 + middle_3_23 + pr_3_5_1 >= -3
- xl_3_21 - xl_3_22 - middle_3_20 - middle_3_21 - middle_3_23 >= -4
xl_3_20 + xl_3_21 - xl_3_22 - xl_3_23 - middle_3_20 + middle_3_21 - middle_3_22 >= -3
- xl_3_20 - xl_3_21 - xl_3_23 - middle_3_20 - middle_3_21 + middle_3_22 >= -4
middle_3_20 + xr_3_20 - xl_4_17 >= 0
middle_3_20 - xr_3_20 + xl_4_17 >= 0
-1 middle_3_20 + xr_3_20 + xl_4_17 >= 0
-1 middle_3_20 - xr_3_20 - xl_4_17 >= -2
middle_3_20 + xl_4_20 - xr_4_27 >= 0
middle_3_20 - xl_4_20 + xr_4_27 >= 0
-1 middle_3_20 + xl_4_20 + xr_4_27 >= 0
-1 middle_3_20 - xl_4_20 - xr_4_27 >= -2
middle_3_21 + xr_3_21 - xl_4_18 >= 0
middle_3_21 - xr_3_21 + xl_4_18 >= 0
-1 middle_3_21 + xr_3_21 + xl_4_18 >= 0
-1 middle_3_21 - xr_3_21 - xl_4_18 >= -2
middle_3_21 + xl_4_21 - xr_4_28 >= 0
middle_3_21 - xl_4_21 + xr_4_28 >= 0
-1 middle_3_21 + xl_4_21 + xr_4_28 >= 0
-1 middle_3_21 - xl_4_21 - xr_4_28 >= -2
middle_3_22 + xr_3_22 - xl_4_19 >= 0
middle_3_22 - xr_3_22 + xl_4_19 >= 0
-1 middle_3_22 + xr_3_22 + xl_4_19 >= 0
-1 middle_3_22 - xr_3_22 - xl_4_19 >= -2
middle_3_22 + xl_4_22 - xr_4_29 >= 0
middle_3_22 - xl_4_22 + xr_4_29 >= 0
-1 middle_3_22 + xl_4_22 + xr_4_29 >= 0
-1 middle_3_22 - xl_4_22 - xr_4_29 >= -2
middle_3_23 + xr_3_23 - xl_4_20 >= 0
middle_3_23 - xr_3_23 + xl_4_20 >= 0
-1 middle_3_23 + xr_3_23 + xl_4_20 >= 0
-1 middle_3_23 - xr_3_23 - xl_4_20 >= -2
middle_3_23 + xl_4_23 - xr_4_30 >= 0
middle_3_23 - xl_4_23 + xr_4_30 >= 0
-1 middle_3_23 + xl_4_23 + xr_4_30 >= 0
-1 middle_3_23 - xl_4_23 - xr_4_30 >= -2
- pr_3_6_0 - pr_3_6_1 >= -1
- xl_3_26 + middle_3_27 + pr_3_6_0 >= 0
- xl_3_26 + xl_3_27 - pr_3_6_1 >= -1
- middle_3_27 + pr_3_6_0 + pr_3_6_1 >= 0
xl_3_26 - xl_3_27 - middle_3_24 + pr_3_6_0 >= -1
xl_3_27 - middle_3_24 - middle_3_27 - pr_3_6_1 >= -2
- xl_3_26 - xl_3_27 - middle_3_27 + pr_3_6_1 >= -2
- xl_3_25 + xl_3_26 + middle_3_27 + pr_3_6_1 >= 0
xl_3_26 + middle_3_24 - pr_3_6_0 + pr_3_6_1 >= 0
- xl_3_26 - xl_3_27 + middle_3_24 - middle_3_25 - middle_3_26 >= -3
- xl_3_24 - xl_3_25 + xl_3_26 + xl_3_27 - middle_3_27 >= -2
xl_3_24 + xl_3_25 + xl_3_26 + xl_3_27 - middle_3_27 >= 0
- xl_3_24 + xl_3_26 - xl_3_27 - middle_3_24 - middle_3_27 >= -3
xl_3_25 - xl_3_26 - middle_3_24 + middle_3_25 - middle_3_27 >= -2
- xl_3_26 + middle_3_24 + middle_3_25 - middle_3_26 - middle_3_27 >= -2
- xl_3_27 + middle_3_24 - middle_3_25 + middle_3_26 - middle_3_27 >= -2
- xl_3_24 + xl_3_25 + xl_3_26 + xl_3_27 + middle_3_27 >= 0
xl_3_24 + xl_3_26 + xl_3_27 - middle_3_24 + middle_3_27 >= 0
xl_3_27 + middle_3_24 - middle_3_25 + middle_3_26 + middle_3_27 >= 0
xl_3_24 + xl_3_27 + middle_3_26 + middle_3_27 - pr_3_6_0 >= 0
xl_3_27 + middle_3_24 - middle_3_25 - middle_3_26 + pr_3_6_0 >= -1
xl_3_25 + xl_3_26 - xl_3_27 + middle_3_27 + pr_3_6_0 >= 0
middle_3_24 + middle_3_25 - middle_3_26 + middle_3_27 + pr_3_6_0 >= 0
xl_3_24 + xl_3_26 - xl_3_27 - middle_3_27 - pr_3_6_1 >= -2
- xl_3_26 + middle_3_24 + middle_3_25 + middle_3_26 + pr_3_6_1 >= 0
xl_3_26 + middle_3_24 + middle_3_25 + middle_3_26 + pr_3_6_0 - pr_3_6_1 >= 0
- xl_3_24 + xl_3_27 - middle_3_24 - middle_3_26 + middle_3_27 + pr_3_6_1 >= -2
- xl_3_24 + xl_3_25 - xl_3_26 - xl_3_27 - middle_3_24 - middle_3_25 - middle_3_26 >= -5
- xl_3_24 - xl_3_25 - xl_3_26 - xl_3_27 - middle_3_24 + middle_3_25 - middle_3_26 >= -5
xl_3_24 + xl_3_25 - xl_3_26 - xl_3_27 - middle_3_24 - middle_3_25 + middle_3_26 >= -3
xl_3_24 - xl_3_25 - xl_3_26 - xl_3_27 - middle_3_24 + middle_3_25 + middle_3_26 >= -3
- xl_3_24 + xl_3_25 - xl_3_26 - xl_3_27 + middle_3_25 + middle_3_26 + pr_3_6_1 >= -2
xl_3_24 - xl_3_25 - xl_3_27 - middle_3_25 - middle_3_26 + middle_3_27 + pr_3_6_1 >= -3
- xl_3_25 - xl_3_26 - middle_3_24 - middle_3_25 - middle_3_27 >= -4
xl_3_24 + xl_3_25 - xl_3_26 - xl_3_27 - middle_3_24 + middle_3_25 - middle_3_26 >= -3
- xl_3_24 - xl_3_25 - xl_3_27 - middle_3_24 - middle_3_25 + middle_3_26 >= -4
middle_3_24 + xr_3_24 - xl_4_21 >= 0
middle_3_24 - xr_3_24 + xl_4_21 >= 0
-1 middle_3_24 + xr_3_24 + xl_4_21 >= 0
-1 middle_3_24 - xr_3_24 - xl_4_21 >= -2
middle_3_24 + xl_4_24 - xr_4_31 >= 0
middle_3_24 - xl_4_24 + xr_4_31 >= 0
-1 middle_3_24 + xl_4_24 + xr_4_31 >= 0
-1 middle_3_24 - xl_4_24 - xr_4_31 >= -2
middle_3_25 + xr_3_25 - xl_4_22 >= 0
middle_3_25 - xr_3_25 + xl_4_22 >= 0
-1 middle_3_25 + xr_3_25 + xl_4_22 >= 0
-1 middle_3_25 - xr_3_25 - xl_4_22 >= -2
middle_3_25 + xl_4_25 - xr_4_0 >= 0
middle_3_25 - xl_4_25 + xr_4_0 >= 0
-1 middle_3_25 + xl_4_25 + xr_4_0 >= 0
-1 middle_3_25 - xl_4_25 - xr_4_0 >= -2
middle_3_26 + xr_3_26 - xl_4_23 >= 0
middle_3_26 - xr_3_26 + xl_4_23 >= 0
-1 middle_3_26 + xr_3_26 + xl_4_23 >= 0
-1 middle_3_26 - xr_3_26 - xl_4_23 >= -2
middle_3_26 + xl_4_26 - xr_4_1 >= 0
middle_3_26 - xl_4_26 + xr_4_1 >= 0
-1 middle_3_26 + xl_4_26 + xr_4_1 >= 0
-1 middle_3_26 - xl_4_26 - xr_4_1 >= -2
middle_3_27 + xr_3_27 - xl_4_24 >= 0
middle_3_27 - xr_3_27 + xl_4_24 >= 0
-1 middle_3_27 + xr_3_27 + xl_4_24 >= 0
-1 middle_3_27 - xr_3_27 - xl_4_24 >= -2
middle_3_27 + xl_4_27 - xr_4_2 >= 0
middle_3_27 - xl_4_27 + xr_4_2 >= 0
-1 middle_3_27 + xl_4_27 + xr_4_2 >= 0
-1 middle_3_27 - xl_4_27 - xr_4_2 >= -2
- pr_3_7_0 - pr_3_7_1 >= -1
- xl_3_30 + middle_3_31 + pr_3_7_0 >= 0
- xl_3_30 + xl_3_31 - pr_3_7_1 >= -1
- middle_3_31 + pr_3_7_0 + pr_3_7_1 >= 0
xl_3_30 - xl_3_31 - middle_3_28 + pr_3_7_0 >= -1
xl_3_31 - middle_3_28 - middle_3_31 - pr_3_7_1 >= -2
- xl_3_30 - xl_3_31 - middle_3_31 + pr_3_7_1 >= -2
- xl_3_29 + xl_3_30 + middle_3_31 + pr_3_7_1 >= 0
xl_3_30 + middle_3_28 - pr_3_7_0 + pr_3_7_1 >= 0
- xl_3_30 - xl_3_31 + middle_3_28 - middle_3_29 - middle_3_30 >= -3
- xl_3_28 - xl_3_29 + xl_3_30 + xl_3_31 - middle_3_31 >= -2
xl_3_28 + xl_3_29 + xl_3_30 + xl_3_31 - middle_3_31 >= 0
- xl_3_28 + xl_3_30 - xl_3_31 - middle_3_28 - middle_3_31 >= -3
xl_3_29 - xl_3_30 - middle_3_28 + middle_3_29 - middle_3_31 >= -2
- xl_3_30 + middle_3_28 + middle_3_29 - middle_3_30 - middle_3_31 >= -2
- xl_3_31 + middle_3_28 - middle_3_29 + middle_3_30 - middle_3_31 >= -2
- xl_3_28 + xl_3_29 + xl_3_30 + xl_3_31 + middle_3_31 >= 0
xl_3_28 + xl_3_30 + xl_3_31 - middle_3_28 + middle_3_31 >= 0
xl_3_31 + middle_3_28 - middle_3_29 + middle_3_30 + middle_3_31 >= 0
xl_3_28 + xl_3_31 + middle_3_30 + middle_3_31 - pr_3_7_0 >= 0
xl_3_31 + middle_3_28 - middle_3_29 - middle_3_30 + pr_3_7_0 >= -1
xl_3_29 + xl_3_30 - xl_3_31 + middle_3_31 + pr_3_7_0 >= 0
middle_3_28 + middle_3_29 - middle_3_30 + middle_3_31 + pr_3_7_0 >= 0
xl_3_28 + xl_3_30 - xl_3_31 - middle_3_31 - pr_3_7_1 >= -2
- xl_3_30 + middle_3_28 + middle_3_29 + middle_3_30 + pr_3_7_1 >= 0
xl_3_30 + middle_3_28 + middle_3_29 + middle_3_30 + pr_3_7_0 - pr_3_7_1 >= 0
- xl_3_28 + xl_3_31 - middle_3_28 - middle_3_30 + middle_3_31 + pr_3_7_1 >= -2
- xl_3_28 + xl_3_29 - xl_3_30 - xl_3_31 - middle_3_28 - middle_3_29 - middle_3_30 >= -5
- xl_3_28 - xl_3_29 - xl_3_30 - xl_3_31 - middle_3_28 + middle_3_29 - middle_3_30 >= -5
xl_3_28 + xl_3_29 - xl_3_30 - xl_3_31 - middle_3_28 - middle_3_29 + middle_3_30 >= -3
xl_3_28 - xl_3_29 - xl_3_30 - xl_3_31 - middle_3_28 + middle_3_29 + middle_3_30 >= -3
- xl_3_28 + xl_3_29 - xl_3_30 - xl_3_31 + middle_3_29 + middle_3_30 + pr_3_7_1 >= -2
xl_3_28 - xl_3_29 - xl_3_31 - middle_3_29 - middle_3_30 + middle_3_31 + pr_3_7_1 >= -3
- xl_3_29 - xl_3_30 - middle_3_28 - middle_3_29 - middle_3_31 >= -4
xl_3_28 + xl_3_29 - xl_3_30 - xl_3_31 - middle_3_28 + middle_3_29 - middle_3_30 >= -3
- xl_3_28 - xl_3_29 - xl_3_31 - middle_3_28 - middle_3_29 + middle_3_30 >= -4
middle_3_28 + xr_3_28 - xl_4_25 >= 0
middle_3_28 - xr_3_28 + xl_4_25 >= 0
-1 middle_3_28 + xr_3_28 + xl_4_25 >= 0
-1 middle_3_28 - xr_3_28 - xl_4_25 >= -2
middle_3_28 + xl_4_28 - xr_4_3 >= 0
middle_3_28 - xl_4_28 + xr_4_3 >= 0
-1 middle_3_28 + xl_4_28 + xr_4_3 >= 0
-1 middle_3_28 - xl_4_28 - xr_4_3 >= -2
middle_3_29 + xr_3_29 - xl_4_26 >= 0
middle_3_29 - xr_3_29 + xl_4_26 >= 0
-1 middle_3_29 + xr_3_29 + xl_4_26 >= 0
-1 middle_3_29 - xr_3_29 - xl_4_26 >= -2
middle_3_29 + xl_4_29 - xr_4_4 >= 0
middle_3_29 - xl_4_29 + xr_4_4 >= 0
-1 middle_3_29 + xl_4_29 + xr_4_4 >= 0
-1 middle_3_29 - xl_4_29 - xr_4_4 >= -2
middle_3_30 + xr_3_30 - xl_4_27 >= 0
middle_3_30 - xr_3_30 + xl_4_27 >= 0
-1 middle_3_30 + xr_3_30 + xl_4_27 >= 0
-1 middle_3_30 - xr_3_30 - xl_4_27 >= -2
middle_3_30 + xl_4_30 - xr_4_5 >= 0
middle_3_30 - xl_4_30 + xr_4_5 >= 0
-1 middle_3_30 + xl_4_30 + xr_4_5 >= 0
-1 middle_3_30 - xl_4_30 - xr_4_5 >= -2
middle_3_31 + xr_3_31 - xl_4_28 >= 0
middle_3_31 - xr_3_31 + xl_4_28 >= 0
-1 middle_3_31 + xr_3_31 + xl_4_28 >= 0
-1 middle_3_31 - xr_3_31 - xl_4_28 >= -2
middle_3_31 + xl_4_31 - xr_4_6 >= 0
middle_3_31 - xl_4_31 + xr_4_6 >= 0
-1 middle_3_31 + xl_4_31 + xr_4_6 >= 0
-1 middle_3_31 - xl_4_31 - xr_4_6 >= -2
- pr_4_0_0 - pr_4_0_1 >= -1
- xl_4_2 + middle_4_3 + pr_4_0_0 >= 0
- xl_4_2 + xl_4_3 - pr_4_0_1 >= -1
- middle_4_3 + pr_4_0_0 + pr_4_0_1 >= 0
xl_4_2 - xl_4_3 - middle_4_0 + pr_4_0_0 >= -1
xl_4_3 - middle_4_0 - middle_4_3 - pr_4_0_1 >= -2
- xl_4_2 - xl_4_3 - middle_4_3 + pr_4_0_1 >= -2
- xl_4_1 + xl_4_2 + middle_4_3 + pr_4_0_1 >= 0
xl_4_2 + middle_4_0 - pr_4_0_0 + pr_4_0_1 >= 0
- xl_4_2 - xl_4_3 + middle_4_0 - middle_4_1 - middle_4_2 >= -3
- xl_4_0 - xl_4_1 + xl_4_2 + xl_4_3 - middle_4_3 >= -2
xl_4_0 + xl_4_1 + xl_4_2 + xl_4_3 - middle_4_3 >= 0
- xl_4_0 + xl_4_2 - xl_4_3 - middle_4_0 - middle_4_3 >= -3
xl_4_1 - xl_4_2 - middle_4_0 + middle_4_1 - middle_4_3 >= -2
- xl_4_2 + middle_4_0 + middle_4_1 - middle_4_2 - middle_4_3 >= -2
- xl_4_3 + middle_4_0 - middle_4_1 + middle_4_2 - middle_4_3 >= -2
- xl_4_0 + xl_4_1 + xl_4_2 + xl_4_3 + middle_4_3 >= 0
xl_4_0 + xl_4_2 + xl_4_3 - middle_4_0 + middle_4_3 >= 0
xl_4_3 + middle_4_0 - middle_4_1 + middle_4_2 + middle_4_3 >= 0
xl_4_0 + xl_4_3 + middle_4_2 + middle_4_3 - pr_4_0_0 >= 0
xl_4_3 + middle_4_0 - middle_4_1 - middle_4_2 + pr_4_0_0 >= -1
xl_4_1 + xl_4_2 - xl_4_3 + middle_4_3 + pr_4_0_0 >= 0
middle_4_0 + middle_4_1 - middle_4_2 + middle_4_3 + pr_4_0_0 >= 0
xl_4_0 + xl_4_2 - xl_4_3 - middle_4_3 - pr_4_0_1 >= -2
- xl_4_2 + middle_4_0 + middle_4_1 + middle_4_2 + pr_4_0_1 >= 0
xl_4_2 + middle_4_0 + middle_4_1 + middle_4_2 + pr_4_0_0 - pr_4_0_1 >= 0
- xl_4_0 + xl_4_3 - middle_4_0 - middle_4_2 + middle_4_3 + pr_4_0_1 >= -2
- xl_4_0 + xl_4_1 - xl_4_2 - xl_4_3 - middle_4_0 - middle_4_1 - middle_4_2 >= -5
- xl_4_0 - xl_4_1 - xl_4_2 - xl_4_3 - middle_4_0 + middle_4_1 - middle_4_2 >= -5
xl_4_0 + xl_4_1 - xl_4_2 - xl_4_3 - middle_4_0 - middle_4_1 + middle_4_2 >= -3
xl_4_0 - xl_4_1 - xl_4_2 - xl_4_3 - middle_4_0 + middle_4_1 + middle_4_2 >= -3
- xl_4_0 + xl_4_1 - xl_4_2 - xl_4_3 + middle_4_1 + middle_4_2 + pr_4_0_1 >= -2
xl_4_0 - xl_4_1 - xl_4_3 - middle_4_1 - middle_4_2 + middle_4_3 + pr_4_0_1 >= -3
- xl_4_1 - xl_4_2 - middle_4_0 - middle_4_1 - middle_4_3 >= -4
xl_4_0 + xl_4_1 - xl_4_2 - xl_4_3 - middle_4_0 + middle_4_1 - middle_4_2 >= -3
- xl_4_0 - xl_4_1 - xl_4_3 - middle_4_0 - middle_4_1 + middle_4_2 >= -4
middle_4_0 + xr_4_0 - xl_5_29 >= 0
middle_4_0 - xr_4_0 + xl_5_29 >= 0
-1 middle_4_0 + xr_4_0 + xl_5_29 >= 0
-1 middle_4_0 - xr_4_0 - xl_5_29 >= -2
middle_4_0 + xl_5_0 - xr_5_7 >= 0
middle_4_0 - xl_5_0 + xr_5_7 >= 0
-1 middle_4_0 + xl_5_0 + xr_5_7 >= 0
-1 middle_4_0 - xl_5_0 - xr_5_7 >= -2
middle_4_1 + xr_4_1 - xl_5_30 >= 0
middle_4_1 - xr_4_1 + xl_5_30 >= 0
-1 middle_4_1 + xr_4_1 + xl_5_30 >= 0
-1 middle_4_1 - xr_4_1 - xl_5_30 >= -2
middle_4_1 + xl_5_1 - xr_5_8 >= 0
middle_4_1 - xl_5_1 + xr_5_8 >= 0
-1 middle_4_1 + xl_5_1 + xr_5_8 >= 0
-1 middle_4_1 - xl_5_1 - xr_5_8 >= -2
middle_4_2 + xr_4_2 - xl_5_31 >= 0
middle_4_2 - xr_4_2 + xl_5_31 >= 0
-1 middle_4_2 + xr_4_2 + xl_5_31 >= 0
-1 middle_4_2 - xr_4_2 - xl_5_31 >= -2
middle_4_2 + xl_5_2 - xr_5_9 >= 0
middle_4_2 - xl_5_2 + xr_5_9 >= 0
-1 middle_4_2 + xl_5_2 + xr_5_9 >= 0
-1 middle_4_2 - xl_5_2 - xr_5_9 >= -2
middle_4_3 + xr_4_3 - xl_5_0 >= 0
middle_4_3 - xr_4_3 + xl_5_0 >= 0
-1 middle_4_3 + xr_4_3 + xl_5_0 >= 0
-1 middle_4_3 - xr_4_3 - xl_5_0 >= -2
middle_4_3 + xl_5_3 - xr_5_10 >= 0
middle_4_3 - xl_5_3 + xr_5_10 >= 0
-1 middle_4_3 + xl_5_3 + xr_5_10 >= 0
-1 middle_4_3 - xl_5_3 - xr_5_10 >= -2
- pr_4_1_0 - pr_4_1_1 >= -1
- xl_4_6 + middle_4_7 + pr_4_1_0 >= 0
- xl_4_6 + xl_4_7 - pr_4_1_1 >= -1
- middle_4_7 + pr_4_1_0 + pr_4_1_1 >= 0
xl_4_6 - xl_4_7 - middle_4_4 + pr_4_1_0 >= -1
xl_4_7 - middle_4_4 - middle_4_7 - pr_4_1_1 >= -2
- xl_4_6 - xl_4_7 - middle_4_7 + pr_4_1_1 >= -2
- xl_4_5 + xl_4_6 + middle_4_7 + pr_4_1_1 >= 0
xl_4_6 + middle_4_4 - pr_4_1_0 + pr_4_1_1 >= 0
- xl_4_6 - xl_4_7 + middle_4_4 - middle_4_5 - middle_4_6 >= -3
- xl_4_4 - xl_4_5 + xl_4_6 + xl_4_7 - middle_4_7 >= -2
xl_4_4 + xl_4_5 + xl_4_6 + xl_4_7 - middle_4_7 >= 0
- xl_4_4 + xl_4_6 - xl_4_7 - middle_4_4 - middle_4_7 >= -3
xl_4_5 - xl_4_6 - middle_4_4 + middle_4_5 - middle_4_7 >= -2
- xl_4_6 + middle_4_4 + middle_4_5 - middle_4_6 - middle_4_7 >= -2
- xl_4_7 + middle_4_4 - middle_4_5 + middle_4_6 - middle_4_7 >= -2
- xl_4_4 + xl_4_5 + xl_4_6 + xl_4_7 + middle_4_7 >= 0
xl_4_4 + xl_4_6 + xl_4_7 - middle_4_4 + middle_4_7 >= 0
xl_4_7 + middle_4_4 - middle_4_5 + middle_4_6 + middle_4_7 >= 0
xl_4_4 + xl_4_7 + middle_4_6 + middle_4_7 - pr_4_1_0 >= 0
xl_4_7 + middle_4_4 - middle_4_5 - middle_4_6 + pr_4_1_0 >= -1
xl_4_5 + xl_4_6 - xl_4_7 + middle_4_7 + pr_4_1_0 >= 0
middle_4_4 + middle_4_5 - middle_4_6 + middle_4_7 + pr_4_1_0 >= 0
xl_4_4 + xl_4_6 - xl_4_7 - middle_4_7 - pr_4_1_1 >= -2
- xl_4_6 + middle_4_4 + middle_4_5 + middle_4_6 + pr_4_1_1 >= 0
xl_4_6 + middle_4_4 + middle_4_5 + middle_4_6 + pr_4_1_0 - pr_4_1_1 >= 0
- xl_4_4 + xl_4_7 - middle_4_4 - middle_4_6 + middle_4_7 + pr_4_1_1 >= -2
- xl_4_4 + xl_4_5 - xl_4_6 - xl_4_7 - middle_4_4 - middle_4_5 - middle_4_6 >= -5
- xl_4_4 - xl_4_5 - xl_4_6 - xl_4_7 - middle_4_4 + middle_4_5 - middle_4_6 >= -5
xl_4_4 + xl_4_5 - xl_4_6 - xl_4_7 - middle_4_4 - middle_4_5 + middle_4_6 >= -3
xl_4_4 - xl_4_5 - xl_4_6 - xl_4_7 - middle_4_4 + middle_4_5 + middle_4_6 >= -3
- xl_4_4 + xl_4_5 - xl_4_6 - xl_4_7 + middle_4_5 + middle_4_6 + pr_4_1_1 >= -2
xl_4_4 - xl_4_5 - xl_4_7 - middle_4_5 - middle_4_6 + middle_4_7 + pr_4_1_1 >= -3
- xl_4_5 - xl_4_6 - middle_4_4 - middle_4_5 - middle_4_7 >= -4
xl_4_4 + xl_4_5 - xl_4_6 - xl_4_7 - middle_4_4 + middle_4_5 - middle_4_6 >= -3
- xl_4_4 - xl_4_5 - xl_4_7 - middle_4_4 - middle_4_5 + middle_4_6 >= -4
middle_4_4 + xr_4_4 - xl_5_1 >= 0
middle_4_4 - xr_4_4 + xl_5_1 >= 0
-1 middle_4_4 + xr_4_4 + xl_5_1 >= 0
-1 middle_4_4 - xr_4_4 - xl_5_1 >= -2
middle_4_4 + xl_5_4 - xr_5_11 >= 0
middle_4_4 - xl_5_4 + xr_5_11 >= 0
-1 middle_4_4 + xl_5_4 + xr_5_11 >= 0
-1 middle_4_4 - xl_5_4 - xr_5_11 >= -2
middle_4_5 + xr_4_5 - xl_5_2 >= 0
middle_4_5 - xr_4_5 + xl_5_2 >= 0
-1 middle_4_5 + xr_4_5 + xl_5_2 >= 0
-1 middle_4_5 - xr_4_5 - xl_5_2 >= -2
middle_4_5 + xl_5_5 - xr_5_12 >= 0
middle_4_5 - xl_5_5 + xr_5_12 >= 0
-1 middle_4_5 + xl_5_5 + xr_5_12 >= 0
-1 middle_4_5 - xl_5_5 - xr_5_12 >= -2
middle_4_6 + xr_4_6 - xl_5_3 >= 0
middle_4_6 - xr_4_6 + xl_5_3 >= 0
-1 middle_4_6 + xr_4_6 + xl_5_3 >= 0
-1 middle_4_6 - xr_4_6 - xl_5_3 >= -2
middle_4_6 + xl_5_6 - xr_5_13 >= 0
middle_4_6 - xl_5_6 + xr_5_13 >= 0
-1 middle_4_6 + xl_5_6 + xr_5_13 >= 0
-1 middle_4_6 - xl_5_6 - xr_5_13 >= -2
middle_4_7 + xr_4_7 - xl_5_4 >= 0
middle_4_7 - xr_4_7 + xl_5_4 >= 0
-1 middle_4_7 + xr_4_7 + xl_5_4 >= 0
-1 middle_4_7 - xr_4_7 - xl_5_4 >= -2
middle_4_7 + xl_5_7 - xr_5_14 >= 0
middle_4_7 - xl_5_7 + xr_5_14 >= 0
-1 middle_4_7 + xl_5_7 + xr_5_14 >= 0
-1 middle_4_7 - xl_5_7 - xr_5_14 >= -2
- pr_4_2_0 - pr_4_2_1 >= -1
- xl_4_10 + middle_4_11 + pr_4_2_0 >= 0
- xl_4_10 + xl_4_11 - pr_4_2_1 >= -1
- middle_4_11 + pr_4_2_0 + pr_4_2_1 >= 0
xl_4_10 - xl_4_11 - middle_4_8 + pr_4_2_0 >= -1
xl_4_11 - middle_4_8 - middle_4_11 - pr_4_2_1 >= -2
- xl_4_10 - xl_4_11 - middle_4_11 + pr_4_2_1 >= -2
- xl_4_9 + xl_4_10 + middle_4_11 + pr_4_2_1 >= 0
xl_4_10 + middle_4_8 - pr_4_2_0 + pr_4_2_1 >= 0
- xl_4_10 - xl_4_11 + middle_4_8 - middle_4_9 - middle_4_10 >= -3
- xl_4_8 - xl_4_9 + xl_4_10 + xl_4_11 - middle_4_11 >= -2
xl_4_8 + xl_4_9 + xl_4_10 + xl_4_11 - middle_4_11 >= 0
- xl_4_8 + xl_4_10 - xl_4_11 - middle_4_8 - middle_4_11 >= -3
xl_4_9 - xl_4_10 - middle_4_8 + middle_4_9 - middle_4_11 >= -2
- xl_4_10 + middle_4_8 + middle_4_9 - middle_4_10 - middle_4_11 >= -2
- xl_4_11 + middle_4_8 - middle_4_9 + middle_4_10 - middle_4_11 >= -2
- xl_4_8 + xl_4_9 + xl_4_10 + xl_4_11 + middle_4_11 >= 0
xl_4_8 + xl_4_10 + xl_4_11 - middle_4_8 + middle_4_11 >= 0
xl_4_11 + middle_4_8 - middle_4_9 + middle_4_10 + middle_4_11 >= 0
xl_4_8 + xl_4_11 + middle_4_10 + middle_4_11 - pr_4_2_0 >= 0
xl_4_11 + middle_4_8 - middle_4_9 - middle_4_10 + pr_4_2_0 >= -1
xl_4_9 + xl_4_10 - xl_4_11 + middle_4_11 + pr_4_2_0 >= 0
middle_4_8 + middle_4_9 - middle_4_10 + middle_4_11 + pr_4_2_0 >= 0
xl_4_8 + xl_4_10 - xl_4_11 - middle_4_11 - pr_4_2_1 >= -2
- xl_4_10 + middle_4_8 + middle_4_9 + middle_4_10 + pr_4_2_1 >= 0
xl_4_10 + middle_4_8 + middle_4_9 + middle_4_10 + pr_4_2_0 - pr_4_2_1 >= 0
- xl_4_8 + xl_4_11 - middle_4_8 - middle_4_10 + middle_4_11 + pr_4_2_1 >= -2
- xl_4_8 + xl_4_9 - xl_4_10 - xl_4_11 - middle_4_8 - middle_4_9 - middle_4_10 >= -5
- xl_4_8 - xl_4_9 - xl_4_10 - xl_4_11 - middle_4_8 + middle_4_9 - middle_4_10 >= -5
xl_4_8 + xl_4_9 - xl_4_10 - xl_4_11 - middle_4_8 - middle_4_9 + middle_4_10 >= -3
xl_4_8 - xl_4_9 - xl_4_10 - xl_4_11 - middle_4_8 + middle_4_9 + middle_4_10 >= -3
- xl_4_8 + xl_4_9 - xl_4_10 - xl_4_11 + middle_4_9 + middle_4_10 + pr_4_2_1 >= -2
xl_4_8 - xl_4_9 - xl_4_11 - middle_4_9 - middle_4_10 + middle_4_11 + pr_4_2_1 >= -3
- xl_4_9 - xl_4_10 - middle_4_8 - middle_4_9 - middle_4_11 >= -4
xl_4_8 + xl_4_9 - xl_4_10 - xl_4_11 - middle_4_8 + middle_4_9 - middle_4_10 >= -3
- xl_4_8 - xl_4_9 - xl_4_11 - middle_4_8 - middle_4_9 + middle_4_10 >= -4
middle_4_8 + xr_4_8 - xl_5_5 >= 0
middle_4_8 - xr_4_8 + xl_5_5 >= 0
-1 middle_4_8 + xr_4_8 + xl_5_5 >= 0
-1 middle_4_8 - xr_4_8 - xl_5_5 >= -2
middle_4_8 + xl_5_8 - xr_5_15 >= 0
middle_4_8 - xl_5_8 + xr_5_15 >= 0
-1 middle_4_8 + xl_5_8 + xr_5_15 >= 0
-1 middle_4_8 - xl_5_8 - xr_5_15 >= -2
middle_4_9 + xr_4_9 - xl_5_6 >= 0
middle_4_9 - xr_4_9 + xl_5_6 >= 0
-1 middle_4_9 + xr_4_9 + xl_5_6 >= 0
-1 middle_4_9 - xr_4_9 - xl_5_6 >= -2
middle_4_9 + xl_5_9 - xr_5_16 >= 0
middle_4_9 - xl_5_9 + xr_5_16 >= 0
-1 middle_4_9 + xl_5_9 + xr_5_16 >= 0
-1 middle_4_9 - xl_5_9 - xr_5_16 >= -2
middle_4_10 + xr_4_10 - xl_5_7 >= 0
middle_4_10 - xr_4_10 + xl_5_7 >= 0
-1 middle_4_10 + xr_4_10 + xl_5_7 >= 0
-1 middle_4_10 - xr_4_10 - xl_5_7 >= -2
middle_4_10 + xl_5_10 - xr_5_17 >= 0
middle_4_10 - xl_5_10 + xr_5_17 >= 0
-1 middle_4_10 + xl_5_10 + xr_5_17 >= 0
-1 middle_4_10 - xl_5_10 - xr_5_17 >= -2
middle_4_11 + xr_4_11 - xl_5_8 >= 0
middle_4_11 - xr_4_11 + xl_5_8 >= 0
-1 middle_4_11 + xr_4_11 + xl_5_8 >= 0
-1 middle_4_11 - xr_4_11 - xl_5_8 >= -2
middle_4_11 + xl_5_11 - xr_5_18 >= 0
middle_4_11 - xl_5_11 + xr_5_18 >= 0
-1 middle_4_11 + xl_5_11 + xr_5_18 >= 0
-1 middle_4_11 - xl_5_11 - xr_5_18 >= -2
- pr_4_3_0 - pr_4_3_1 >= -1
- xl_4_14 + middle_4_15 + pr_4_3_0 >= 0
- xl_4_14 + xl_4_15 - pr_4_3_1 >= -1
- middle_4_15 + pr_4_3_0 + pr_4_3_1 >= 0
xl_4_14 - xl_4_15 - middle_4_12 + pr_4_3_0 >= -1
xl_4_15 - middle_4_12 - middle_4_15 - pr_4_3_1 >= -2
- xl_4_14 - xl_4_15 - middle_4_15 + pr_4_3_1 >= -2
- xl_4_13 + xl_4_14 + middle_4_15 + pr_4_3_1 >= 0
xl_4_14 + middle_4_12 - pr_4_3_0 + pr_4_3_1 >= 0
- xl_4_14 - xl_4_15 + middle_4_12 - middle_4_13 - middle_4_14 >= -3
- xl_4_12 - xl_4_13 + xl_4_14 + xl_4_15 - middle_4_15 >= -2
xl_4_12 + xl_4_13 + xl_4_14 + xl_4_15 - middle_4_15 >= 0
- xl_4_12 + xl_4_14 - xl_4_15 - middle_4_12 - middle_4_15 >= -3
xl_4_13 - xl_4_14 - middle_4_12 + middle_4_13 - middle_4_15 >= -2
- xl_4_14 + middle_4_12 + middle_4_13 - middle_4_14 - middle_4_15 >= -2
- xl_4_15 + middle_4_12 - middle_4_13 + middle_4_14 - middle_4_15 >= -2
- xl_4_12 + xl_4_13 + xl_4_14 + xl_4_15 + middle_4_15 >= 0
xl_4_12 + xl_4_14 + xl_4_15 - middle_4_12 + middle_4_15 >= 0
xl_4_15 + middle_4_12 - middle_4_13 + middle_4_14 + middle_4_15 >= 0
xl_4_12 + xl_4_15 + middle_4_14 + middle_4_15 - pr_4_3_0 >= 0
xl_4_15 + middle_4_12 - middle_4_13 - middle_4_14 + pr_4_3_0 >= -1
xl_4_13 + xl_4_14 - xl_4_15 + middle_4_15 + pr_4_3_0 >= 0
middle_4_12 + middle_4_13 - middle_4_14 + middle_4_15 + pr_4_3_0 >= 0
xl_4_12 + xl_4_14 - xl_4_15 - middle_4_15 - pr_4_3_1 >= -2
- xl_4_14 + middle_4_12 + middle_4_13 + middle_4_14 + pr_4_3_1 >= 0
xl_4_14 + middle_4_12 + middle_4_13 + middle_4_14 + pr_4_3_0 - pr_4_3_1 >= 0
- xl_4_12 + xl_4_15 - middle_4_12 - middle_4_14 + middle_4_15 + pr_4_3_1 >= -2
- xl_4_12 + xl_4_13 - xl_4_14 - xl_4_15 - middle_4_12 - middle_4_13 - middle_4_14 >= -5
- xl_4_12 - xl_4_13 - xl_4_14 - xl_4_15 - middle_4_12 + middle_4_13 - middle_4_14 >= -5
xl_4_12 + xl_4_13 - xl_4_14 - xl_4_15 - middle_4_12 - middle_4_13 + middle_4_14 >= -3
xl_4_12 - xl_4_13 - xl_4_14 - xl_4_15 - middle_4_12 + middle_4_13 + middle_4_14 >= -3
- xl_4_12 + xl_4_13 - xl_4_14 - xl_4_15 + middle_4_13 + middle_4_14 + pr_4_3_1 >= -2
xl_4_12 - xl_4_13 - xl_4_15 - middle_4_13 - middle_4_14 + middle_4_15 + pr_4_3_1 >= -3
- xl_4_13 - xl_4_14 - middle_4_12 - middle_4_13 - middle_4_15 >= -4
xl_4_12 + xl_4_13 - xl_4_14 - xl_4_15 - middle_4_12 + middle_4_13 - middle_4_14 >= -3
- xl_4_12 - xl_4_13 - xl_4_15 - middle_4_12 - middle_4_13 + middle_4_14 >= -4
middle_4_12 + xr_4_12 - xl_5_9 >= 0
middle_4_12 - xr_4_12 + xl_5_9 >= 0
-1 middle_4_12 + xr_4_12 + xl_5_9 >= 0
-1 middle_4_12 - xr_4_12 - xl_5_9 >= -2
middle_4_12 + xl_5_12 - xr_5_19 >= 0
middle_4_12 - xl_5_12 + xr_5_19 >= 0
-1 middle_4_12 + xl_5_12 + xr_5_19 >= 0
-1 middle_4_12 - xl_5_12 - xr_5_19 >= -2
middle_4_13 + xr_4_13 - xl_5_10 >= 0
middle_4_13 - xr_4_13 + xl_5_10 >= 0
-1 middle_4_13 + xr_4_13 + xl_5_10 >= 0
-1 middle_4_13 - xr_4_13 - xl_5_10 >= -2
middle_4_13 + xl_5_13 - xr_5_20 >= 0
middle_4_13 - xl_5_13 + xr_5_20 >= 0
-1 middle_4_13 + xl_5_13 + xr_5_20 >= 0
-1 middle_4_13 - xl_5_13 - xr_5_20 >= -2
middle_4_14 + xr_4_14 - xl_5_11 >= 0
middle_4_14 - xr_4_14 + xl_5_11 >= 0
-1 middle_4_14 + xr_4_14 + xl_5_11 >= 0
-1 middle_4_14 - xr_4_14 - xl_5_11 >= -2
middle_4_14 + xl_5_14 - xr_5_21 >= 0
middle_4_14 - xl_5_14 + xr_5_21 >= 0
-1 middle_4_14 + xl_5_14 + xr_5_21 >= 0
-1 middle_4_14 - xl_5_14 - xr_5_21 >= -2
middle_4_15 + xr_4_15 - xl_5_12 >= 0
middle_4_15 - xr_4_15 + xl_5_12 >= 0
-1 middle_4_15 + xr_4_15 + xl_5_12 >= 0
-1 middle_4_15 - xr_4_15 - xl_5_12 >= -2
middle_4_15 + xl_5_15 - xr_5_22 >= 0
middle_4_15 - xl_5_15 + xr_5_22 >= 0
-1 middle_4_15 + xl_5_15 + xr_5_22 >= 0
-1 middle_4_15 - xl_5_15 - xr_5_22 >= -2
- pr_4_4_0 - pr_4_4_1 >= -1
- xl_4_18 + middle_4_19 + pr_4_4_0 >= 0
- xl_4_18 + xl_4_19 - pr_4_4_1 >= -1
- middle_4_19 + pr_4_4_0 + pr_4_4_1 >= 0
xl_4_18 - xl_4_19 - middle_4_16 + pr_4_4_0 >= -1
xl_4_19 - middle_4_16 - middle_4_19 - pr_4_4_1 >= -2
- xl_4_18 - xl_4_19 - middle_4_19 + pr_4_4_1 >= -2
- xl_4_17 + xl_4_18 + middle_4_19 + pr_4_4_1 >= 0
xl_4_18 + middle_4_16 - pr_4_4_0 + pr_4_4_1 >= 0
- xl_4_18 - xl_4_19 + middle_4_16 - middle_4_17 - middle_4_18 >= -3
- xl_4_16 - xl_4_17 + xl_4_18 + xl_4_19 - middle_4_19 >= -2
xl_4_16 + xl_4_17 + xl_4_18 + xl_4_19 - middle_4_19 >= 0
- xl_4_16 + xl_4_18 - xl_4_19 - middle_4_16 - middle_4_19 >= -3
xl_4_17 - xl_4_18 - middle_4_16 + middle_4_17 - middle_4_19 >= -2
- xl_4_18 + middle_4_16 + middle_4_17 - middle_4_18 - middle_4_19 >= -2
- xl_4_19 + middle_4_16 - middle_4_17 + middle_4_18 - middle_4_19 >= -2
- xl_4_16 + xl_4_17 + xl_4_18 + xl_4_19 + middle_4_19 >= 0
xl_4_16 + xl_4_18 + xl_4_19 - middle_4_16 + middle_4_19 >= 0
xl_4_19 + middle_4_16 - middle_4_17 + middle_4_18 + middle_4_19 >= 0
xl_4_16 + xl_4_19 + middle_4_18 + middle_4_19 - pr_4_4_0 >= 0
xl_4_19 + middle_4_16 - middle_4_17 - middle_4_18 + pr_4_4_0 >= -1
xl_4_17 + xl_4_18 - xl_4_19 + middle_4_19 + pr_4_4_0 >= 0
middle_4_16 + middle_4_17 - middle_4_18 + middle_4_19 + pr_4_4_0 >= 0
xl_4_16 + xl_4_18 - xl_4_19 - middle_4_19 - pr_4_4_1 >= -2
- xl_4_18 + middle_4_16 + middle_4_17 + middle_4_18 + pr_4_4_1 >= 0
xl_4_18 + middle_4_16 + middle_4_17 + middle_4_18 + pr_4_4_0 - pr_4_4_1 >= 0
- xl_4_16 + xl_4_19 - middle_4_16 - middle_4_18 + middle_4_19 + pr_4_4_1 >= -2
- xl_4_16 + xl_4_17 - xl_4_18 - xl_4_19 - middle_4_16 - middle_4_17 - middle_4_18 >= -5
- xl_4_16 - xl_4_17 - xl_4_18 - xl_4_19 - middle_4_16 + middle_4_17 - middle_4_18 >= -5
xl_4_16 + xl_4_17 - xl_4_18 - xl_4_19 - middle_4_16 - middle_4_17 + middle_4_18 >= -3
xl_4_16 - xl_4_17 - xl_4_18 - xl_4_19 - middle_4_16 + middle_4_17 + middle_4_18 >= -3
- xl_4_16 + xl_4_17 - xl_4_18 - xl_4_19 + middle_4_17 + middle_4_18 + pr_4_4_1 >= -2
xl_4_16 - xl_4_17 - xl_4_19 - middle_4_17 - middle_4_18 + middle_4_19 + pr_4_4_1 >= -3
- xl_4_17 - xl_4_18 - middle_4_16 - middle_4_17 - middle_4_19 >= -4
xl_4_16 + xl_4_17 - xl_4_18 - xl_4_19 - middle_4_16 + middle_4_17 - middle_4_18 >= -3
- xl_4_16 - xl_4_17 - xl_4_19 - middle_4_16 - middle_4_17 + middle_4_18 >= -4
middle_4_16 + xr_4_16 - xl_5_13 >= 0
middle_4_16 - xr_4_16 + xl_5_13 >= 0
-1 middle_4_16 + xr_4_16 + xl_5_13 >= 0
-1 middle_4_16 - xr_4_16 - xl_5_13 >= -2
middle_4_16 + xl_5_16 - xr_5_23 >= 0
middle_4_16 - xl_5_16 + xr_5_23 >= 0
-1 middle_4_16 + xl_5_16 + xr_5_23 >= 0
-1 middle_4_16 - xl_5_16 - xr_5_23 >= -2
middle_4_17 + xr_4_17 - xl_5_14 >= 0
middle_4_17 - xr_4_17 + xl_5_14 >= 0
-1 middle_4_17 + xr_4_17 + xl_5_14 >= 0
-1 middle_4_17 - xr_4_17 - xl_5_14 >= -2
middle_4_17 + xl_5_17 - xr_5_24 >= 0
middle_4_17 - xl_5_17 + xr_5_24 >= 0
-1 middle_4_17 + xl_5_17 + xr_5_24 >= 0
-1 middle_4_17 - xl_5_17 - xr_5_24 >= -2
middle_4_18 + xr_4_18 - xl_5_15 >= 0
middle_4_18 - xr_4_18 + xl_5_15 >= 0
-1 middle_4_18 + xr_4_18 + xl_5_15 >= 0
-1 middle_4_18 - xr_4_18 - xl_5_15 >= -2
middle_4_18 + xl_5_18 - xr_5_25 >= 0
middle_4_18 - xl_5_18 + xr_5_25 >= 0
-1 middle_4_18 + xl_5_18 + xr_5_25 >= 0
-1 middle_4_18 - xl_5_18 - xr_5_25 >= -2
middle_4_19 + xr_4_19 - xl_5_16 >= 0
middle_4_19 - xr_4_19 + xl_5_16 >= 0
-1 middle_4_19 + xr_4_19 + xl_5_16 >= 0
-1 middle_4_19 - xr_4_19 - xl_5_16 >= -2
middle_4_19 + xl_5_19 - xr_5_26 >= 0
middle_4_19 - xl_5_19 + xr_5_26 >= 0
-1 middle_4_19 + xl_5_19 + xr_5_26 >= 0
-1 middle_4_19 - xl_5_19 - xr_5_26 >= -2
- pr_4_5_0 - pr_4_5_1 >= -1
- xl_4_22 + middle_4_23 + pr_4_5_0 >= 0
- xl_4_22 + xl_4_23 - pr_4_5_1 >= -1
- middle_4_23 + pr_4_5_0 + pr_4_5_1 >= 0
xl_4_22 - xl_4_23 - middle_4_20 + pr_4_5_0 >= -1
xl_4_23 - middle_4_20 - middle_4_23 - pr_4_5_1 >= -2
- xl_4_22 - xl_4_23 - middle_4_23 + pr_4_5_1 >= -2
- xl_4_21 + xl_4_22 + middle_4_23 + pr_4_5_1 >= 0
xl_4_22 + middle_4_20 - pr_4_5_0 + pr_4_5_1 >= 0
- xl_4_22 - xl_4_23 + middle_4_20 - middle_4_21 - middle_4_22 >= -3
- xl_4_20 - xl_4_21 + xl_4_22 + xl_4_23 - middle_4_23 >= -2
xl_4_20 + xl_4_21 + xl_4_22 + xl_4_23 - middle_4_23 >= 0
- xl_4_20 + xl_4_22 - xl_4_23 - middle_4_20 - middle_4_23 >= -3
xl_4_21 - xl_4_22 - middle_4_20 + middle_4_21 - middle_4_23 >= -2
- xl_4_22 + middle_4_20 + middle_4_21 - middle_4_22 - middle_4_23 >= -2
- xl_4_23 + middle_4_20 - middle_4_21 + middle_4_22 - middle_4_23 >= -2
- xl_4_20 + xl_4_21 + xl_4_22 + xl_4_23 + middle_4_23 >= 0
xl_4_20 + xl_4_22 + xl_4_23 - middle_4_20 + middle_4_23 >= 0
xl_4_23 + middle_4_20 - middle_4_21 + middle_4_22 + middle_4_23 >= 0
xl_4_20 + xl_4_23 + middle_4_22 + middle_4_23 - pr_4_5_0 >= 0
xl_4_23 + middle_4_20 - middle_4_21 - middle_4_22 + pr_4_5_0 >= -1
xl_4_21 + xl_4_22 - xl_4_23 + middle_4_23 + pr_4_5_0 >= 0
middle_4_20 + middle_4_21 - middle_4_22 + middle_4_23 + pr_4_5_0 >= 0
xl_4_20 + xl_4_22 - xl_4_23 - middle_4_23 - pr_4_5_1 >= -2
- xl_4_22 + middle_4_20 + middle_4_21 + middle_4_22 + pr_4_5_1 >= 0
xl_4_22 + middle_4_20 + middle_4_21 + middle_4_22 + pr_4_5_0 - pr_4_5_1 >= 0
- xl_4_20 + xl_4_23 - middle_4_20 - middle_4_22 + middle_4_23 + pr_4_5_1 >= -2
- xl_4_20 + xl_4_21 - xl_4_22 - xl_4_23 - middle_4_20 - middle_4_21 - middle_4_22 >= -5
- xl_4_20 - xl_4_21 - xl_4_22 - xl_4_23 - middle_4_20 + middle_4_21 - middle_4_22 >= -5
xl_4_20 + xl_4_21 - xl_4_22 - xl_4_23 - middle_4_20 - middle_4_21 + middle_4_22 >= -3
xl_4_20 - xl_4_21 - xl_4_22 - xl_4_23 - middle_4_20 + middle_4_21 + middle_4_22 >= -3
- xl_4_20 + xl_4_21 - xl_4_22 - xl_4_23 + middle_4_21 + middle_4_22 + pr_4_5_1 >= -2
xl_4_20 - xl_4_21 - xl_4_23 - middle_4_21 - middle_4_22 + middle_4_23 + pr_4_5_1 >= -3
- xl_4_21 - xl_4_22 - middle_4_20 - middle_4_21 - middle_4_23 >= -4
xl_4_20 + xl_4_21 - xl_4_22 - xl_4_23 - middle_4_20 + middle_4_21 - middle_4_22 >= -3
- xl_4_20 - xl_4_21 - xl_4_23 - middle_4_20 - middle_4_21 + middle_4_22 >= -4
middle_4_20 + xr_4_20 - xl_5_17 >= 0
middle_4_20 - xr_4_20 + xl_5_17 >= 0
-1 middle_4_20 + xr_4_20 + xl_5_17 >= 0
-1 middle_4_20 - xr_4_20 - xl_5_17 >= -2
middle_4_20 + xl_5_20 - xr_5_27 >= 0
middle_4_20 - xl_5_20 + xr_5_27 >= 0
-1 middle_4_20 + xl_5_20 + xr_5_27 >= 0
-1 middle_4_20 - xl_5_20 - xr_5_27 >= -2
middle_4_21 + xr_4_21 - xl_5_18 >= 0
middle_4_21 - xr_4_21 + xl_5_18 >= 0
-1 middle_4_21 + xr_4_21 + xl_5_18 >= 0
-1 middle_4_21 - xr_4_21 - xl_5_18 >= -2
middle_4_21 + xl_5_21 - xr_5_28 >= 0
middle_4_21 - xl_5_21 + xr_5_28 >= 0
-1 middle_4_21 + xl_5_21 + xr_5_28 >= 0
-1 middle_4_21 - xl_5_21 - xr_5_28 >= -2
middle_4_22 + xr_4_22 - xl_5_19 >= 0
middle_4_22 - xr_4_22 + xl_5_19 >= 0
-1 middle_4_22 + xr_4_22 + xl_5_19 >= 0
-1 middle_4_22 - xr_4_22 - xl_5_19 >= -2
middle_4_22 + xl_5_22 - xr_5_29 >= 0
middle_4_22 - xl_5_22 + xr_5_29 >= 0
-1 middle_4_22 + xl_5_22 + xr_5_29 >= 0
-1 middle_4_22 - xl_5_22 - xr_5_29 >= -2
middle_4_23 + xr_4_23 - xl_5_20 >= 0
middle_4_23 - xr_4_23 + xl_5_20 >= 0
-1 middle_4_23 + xr_4_23 + xl_5_20 >= 0
-1 middle_4_23 - xr_4_23 - xl_5_20 >= -2
middle_4_23 + xl_5_23 - xr_5_30 >= 0
middle_4_23 - xl_5_23 + xr_5_30 >= 0
-1 middle_4_23 + xl_5_23 + xr_5_30 >= 0
-1 middle_4_23 - xl_5_23 - xr_5_30 >= -2
- pr_4_6_0 - pr_4_6_1 >= -1
- xl_4_26 + middle_4_27 + pr_4_6_0 >= 0
- xl_4_26 + xl_4_27 - pr_4_6_1 >= -1
- middle_4_27 + pr_4_6_0 + pr_4_6_1 >= 0
xl_4_26 - xl_4_27 - middle_4_24 + pr_4_6_0 >= -1
xl_4_27 - middle_4_24 - middle_4_27 - pr_4_6_1 >= -2
- xl_4_26 - xl_4_27 - middle_4_27 + pr_4_6_1 >= -2
- xl_4_25 + xl_4_26 + middle_4_27 + pr_4_6_1 >= 0
xl_4_26 + middle_4_24 - pr_4_6_0 + pr_4_6_1 >= 0
- xl_4_26 - xl_4_27 + middle_4_24 - middle_4_25 - middle_4_26 >= -3
- xl_4_24 - xl_4_25 + xl_4_26 + xl_4_27 - middle_4_27 >= -2
xl_4_24 + xl_4_25 + xl_4_26 + xl_4_27 - middle_4_27 >= 0
- xl_4_24 + xl_4_26 - xl_4_27 - middle_4_24 - middle_4_27 >= -3
xl_4_25 - xl_4_26 - middle_4_24 + middle_4_25 - middle_4_27 >= -2
- xl_4_26 + middle_4_24 + middle_4_25 - middle_4_26 - middle_4_27 >= -2
- xl_4_27 + middle_4_24 - middle_4_25 + middle_4_26 - middle_4_27 >= -2
- xl_4_24 + xl_4_25 + xl_4_26 + xl_4_27 + middle_4_27 >= 0
xl_4_24 + xl_4_26 + xl_4_27 - middle_4_24 + middle_4_27 >= 0
xl_4_27 + middle_4_24 - middle_4_25 + middle_4_26 + middle_4_27 >= 0
xl_4_24 + xl_4_27 + middle_4_26 + middle_4_27 - pr_4_6_0 >= 0
xl_4_27 + middle_4_24 - middle_4_25 - middle_4_26 + pr_4_6_0 >= -1
xl_4_25 + xl_4_26 - xl_4_27 + middle_4_27 + pr_4_6_0 >= 0
middle_4_24 + middle_4_25 - middle_4_26 + middle_4_27 + pr_4_6_0 >= 0
xl_4_24 + xl_4_26 - xl_4_27 - middle_4_27 - pr_4_6_1 >= -2
- xl_4_26 + middle_4_24 + middle_4_25 + middle_4_26 + pr_4_6_1 >= 0
xl_4_26 + middle_4_24 + middle_4_25 + middle_4_26 + pr_4_6_0 - pr_4_6_1 >= 0
- xl_4_24 + xl_4_27 - middle_4_24 - middle_4_26 + middle_4_27 + pr_4_6_1 >= -2
- xl_4_24 + xl_4_25 - xl_4_26 - xl_4_27 - middle_4_24 - middle_4_25 - middle_4_26 >= -5
- xl_4_24 - xl_4_25 - xl_4_26 - xl_4_27 - middle_4_24 + middle_4_25 - middle_4_26 >= -5
xl_4_24 + xl_4_25 - xl_4_26 - xl_4_27 - middle_4_24 - middle_4_25 + middle_4_26 >= -3
xl_4_24 - xl_4_25 - xl_4_26 - xl_4_27 - middle_4_24 + middle_4_25 + middle_4_26 >= -3
- xl_4_24 + xl_4_25 - xl_4_26 - xl_4_27 + middle_4_25 + middle_4_26 + pr_4_6_1 >= -2
xl_4_24 - xl_4_25 - xl_4_27 - middle_4_25 - middle_4_26 + middle_4_27 + pr_4_6_1 >= -3
- xl_4_25 - xl_4_26 - middle_4_24 - middle_4_25 - middle_4_27 >= -4
xl_4_24 + xl_4_25 - xl_4_26 - xl_4_27 - middle_4_24 + middle_4_25 - middle_4_26 >= -3
- xl_4_24 - xl_4_25 - xl_4_27 - middle_4_24 - middle_4_25 + middle_4_26 >= -4
middle_4_24 + xr_4_24 - xl_5_21 >= 0
middle_4_24 - xr_4_24 + xl_5_21 >= 0
-1 middle_4_24 + xr_4_24 + xl_5_21 >= 0
-1 middle_4_24 - xr_4_24 - xl_5_21 >= -2
middle_4_24 + xl_5_24 - xr_5_31 >= 0
middle_4_24 - xl_5_24 + xr_5_31 >= 0
-1 middle_4_24 + xl_5_24 + xr_5_31 >= 0
-1 middle_4_24 - xl_5_24 - xr_5_31 >= -2
middle_4_25 + xr_4_25 - xl_5_22 >= 0
middle_4_25 - xr_4_25 + xl_5_22 >= 0
-1 middle_4_25 + xr_4_25 + xl_5_22 >= 0
-1 middle_4_25 - xr_4_25 - xl_5_22 >= -2
middle_4_25 + xl_5_25 - xr_5_0 >= 0
middle_4_25 - xl_5_25 + xr_5_0 >= 0
-1 middle_4_25 + xl_5_25 + xr_5_0 >= 0
-1 middle_4_25 - xl_5_25 - xr_5_0 >= -2
middle_4_26 + xr_4_26 - xl_5_23 >= 0
middle_4_26 - xr_4_26 + xl_5_23 >= 0
-1 middle_4_26 + xr_4_26 + xl_5_23 >= 0
-1 middle_4_26 - xr_4_26 - xl_5_23 >= -2
middle_4_26 + xl_5_26 - xr_5_1 >= 0
middle_4_26 - xl_5_26 + xr_5_1 >= 0
-1 middle_4_26 + xl_5_26 + xr_5_1 >= 0
-1 middle_4_26 - xl_5_26 - xr_5_1 >= -2
middle_4_27 + xr_4_27 - xl_5_24 >= 0
middle_4_27 - xr_4_27 + xl_5_24 >= 0
-1 middle_4_27 + xr_4_27 + xl_5_24 >= 0
-1 middle_4_27 - xr_4_27 - xl_5_24 >= -2
middle_4_27 + xl_5_27 - xr_5_2 >= 0
middle_4_27 - xl_5_27 + xr_5_2 >= 0
-1 middle_4_27 + xl_5_27 + xr_5_2 >= 0
-1 middle_4_27 - xl_5_27 - xr_5_2 >= -2
- pr_4_7_0 - pr_4_7_1 >= -1
- xl_4_30 + middle_4_31 + pr_4_7_0 >= 0
- xl_4_30 + xl_4_31 - pr_4_7_1 >= -1
- middle_4_31 + pr_4_7_0 + pr_4_7_1 >= 0
xl_4_30 - xl_4_31 - middle_4_28 + pr_4_7_0 >= -1
xl_4_31 - middle_4_28 - middle_4_31 - pr_4_7_1 >= -2
- xl_4_30 - xl_4_31 - middle_4_31 + pr_4_7_1 >= -2
- xl_4_29 + xl_4_30 + middle_4_31 + pr_4_7_1 >= 0
xl_4_30 + middle_4_28 - pr_4_7_0 + pr_4_7_1 >= 0
- xl_4_30 - xl_4_31 + middle_4_28 - middle_4_29 - middle_4_30 >= -3
- xl_4_28 - xl_4_29 + xl_4_30 + xl_4_31 - middle_4_31 >= -2
xl_4_28 + xl_4_29 + xl_4_30 + xl_4_31 - middle_4_31 >= 0
- xl_4_28 + xl_4_30 - xl_4_31 - middle_4_28 - middle_4_31 >= -3
xl_4_29 - xl_4_30 - middle_4_28 + middle_4_29 - middle_4_31 >= -2
- xl_4_30 + middle_4_28 + middle_4_29 - middle_4_30 - middle_4_31 >= -2
- xl_4_31 + middle_4_28 - middle_4_29 + middle_4_30 - middle_4_31 >= -2
- xl_4_28 + xl_4_29 + xl_4_30 + xl_4_31 + middle_4_31 >= 0
xl_4_28 + xl_4_30 + xl_4_31 - middle_4_28 + middle_4_31 >= 0
xl_4_31 + middle_4_28 - middle_4_29 + middle_4_30 + middle_4_31 >= 0
xl_4_28 + xl_4_31 + middle_4_30 + middle_4_31 - pr_4_7_0 >= 0
xl_4_31 + middle_4_28 - middle_4_29 - middle_4_30 + pr_4_7_0 >= -1
xl_4_29 + xl_4_30 - xl_4_31 + middle_4_31 + pr_4_7_0 >= 0
middle_4_28 + middle_4_29 - middle_4_30 + middle_4_31 + pr_4_7_0 >= 0
xl_4_28 + xl_4_30 - xl_4_31 - middle_4_31 - pr_4_7_1 >= -2
- xl_4_30 + middle_4_28 + middle_4_29 + middle_4_30 + pr_4_7_1 >= 0
xl_4_30 + middle_4_28 + middle_4_29 + middle_4_30 + pr_4_7_0 - pr_4_7_1 >= 0
- xl_4_28 + xl_4_31 - middle_4_28 - middle_4_30 + middle_4_31 + pr_4_7_1 >= -2
- xl_4_28 + xl_4_29 - xl_4_30 - xl_4_31 - middle_4_28 - middle_4_29 - middle_4_30 >= -5
- xl_4_28 - xl_4_29 - xl_4_30 - xl_4_31 - middle_4_28 + middle_4_29 - middle_4_30 >= -5
xl_4_28 + xl_4_29 - xl_4_30 - xl_4_31 - middle_4_28 - middle_4_29 + middle_4_30 >= -3
xl_4_28 - xl_4_29 - xl_4_30 - xl_4_31 - middle_4_28 + middle_4_29 + middle_4_30 >= -3
- xl_4_28 + xl_4_29 - xl_4_30 - xl_4_31 + middle_4_29 + middle_4_30 + pr_4_7_1 >= -2
xl_4_28 - xl_4_29 - xl_4_31 - middle_4_29 - middle_4_30 + middle_4_31 + pr_4_7_1 >= -3
- xl_4_29 - xl_4_30 - middle_4_28 - middle_4_29 - middle_4_31 >= -4
xl_4_28 + xl_4_29 - xl_4_30 - xl_4_31 - middle_4_28 + middle_4_29 - middle_4_30 >= -3
- xl_4_28 - xl_4_29 - xl_4_31 - middle_4_28 - middle_4_29 + middle_4_30 >= -4
middle_4_28 + xr_4_28 - xl_5_25 >= 0
middle_4_28 - xr_4_28 + xl_5_25 >= 0
-1 middle_4_28 + xr_4_28 + xl_5_25 >= 0
-1 middle_4_28 - xr_4_28 - xl_5_25 >= -2
middle_4_28 + xl_5_28 - xr_5_3 >= 0
middle_4_28 - xl_5_28 + xr_5_3 >= 0
-1 middle_4_28 + xl_5_28 + xr_5_3 >= 0
-1 middle_4_28 - xl_5_28 - xr_5_3 >= -2
middle_4_29 + xr_4_29 - xl_5_26 >= 0
middle_4_29 - xr_4_29 + xl_5_26 >= 0
-1 middle_4_29 + xr_4_29 + xl_5_26 >= 0
-1 middle_4_29 - xr_4_29 - xl_5_26 >= -2
middle_4_29 + xl_5_29 - xr_5_4 >= 0
middle_4_29 - xl_5_29 + xr_5_4 >= 0
-1 middle_4_29 + xl_5_29 + xr_5_4 >= 0
-1 middle_4_29 - xl_5_29 - xr_5_4 >= -2
middle_4_30 + xr_4_30 - xl_5_27 >= 0
middle_4_30 - xr_4_30 + xl_5_27 >= 0
-1 middle_4_30 + xr_4_30 + xl_5_27 >= 0
-1 middle_4_30 - xr_4_30 - xl_5_27 >= -2
middle_4_30 + xl_5_30 - xr_5_5 >= 0
middle_4_30 - xl_5_30 + xr_5_5 >= 0
-1 middle_4_30 + xl_5_30 + xr_5_5 >= 0
-1 middle_4_30 - xl_5_30 - xr_5_5 >= -2
middle_4_31 + xr_4_31 - xl_5_28 >= 0
middle_4_31 - xr_4_31 + xl_5_28 >= 0
-1 middle_4_31 + xr_4_31 + xl_5_28 >= 0
-1 middle_4_31 - xr_4_31 - xl_5_28 >= -2
middle_4_31 + xl_5_31 - xr_5_6 >= 0
middle_4_31 - xl_5_31 + xr_5_6 >= 0
-1 middle_4_31 + xl_5_31 + xr_5_6 >= 0
-1 middle_4_31 - xl_5_31 - xr_5_6 >= -2
- pr_5_0_0 - pr_5_0_1 >= -1
- xl_5_2 + middle_5_3 + pr_5_0_0 >= 0
- xl_5_2 + xl_5_3 - pr_5_0_1 >= -1
- middle_5_3 + pr_5_0_0 + pr_5_0_1 >= 0
xl_5_2 - xl_5_3 - middle_5_0 + pr_5_0_0 >= -1
xl_5_3 - middle_5_0 - middle_5_3 - pr_5_0_1 >= -2
- xl_5_2 - xl_5_3 - middle_5_3 + pr_5_0_1 >= -2
- xl_5_1 + xl_5_2 + middle_5_3 + pr_5_0_1 >= 0
xl_5_2 + middle_5_0 - pr_5_0_0 + pr_5_0_1 >= 0
- xl_5_2 - xl_5_3 + middle_5_0 - middle_5_1 - middle_5_2 >= -3
- xl_5_0 - xl_5_1 + xl_5_2 + xl_5_3 - middle_5_3 >= -2
xl_5_0 + xl_5_1 + xl_5_2 + xl_5_3 - middle_5_3 >= 0
- xl_5_0 + xl_5_2 - xl_5_3 - middle_5_0 - middle_5_3 >= -3
xl_5_1 - xl_5_2 - middle_5_0 + middle_5_1 - middle_5_3 >= -2
- xl_5_2 + middle_5_0 + middle_5_1 - middle_5_2 - middle_5_3 >= -2
- xl_5_3 + middle_5_0 - middle_5_1 + middle_5_2 - middle_5_3 >= -2
- xl_5_0 + xl_5_1 + xl_5_2 + xl_5_3 + middle_5_3 >= 0
xl_5_0 + xl_5_2 + xl_5_3 - middle_5_0 + middle_5_3 >= 0
xl_5_3 + middle_5_0 - middle_5_1 + middle_5_2 + middle_5_3 >= 0
xl_5_0 + xl_5_3 + middle_5_2 + middle_5_3 - pr_5_0_0 >= 0
xl_5_3 + middle_5_0 - middle_5_1 - middle_5_2 + pr_5_0_0 >= -1
xl_5_1 + xl_5_2 - xl_5_3 + middle_5_3 + pr_5_0_0 >= 0
middle_5_0 + middle_5_1 - middle_5_2 + middle_5_3 + pr_5_0_0 >= 0
xl_5_0 + xl_5_2 - xl_5_3 - middle_5_3 - pr_5_0_1 >= -2
- xl_5_2 + middle_5_0 + middle_5_1 + middle_5_2 + pr_5_0_1 >= 0
xl_5_2 + middle_5_0 + middle_5_1 + middle_5_2 + pr_5_0_0 - pr_5_0_1 >= 0
- xl_5_0 + xl_5_3 - middle_5_0 - middle_5_2 + middle_5_3 + pr_5_0_1 >= -2
- xl_5_0 + xl_5_1 - xl_5_2 - xl_5_3 - middle_5_0 - middle_5_1 - middle_5_2 >= -5
- xl_5_0 - xl_5_1 - xl_5_2 - xl_5_3 - middle_5_0 + middle_5_1 - middle_5_2 >= -5
xl_5_0 + xl_5_1 - xl_5_2 - xl_5_3 - middle_5_0 - middle_5_1 + middle_5_2 >= -3
xl_5_0 - xl_5_1 - xl_5_2 - xl_5_3 - middle_5_0 + middle_5_1 + middle_5_2 >= -3
- xl_5_0 + xl_5_1 - xl_5_2 - xl_5_3 + middle_5_1 + middle_5_2 + pr_5_0_1 >= -2
xl_5_0 - xl_5_1 - xl_5_3 - middle_5_1 - middle_5_2 + middle_5_3 + pr_5_0_1 >= -3
- xl_5_1 - xl_5_2 - middle_5_0 - middle_5_1 - middle_5_3 >= -4
xl_5_0 + xl_5_1 - xl_5_2 - xl_5_3 - middle_5_0 + middle_5_1 - middle_5_2 >= -3
- xl_5_0 - xl_5_1 - xl_5_3 - middle_5_0 - middle_5_1 + middle_5_2 >= -4
middle_5_0 + xr_5_0 - xl_6_29 >= 0
middle_5_0 - xr_5_0 + xl_6_29 >= 0
-1 middle_5_0 + xr_5_0 + xl_6_29 >= 0
-1 middle_5_0 - xr_5_0 - xl_6_29 >= -2
middle_5_0 + xl_6_0 - xr_6_7 >= 0
middle_5_0 - xl_6_0 + xr_6_7 >= 0
-1 middle_5_0 + xl_6_0 + xr_6_7 >= 0
-1 middle_5_0 - xl_6_0 - xr_6_7 >= -2
middle_5_1 + xr_5_1 - xl_6_30 >= 0
middle_5_1 - xr_5_1 + xl_6_30 >= 0
-1 middle_5_1 + xr_5_1 + xl_6_30 >= 0
-1 middle_5_1 - xr_5_1 - xl_6_30 >= -2
middle_5_1 + xl_6_1 - xr_6_8 >= 0
middle_5_1 - xl_6_1 + xr_6_8 >= 0
-1 middle_5_1 + xl_6_1 + xr_6_8 >= 0
-1 middle_5_1 - xl_6_1 - xr_6_8 >= -2
middle_5_2 + xr_5_2 - xl_6_31 >= 0
middle_5_2 - xr_5_2 + xl_6_31 >= 0
-1 middle_5_2 + xr_5_2 + xl_6_31 >= 0
-1 middle_5_2 - xr_5_2 - xl_6_31 >= -2
middle_5_2 + xl_6_2 - xr_6_9 >= 0
middle_5_2 - xl_6_2 + xr_6_9 >= 0
-1 middle_5_2 + xl_6_2 + xr_6_9 >= 0
-1 middle_5_2 - xl_6_2 - xr_6_9 >= -2
middle_5_3 + xr_5_3 - xl_6_0 >= 0
middle_5_3 - xr_5_3 + xl_6_0 >= 0
-1 middle_5_3 + xr_5_3 + xl_6_0 >= 0
-1 middle_5_3 - xr_5_3 - xl_6_0 >= -2
middle_5_3 + xl_6_3 - xr_6_10 >= 0
middle_5_3 - xl_6_3 + xr_6_10 >= 0
-1 middle_5_3 + xl_6_3 + xr_6_10 >= 0
-1 middle_5_3 - xl_6_3 - xr_6_10 >= -2
- pr_5_1_0 - pr_5_1_1 >= -1
- xl_5_6 + middle_5_7 + pr_5_1_0 >= 0
- xl_5_6 + xl_5_7 - pr_5_1_1 >= -1
- middle_5_7 + pr_5_1_0 + pr_5_1_1 >= 0
xl_5_6 - xl_5_7 - middle_5_4 + pr_5_1_0 >= -1
xl_5_7 - middle_5_4 - middle_5_7 - pr_5_1_1 >= -2
- xl_5_6 - xl_5_7 - middle_5_7 + pr_5_1_1 >= -2
- xl_5_5 + xl_5_6 + middle_5_7 + pr_5_1_1 >= 0
xl_5_6 + middle_5_4 - pr_5_1_0 + pr_5_1_1 >= 0
- xl_5_6 - xl_5_7 + middle_5_4 - middle_5_5 - middle_5_6 >= -3
- xl_5_4 - xl_5_5 + xl_5_6 + xl_5_7 - middle_5_7 >= -2
xl_5_4 + xl_5_5 + xl_5_6 + xl_5_7 - middle_5_7 >= 0
- xl_5_4 + xl_5_6 - xl_5_7 - middle_5_4 - middle_5_7 >= -3
xl_5_5 - xl_5_6 - middle_5_4 + middle_5_5 - middle_5_7 >= -2
- xl_5_6 + middle_5_4 + middle_5_5 - middle_5_6 - middle_5_7 >= -2
- xl_5_7 + middle_5_4 - middle_5_5 + middle_5_6 - middle_5_7 >= -2
- xl_5_4 + xl_5_5 + xl_5_6 + xl_5_7 + middle_5_7 >= 0
xl_5_4 + xl_5_6 + xl_5_7 - middle_5_4 + middle_5_7 >= 0
xl_5_7 + middle_5_4 - middle_5_5 + middle_5_6 + middle_5_7 >= 0
xl_5_4 + xl_5_7 + middle_5_6 + middle_5_7 - pr_5_1_0 >= 0
xl_5_7 + middle_5_4 - middle_5_5 - middle_5_6 + pr_5_1_0 >= -1
xl_5_5 + xl_5_6 - xl_5_7 + middle_5_7 + pr_5_1_0 >= 0
middle_5_4 + middle_5_5 - middle_5_6 + middle_5_7 + pr_5_1_0 >= 0
xl_5_4 + xl_5_6 - xl_5_7 - middle_5_7 - pr_5_1_1 >= -2
- xl_5_6 + middle_5_4 + middle_5_5 + middle_5_6 + pr_5_1_1 >= 0
xl_5_6 + middle_5_4 + middle_5_5 + middle_5_6 + pr_5_1_0 - pr_5_1_1 >= 0
- xl_5_4 + xl_5_7 - middle_5_4 - middle_5_6 + middle_5_7 + pr_5_1_1 >= -2
- xl_5_4 + xl_5_5 - xl_5_6 - xl_5_7 - middle_5_4 - middle_5_5 - middle_5_6 >= -5
- xl_5_4 - xl_5_5 - xl_5_6 - xl_5_7 - middle_5_4 + middle_5_5 - middle_5_6 >= -5
xl_5_4 + xl_5_5 - xl_5_6 - xl_5_7 - middle_5_4 - middle_5_5 + middle_5_6 >= -3
xl_5_4 - xl_5_5 - xl_5_6 - xl_5_7 - middle_5_4 + middle_5_5 + middle_5_6 >= -3
- xl_5_4 + xl_5_5 - xl_5_6 - xl_5_7 + middle_5_5 + middle_5_6 + pr_5_1_1 >= -2
xl_5_4 - xl_5_5 - xl_5_7 - middle_5_5 - middle_5_6 + middle_5_7 + pr_5_1_1 >= -3
- xl_5_5 - xl_5_6 - middle_5_4 - middle_5_5 - middle_5_7 >= -4
xl_5_4 + xl_5_5 - xl_5_6 - xl_5_7 - middle_5_4 + middle_5_5 - middle_5_6 >= -3
- xl_5_4 - xl_5_5 - xl_5_7 - middle_5_4 - middle_5_5 + middle_5_6 >= -4
middle_5_4 + xr_5_4 - xl_6_1 >= 0
middle_5_4 - xr_5_4 + xl_6_1 >= 0
-1 middle_5_4 + xr_5_4 + xl_6_1 >= 0
-1 middle_5_4 - xr_5_4 - xl_6_1 >= -2
middle_5_4 + xl_6_4 - xr_6_11 >= 0
middle_5_4 - xl_6_4 + xr_6_11 >= 0
-1 middle_5_4 + xl_6_4 + xr_6_11 >= 0
-1 middle_5_4 - xl_6_4 - xr_6_11 >= -2
middle_5_5 + xr_5_5 - xl_6_2 >= 0
middle_5_5 - xr_5_5 + xl_6_2 >= 0
-1 middle_5_5 + xr_5_5 + xl_6_2 >= 0
-1 middle_5_5 - xr_5_5 - xl_6_2 >= -2
middle_5_5 + xl_6_5 - xr_6_12 >= 0
middle_5_5 - xl_6_5 + xr_6_12 >= 0
-1 middle_5_5 + xl_6_5 + xr_6_12 >= 0
-1 middle_5_5 - xl_6_5 - xr_6_12 >= -2
middle_5_6 + xr_5_6 - xl_6_3 >= 0
middle_5_6 - xr_5_6 + xl_6_3 >= 0
-1 middle_5_6 + xr_5_6 + xl_6_3 >= 0
-1 middle_5_6 - xr_5_6 - xl_6_3 >= -2
middle_5_6 + xl_6_6 - xr_6_13 >= 0
middle_5_6 - xl_6_6 + xr_6_13 >= 0
-1 middle_5_6 + xl_6_6 + xr_6_13 >= 0
-1 middle_5_6 - xl_6_6 - xr_6_13 >= -2
middle_5_7 + xr_5_7 - xl_6_4 >= 0
middle_5_7 - xr_5_7 + xl_6_4 >= 0
-1 middle_5_7 + xr_5_7 + xl_6_4 >= 0
-1 middle_5_7 - xr_5_7 - xl_6_4 >= -2
middle_5_7 + xl_6_7 - xr_6_14 >= 0
middle_5_7 - xl_6_7 + xr_6_14 >= 0
-1 middle_5_7 + xl_6_7 + xr_6_14 >= 0
-1 middle_5_7 - xl_6_7 - xr_6_14 >= -2
- pr_5_2_0 - pr_5_2_1 >= -1
- xl_5_10 + middle_5_11 + pr_5_2_0 >= 0
- xl_5_10 + xl_5_11 - pr_5_2_1 >= -1
- middle_5_11 + pr_5_2_0 + pr_5_2_1 >= 0
xl_5_10 - xl_5_11 - middle_5_8 + pr_5_2_0 >= -1
xl_5_11 - middle_5_8 - middle_5_11 - pr_5_2_1 >= -2
- xl_5_10 - xl_5_11 - middle_5_11 + pr_5_2_1 >= -2
- xl_5_9 + xl_5_10 + middle_5_11 + pr_5_2_1 >= 0
xl_5_10 + middle_5_8 - pr_5_2_0 + pr_5_2_1 >= 0
- xl_5_10 - xl_5_11 + middle_5_8 - middle_5_9 - middle_5_10 >= -3
- xl_5_8 - xl_5_9 + xl_5_10 + xl_5_11 - middle_5_11 >= -2
xl_5_8 + xl_5_9 + xl_5_10 + xl_5_11 - middle_5_11 >= 0
- xl_5_8 + xl_5_10 - xl_5_11 - middle_5_8 - middle_5_11 >= -3
xl_5_9 - xl_5_10 - middle_5_8 + middle_5_9 - middle_5_11 >= -2
- xl_5_10 + middle_5_8 + middle_5_9 - middle_5_10 - middle_5_11 >= -2
- xl_5_11 + middle_5_8 - middle_5_9 + middle_5_10 - middle_5_11 >= -2
- xl_5_8 + xl_5_9 + xl_5_10 + xl_5_11 + middle_5_11 >= 0
xl_5_8 + xl_5_10 + xl_5_11 - middle_5_8 + middle_5_11 >= 0
xl_5_11 + middle_5_8 - middle_5_9 + middle_5_10 + middle_5_11 >= 0
xl_5_8 + xl_5_11 + middle_5_10 + middle_5_11 - pr_5_2_0 >= 0
xl_5_11 + middle_5_8 - middle_5_9 - middle_5_10 + pr_5_2_0 >= -1
xl_5_9 + xl_5_10 - xl_5_11 + middle_5_11 + pr_5_2_0 >= 0
middle_5_8 + middle_5_9 - middle_5_10 + middle_5_11 + pr_5_2_0 >= 0
xl_5_8 + xl_5_10 - xl_5_11 - middle_5_11 - pr_5_2_1 >= -2
- xl_5_10 + middle_5_8 + middle_5_9 + middle_5_10 + pr_5_2_1 >= 0
xl_5_10 + middle_5_8 + middle_5_9 + middle_5_10 + pr_5_2_0 - pr_5_2_1 >= 0
- xl_5_8 + xl_5_11 - middle_5_8 - middle_5_10 + middle_5_11 + pr_5_2_1 >= -2
- xl_5_8 + xl_5_9 - xl_5_10 - xl_5_11 - middle_5_8 - middle_5_9 - middle_5_10 >= -5
- xl_5_8 - xl_5_9 - xl_5_10 - xl_5_11 - middle_5_8 + middle_5_9 - middle_5_10 >= -5
xl_5_8 + xl_5_9 - xl_5_10 - xl_5_11 - middle_5_8 - middle_5_9 + middle_5_10 >= -3
xl_5_8 - xl_5_9 - xl_5_10 - xl_5_11 - middle_5_8 + middle_5_9 + middle_5_10 >= -3
- xl_5_8 + xl_5_9 - xl_5_10 - xl_5_11 + middle_5_9 + middle_5_10 + pr_5_2_1 >= -2
xl_5_8 - xl_5_9 - xl_5_11 - middle_5_9 - middle_5_10 + middle_5_11 + pr_5_2_1 >= -3
- xl_5_9 - xl_5_10 - middle_5_8 - middle_5_9 - middle_5_11 >= -4
xl_5_8 + xl_5_9 - xl_5_10 - xl_5_11 - middle_5_8 + middle_5_9 - middle_5_10 >= -3
- xl_5_8 - xl_5_9 - xl_5_11 - middle_5_8 - middle_5_9 + middle_5_10 >= -4
middle_5_8 + xr_5_8 - xl_6_5 >= 0
middle_5_8 - xr_5_8 + xl_6_5 >= 0
-1 middle_5_8 + xr_5_8 + xl_6_5 >= 0
-1 middle_5_8 - xr_5_8 - xl_6_5 >= -2
middle_5_8 + xl_6_8 - xr_6_15 >= 0
middle_5_8 - xl_6_8 + xr_6_15 >= 0
-1 middle_5_8 + xl_6_8 + xr_6_15 >= 0
-1 middle_5_8 - xl_6_8 - xr_6_15 >= -2
middle_5_9 + xr_5_9 - xl_6_6 >= 0
middle_5_9 - xr_5_9 + xl_6_6 >= 0
-1 middle_5_9 + xr_5_9 + xl_6_6 >= 0
-1 middle_5_9 - xr_5_9 - xl_6_6 >= -2
middle_5_9 + xl_6_9 - xr_6_16 >= 0
middle_5_9 - xl_6_9 + xr_6_16 >= 0
-1 middle_5_9 + xl_6_9 + xr_6_16 >= 0
-1 middle_5_9 - xl_6_9 - xr_6_16 >= -2
middle_5_10 + xr_5_10 - xl_6_7 >= 0
middle_5_10 - xr_5_10 + xl_6_7 >= 0
-1 middle_5_10 + xr_5_10 + xl_6_7 >= 0
-1 middle_5_10 - xr_5_10 - xl_6_7 >= -2
middle_5_10 + xl_6_10 - xr_6_17 >= 0
middle_5_10 - xl_6_10 + xr_6_17 >= 0
-1 middle_5_10 + xl_6_10 + xr_6_17 >= 0
-1 middle_5_10 - xl_6_10 - xr_6_17 >= -2
middle_5_11 + xr_5_11 - xl_6_8 >= 0
middle_5_11 - xr_5_11 + xl_6_8 >= 0
-1 middle_5_11 + xr_5_11 + xl_6_8 >= 0
-1 middle_5_11 - xr_5_11 - xl_6_8 >= -2
middle_5_11 + xl_6_11 - xr_6_18 >= 0
middle_5_11 - xl_6_11 + xr_6_18 >= 0
-1 middle_5_11 + xl_6_11 + xr_6_18 >= 0
-1 middle_5_11 - xl_6_11 - xr_6_18 >= -2
- pr_5_3_0 - pr_5_3_1 >= -1
- xl_5_14 + middle_5_15 + pr_5_3_0 >= 0
- xl_5_14 + xl_5_15 - pr_5_3_1 >= -1
- middle_5_15 + pr_5_3_0 + pr_5_3_1 >= 0
xl_5_14 - xl_5_15 - middle_5_12 + pr_5_3_0 >= -1
xl_5_15 - middle_5_12 - middle_5_15 - pr_5_3_1 >= -2
- xl_5_14 - xl_5_15 - middle_5_15 + pr_5_3_1 >= -2
- xl_5_13 + xl_5_14 + middle_5_15 + pr_5_3_1 >= 0
xl_5_14 + middle_5_12 - pr_5_3_0 + pr_5_3_1 >= 0
- xl_5_14 - xl_5_15 + middle_5_12 - middle_5_13 - middle_5_14 >= -3
- xl_5_12 - xl_5_13 + xl_5_14 + xl_5_15 - middle_5_15 >= -2
xl_5_12 + xl_5_13 + xl_5_14 + xl_5_15 - middle_5_15 >= 0
- xl_5_12 + xl_5_14 - xl_5_15 - middle_5_12 - middle_5_15 >= -3
xl_5_13 - xl_5_14 - middle_5_12 + middle_5_13 - middle_5_15 >= -2
- xl_5_14 + middle_5_12 + middle_5_13 - middle_5_14 - middle_5_15 >= -2
- xl_5_15 + middle_5_12 - middle_5_13 + middle_5_14 - middle_5_15 >= -2
- xl_5_12 + xl_5_13 + xl_5_14 + xl_5_15 + middle_5_15 >= 0
xl_5_12 + xl_5_14 + xl_5_15 - middle_5_12 + middle_5_15 >= 0
xl_5_15 + middle_5_12 - middle_5_13 + middle_5_14 + middle_5_15 >= 0
xl_5_12 + xl_5_15 + middle_5_14 + middle_5_15 - pr_5_3_0 >= 0
xl_5_15 + middle_5_12 - middle_5_13 - middle_5_14 + pr_5_3_0 >= -1
xl_5_13 + xl_5_14 - xl_5_15 + middle_5_15 + pr_5_3_0 >= 0
middle_5_12 + middle_5_13 - middle_5_14 + middle_5_15 + pr_5_3_0 >= 0
xl_5_12 + xl_5_14 - xl_5_15 - middle_5_15 - pr_5_3_1 >= -2
- xl_5_14 + middle_5_12 + middle_5_13 + middle_5_14 + pr_5_3_1 >= 0
xl_5_14 + middle_5_12 + middle_5_13 + middle_5_14 + pr_5_3_0 - pr_5_3_1 >= 0
- xl_5_12 + xl_5_15 - middle_5_12 - middle_5_14 + middle_5_15 + pr_5_3_1 >= -2
- xl_5_12 + xl_5_13 - xl_5_14 - xl_5_15 - middle_5_12 - middle_5_13 - middle_5_14 >= -5
- xl_5_12 - xl_5_13 - xl_5_14 - xl_5_15 - middle_5_12 + middle_5_13 - middle_5_14 >= -5
xl_5_12 + xl_5_13 - xl_5_14 - xl_5_15 - middle_5_12 - middle_5_13 + middle_5_14 >= -3
xl_5_12 - xl_5_13 - xl_5_14 - xl_5_15 - middle_5_12 + middle_5_13 + middle_5_14 >= -3
- xl_5_12 + xl_5_13 - xl_5_14 - xl_5_15 + middle_5_13 + middle_5_14 + pr_5_3_1 >= -2
xl_5_12 - xl_5_13 - xl_5_15 - middle_5_13 - middle_5_14 + middle_5_15 + pr_5_3_1 >= -3
- xl_5_13 - xl_5_14 - middle_5_12 - middle_5_13 - middle_5_15 >= -4
xl_5_12 + xl_5_13 - xl_5_14 - xl_5_15 - middle_5_12 + middle_5_13 - middle_5_14 >= -3
- xl_5_12 - xl_5_13 - xl_5_15 - middle_5_12 - middle_5_13 + middle_5_14 >= -4
middle_5_12 + xr_5_12 - xl_6_9 >= 0
middle_5_12 - xr_5_12 + xl_6_9 >= 0
-1 middle_5_12 + xr_5_12 + xl_6_9 >= 0
-1 middle_5_12 - xr_5_12 - xl_6_9 >= -2
middle_5_12 + xl_6_12 - xr_6_19 >= 0
middle_5_12 - xl_6_12 + xr_6_19 >= 0
-1 middle_5_12 + xl_6_12 + xr_6_19 >= 0
-1 middle_5_12 - xl_6_12 - xr_6_19 >= -2
middle_5_13 + xr_5_13 - xl_6_10 >= 0
middle_5_13 - xr_5_13 + xl_6_10 >= 0
-1 middle_5_13 + xr_5_13 + xl_6_10 >= 0
-1 middle_5_13 - xr_5_13 - xl_6_10 >= -2
middle_5_13 + xl_6_13 - xr_6_20 >= 0
middle_5_13 - xl_6_13 + xr_6_20 >= 0
-1 middle_5_13 + xl_6_13 + xr_6_20 >= 0
-1 middle_5_13 - xl_6_13 - xr_6_20 >= -2
middle_5_14 + xr_5_14 - xl_6_11 >= 0
middle_5_14 - xr_5_14 + xl_6_11 >= 0
-1 middle_5_14 + xr_5_14 + xl_6_11 >= 0
-1 middle_5_14 - xr_5_14 - xl_6_11 >= -2
middle_5_14 + xl_6_14 - xr_6_21 >= 0
middle_5_14 - xl_6_14 + xr_6_21 >= 0
-1 middle_5_14 + xl_6_14 + xr_6_21 >= 0
-1 middle_5_14 - xl_6_14 - xr_6_21 >= -2
middle_5_15 + xr_5_15 - xl_6_12 >= 0
middle_5_15 - xr_5_15 + xl_6_12 >= 0
-1 middle_5_15 + xr_5_15 + xl_6_12 >= 0
-1 middle_5_15 - xr_5_15 - xl_6_12 >= -2
middle_5_15 + xl_6_15 - xr_6_22 >= 0
middle_5_15 - xl_6_15 + xr_6_22 >= 0
-1 middle_5_15 + xl_6_15 + xr_6_22 >= 0
-1 middle_5_15 - xl_6_15 - xr_6_22 >= -2
- pr_5_4_0 - pr_5_4_1 >= -1
- xl_5_18 + middle_5_19 + pr_5_4_0 >= 0
- xl_5_18 + xl_5_19 - pr_5_4_1 >= -1
- middle_5_19 + pr_5_4_0 + pr_5_4_1 >= 0
xl_5_18 - xl_5_19 - middle_5_16 + pr_5_4_0 >= -1
xl_5_19 - middle_5_16 - middle_5_19 - pr_5_4_1 >= -2
- xl_5_18 - xl_5_19 - middle_5_19 + pr_5_4_1 >= -2
- xl_5_17 + xl_5_18 + middle_5_19 + pr_5_4_1 >= 0
xl_5_18 + middle_5_16 - pr_5_4_0 + pr_5_4_1 >= 0
- xl_5_18 - xl_5_19 + middle_5_16 - middle_5_17 - middle_5_18 >= -3
- xl_5_16 - xl_5_17 + xl_5_18 + xl_5_19 - middle_5_19 >= -2
xl_5_16 + xl_5_17 + xl_5_18 + xl_5_19 - middle_5_19 >= 0
- xl_5_16 + xl_5_18 - xl_5_19 - middle_5_16 - middle_5_19 >= -3
xl_5_17 - xl_5_18 - middle_5_16 + middle_5_17 - middle_5_19 >= -2
- xl_5_18 + middle_5_16 + middle_5_17 - middle_5_18 - middle_5_19 >= -2
- xl_5_19 + middle_5_16 - middle_5_17 + middle_5_18 - middle_5_19 >= -2
- xl_5_16 + xl_5_17 + xl_5_18 + xl_5_19 + middle_5_19 >= 0
xl_5_16 + xl_5_18 + xl_5_19 - middle_5_16 + middle_5_19 >= 0
xl_5_19 + middle_5_16 - middle_5_17 + middle_5_18 + middle_5_19 >= 0
xl_5_16 + xl_5_19 + middle_5_18 + middle_5_19 - pr_5_4_0 >= 0
xl_5_19 + middle_5_16 - middle_5_17 - middle_5_18 + pr_5_4_0 >= -1
xl_5_17 + xl_5_18 - xl_5_19 + middle_5_19 + pr_5_4_0 >= 0
middle_5_16 + middle_5_17 - middle_5_18 + middle_5_19 + pr_5_4_0 >= 0
xl_5_16 + xl_5_18 - xl_5_19 - middle_5_19 - pr_5_4_1 >= -2
- xl_5_18 + middle_5_16 + middle_5_17 + middle_5_18 + pr_5_4_1 >= 0
xl_5_18 + middle_5_16 + middle_5_17 + middle_5_18 + pr_5_4_0 - pr_5_4_1 >= 0
- xl_5_16 + xl_5_19 - middle_5_16 - middle_5_18 + middle_5_19 + pr_5_4_1 >= -2
- xl_5_16 + xl_5_17 - xl_5_18 - xl_5_19 - middle_5_16 - middle_5_17 - middle_5_18 >= -5
- xl_5_16 - xl_5_17 - xl_5_18 - xl_5_19 - middle_5_16 + middle_5_17 - middle_5_18 >= -5
xl_5_16 + xl_5_17 - xl_5_18 - xl_5_19 - middle_5_16 - middle_5_17 + middle_5_18 >= -3
xl_5_16 - xl_5_17 - xl_5_18 - xl_5_19 - middle_5_16 + middle_5_17 + middle_5_18 >= -3
- xl_5_16 + xl_5_17 - xl_5_18 - xl_5_19 + middle_5_17 + middle_5_18 + pr_5_4_1 >= -2
xl_5_16 - xl_5_17 - xl_5_19 - middle_5_17 - middle_5_18 + middle_5_19 + pr_5_4_1 >= -3
- xl_5_17 - xl_5_18 - middle_5_16 - middle_5_17 - middle_5_19 >= -4
xl_5_16 + xl_5_17 - xl_5_18 - xl_5_19 - middle_5_16 + middle_5_17 - middle_5_18 >= -3
- xl_5_16 - xl_5_17 - xl_5_19 - middle_5_16 - middle_5_17 + middle_5_18 >= -4
middle_5_16 + xr_5_16 - xl_6_13 >= 0
middle_5_16 - xr_5_16 + xl_6_13 >= 0
-1 middle_5_16 + xr_5_16 + xl_6_13 >= 0
-1 middle_5_16 - xr_5_16 - xl_6_13 >= -2
middle_5_16 + xl_6_16 - xr_6_23 >= 0
middle_5_16 - xl_6_16 + xr_6_23 >= 0
-1 middle_5_16 + xl_6_16 + xr_6_23 >= 0
-1 middle_5_16 - xl_6_16 - xr_6_23 >= -2
middle_5_17 + xr_5_17 - xl_6_14 >= 0
middle_5_17 - xr_5_17 + xl_6_14 >= 0
-1 middle_5_17 + xr_5_17 + xl_6_14 >= 0
-1 middle_5_17 - xr_5_17 - xl_6_14 >= -2
middle_5_17 + xl_6_17 - xr_6_24 >= 0
middle_5_17 - xl_6_17 + xr_6_24 >= 0
-1 middle_5_17 + xl_6_17 + xr_6_24 >= 0
-1 middle_5_17 - xl_6_17 - xr_6_24 >= -2
middle_5_18 + xr_5_18 - xl_6_15 >= 0
middle_5_18 - xr_5_18 + xl_6_15 >= 0
-1 middle_5_18 + xr_5_18 + xl_6_15 >= 0
-1 middle_5_18 - xr_5_18 - xl_6_15 >= -2
middle_5_18 + xl_6_18 - xr_6_25 >= 0
middle_5_18 - xl_6_18 + xr_6_25 >= 0
-1 middle_5_18 + xl_6_18 + xr_6_25 >= 0
-1 middle_5_18 - xl_6_18 - xr_6_25 >= -2
middle_5_19 + xr_5_19 - xl_6_16 >= 0
middle_5_19 - xr_5_19 + xl_6_16 >= 0
-1 middle_5_19 + xr_5_19 + xl_6_16 >= 0
-1 middle_5_19 - xr_5_19 - xl_6_16 >= -2
middle_5_19 + xl_6_19 - xr_6_26 >= 0
middle_5_19 - xl_6_19 + xr_6_26 >= 0
-1 middle_5_19 + xl_6_19 + xr_6_26 >= 0
-1 middle_5_19 - xl_6_19 - xr_6_26 >= -2
- pr_5_5_0 - pr_5_5_1 >= -1
- xl_5_22 + middle_5_23 + pr_5_5_0 >= 0
- xl_5_22 + xl_5_23 - pr_5_5_1 >= -1
- middle_5_23 + pr_5_5_0 + pr_5_5_1 >= 0
xl_5_22 - xl_5_23 - middle_5_20 + pr_5_5_0 >= -1
xl_5_23 - middle_5_20 - middle_5_23 - pr_5_5_1 >= -2
- xl_5_22 - xl_5_23 - middle_5_23 + pr_5_5_1 >= -2
- xl_5_21 + xl_5_22 + middle_5_23 + pr_5_5_1 >= 0
xl_5_22 + middle_5_20 - pr_5_5_0 + pr_5_5_1 >= 0
- xl_5_22 - xl_5_23 + middle_5_20 - middle_5_21 - middle_5_22 >= -3
- xl_5_20 - xl_5_21 + xl_5_22 + xl_5_23 - middle_5_23 >= -2
xl_5_20 + xl_5_21 + xl_5_22 + xl_5_23 - middle_5_23 >= 0
- xl_5_20 + xl_5_22 - xl_5_23 - middle_5_20 - middle_5_23 >= -3
xl_5_21 - xl_5_22 - middle_5_20 + middle_5_21 - middle_5_23 >= -2
- xl_5_22 + middle_5_20 + middle_5_21 - middle_5_22 - middle_5_23 >= -2
- xl_5_23 + middle_5_20 - middle_5_21 + middle_5_22 - middle_5_23 >= -2
- xl_5_20 + xl_5_21 + xl_5_22 + xl_5_23 + middle_5_23 >= 0
xl_5_20 + xl_5_22 + xl_5_23 - middle_5_20 + middle_5_23 >= 0
xl_5_23 + middle_5_20 - middle_5_21 + middle_5_22 + middle_5_23 >= 0
xl_5_20 + xl_5_23 + middle_5_22 + middle_5_23 - pr_5_5_0 >= 0
xl_5_23 + middle_5_20 - middle_5_21 - middle_5_22 + pr_5_5_0 >= -1
xl_5_21 + xl_5_22 - xl_5_23 + middle_5_23 + pr_5_5_0 >= 0
middle_5_20 + middle_5_21 - middle_5_22 + middle_5_23 + pr_5_5_0 >= 0
xl_5_20 + xl_5_22 - xl_5_23 - middle_5_23 - pr_5_5_1 >= -2
- xl_5_22 + middle_5_20 + middle_5_21 + middle_5_22 + pr_5_5_1 >= 0
xl_5_22 + middle_5_20 + middle_5_21 + middle_5_22 + pr_5_5_0 - pr_5_5_1 >= 0
- xl_5_20 + xl_5_23 - middle_5_20 - middle_5_22 + middle_5_23 + pr_5_5_1 >= -2
- xl_5_20 + xl_5_21 - xl_5_22 - xl_5_23 - middle_5_20 - middle_5_21 - middle_5_22 >= -5
- xl_5_20 - xl_5_21 - xl_5_22 - xl_5_23 - middle_5_20 + middle_5_21 - middle_5_22 >= -5
xl_5_20 + xl_5_21 - xl_5_22 - xl_5_23 - middle_5_20 - middle_5_21 + middle_5_22 >= -3
xl_5_20 - xl_5_21 - xl_5_22 - xl_5_23 - middle_5_20 + middle_5_21 + middle_5_22 >= -3
- xl_5_20 + xl_5_21 - xl_5_22 - xl_5_23 + middle_5_21 + middle_5_22 + pr_5_5_1 >= -2
xl_5_20 - xl_5_21 - xl_5_23 - middle_5_21 - middle_5_22 + middle_5_23 + pr_5_5_1 >= -3
- xl_5_21 - xl_5_22 - middle_5_20 - middle_5_21 - middle_5_23 >= -4
xl_5_20 + xl_5_21 - xl_5_22 - xl_5_23 - middle_5_20 + middle_5_21 - middle_5_22 >= -3
- xl_5_20 - xl_5_21 - xl_5_23 - middle_5_20 - middle_5_21 + middle_5_22 >= -4
middle_5_20 + xr_5_20 - xl_6_17 >= 0
middle_5_20 - xr_5_20 + xl_6_17 >= 0
-1 middle_5_20 + xr_5_20 + xl_6_17 >= 0
-1 middle_5_20 - xr_5_20 - xl_6_17 >= -2
middle_5_20 + xl_6_20 - xr_6_27 >= 0
middle_5_20 - xl_6_20 + xr_6_27 >= 0
-1 middle_5_20 + xl_6_20 + xr_6_27 >= 0
-1 middle_5_20 - xl_6_20 - xr_6_27 >= -2
middle_5_21 + xr_5_21 - xl_6_18 >= 0
middle_5_21 - xr_5_21 + xl_6_18 >= 0
-1 middle_5_21 + xr_5_21 + xl_6_18 >= 0
-1 middle_5_21 - xr_5_21 - xl_6_18 >= -2
middle_5_21 + xl_6_21 - xr_6_28 >= 0
middle_5_21 - xl_6_21 + xr_6_28 >= 0
-1 middle_5_21 + xl_6_21 + xr_6_28 >= 0
-1 middle_5_21 - xl_6_21 - xr_6_28 >= -2
middle_5_22 + xr_5_22 - xl_6_19 >= 0
middle_5_22 - xr_5_22 + xl_6_19 >= 0
-1 middle_5_22 + xr_5_22 + xl_6_19 >= 0
-1 middle_5_22 - xr_5_22 - xl_6_19 >= -2
middle_5_22 + xl_6_22 - xr_6_29 >= 0
middle_5_22 - xl_6_22 + xr_6_29 >= 0
-1 middle_5_22 + xl_6_22 + xr_6_29 >= 0
-1 middle_5_22 - xl_6_22 - xr_6_29 >= -2
middle_5_23 + xr_5_23 - xl_6_20 >= 0
middle_5_23 - xr_5_23 + xl_6_20 >= 0
-1 middle_5_23 + xr_5_23 + xl_6_20 >= 0
-1 middle_5_23 - xr_5_23 - xl_6_20 >= -2
middle_5_23 + xl_6_23 - xr_6_30 >= 0
middle_5_23 - xl_6_23 + xr_6_30 >= 0
-1 middle_5_23 + xl_6_23 + xr_6_30 >= 0
-1 middle_5_23 - xl_6_23 - xr_6_30 >= -2
- pr_5_6_0 - pr_5_6_1 >= -1
- xl_5_26 + middle_5_27 + pr_5_6_0 >= 0
- xl_5_26 + xl_5_27 - pr_5_6_1 >= -1
- middle_5_27 + pr_5_6_0 + pr_5_6_1 >= 0
xl_5_26 - xl_5_27 - middle_5_24 + pr_5_6_0 >= -1
xl_5_27 - middle_5_24 - middle_5_27 - pr_5_6_1 >= -2
- xl_5_26 - xl_5_27 - middle_5_27 + pr_5_6_1 >= -2
- xl_5_25 + xl_5_26 + middle_5_27 + pr_5_6_1 >= 0
xl_5_26 + middle_5_24 - pr_5_6_0 + pr_5_6_1 >= 0
- xl_5_26 - xl_5_27 + middle_5_24 - middle_5_25 - middle_5_26 >= -3
- xl_5_24 - xl_5_25 + xl_5_26 + xl_5_27 - middle_5_27 >= -2
xl_5_24 + xl_5_25 + xl_5_26 + xl_5_27 - middle_5_27 >= 0
- xl_5_24 + xl_5_26 - xl_5_27 - middle_5_24 - middle_5_27 >= -3
xl_5_25 - xl_5_26 - middle_5_24 + middle_5_25 - middle_5_27 >= -2
- xl_5_26 + middle_5_24 + middle_5_25 - middle_5_26 - middle_5_27 >= -2
- xl_5_27 + middle_5_24 - middle_5_25 + middle_5_26 - middle_5_27 >= -2
- xl_5_24 + xl_5_25 + xl_5_26 + xl_5_27 + middle_5_27 >= 0
xl_5_24 + xl_5_26 + xl_5_27 - middle_5_24 + middle_5_27 >= 0
xl_5_27 + middle_5_24 - middle_5_25 + middle_5_26 + middle_5_27 >= 0
xl_5_24 + xl_5_27 + middle_5_26 + middle_5_27 - pr_5_6_0 >= 0
xl_5_27 + middle_5_24 - middle_5_25 - middle_5_26 + pr_5_6_0 >= -1
xl_5_25 + xl_5_26 - xl_5_27 + middle_5_27 + pr_5_6_0 >= 0
middle_5_24 + middle_5_25 - middle_5_26 + middle_5_27 + pr_5_6_0 >= 0
xl_5_24 + xl_5_26 - xl_5_27 - middle_5_27 - pr_5_6_1 >= -2
- xl_5_26 + middle_5_24 + middle_5_25 + middle_5_26 + pr_5_6_1 >= 0
xl_5_26 + middle_5_24 + middle_5_25 + middle_5_26 + pr_5_6_0 - pr_5_6_1 >= 0
- xl_5_24 + xl_5_27 - middle_5_24 - middle_5_26 + middle_5_27 + pr_5_6_1 >= -2
- xl_5_24 + xl_5_25 - xl_5_26 - xl_5_27 - middle_5_24 - middle_5_25 - middle_5_26 >= -5
- xl_5_24 - xl_5_25 - xl_5_26 - xl_5_27 - middle_5_24 + middle_5_25 - middle_5_26 >= -5
xl_5_24 + xl_5_25 - xl_5_26 - xl_5_27 - middle_5_24 - middle_5_25 + middle_5_26 >= -3
xl_5_24 - xl_5_25 - xl_5_26 - xl_5_27 - middle_5_24 + middle_5_25 + middle_5_26 >= -3
- xl_5_24 + xl_5_25 - xl_5_26 - xl_5_27 + middle_5_25 + middle_5_26 + pr_5_6_1 >= -2
xl_5_24 - xl_5_25 - xl_5_27 - middle_5_25 - middle_5_26 + middle_5_27 + pr_5_6_1 >= -3
- xl_5_25 - xl_5_26 - middle_5_24 - middle_5_25 - middle_5_27 >= -4
xl_5_24 + xl_5_25 - xl_5_26 - xl_5_27 - middle_5_24 + middle_5_25 - middle_5_26 >= -3
- xl_5_24 - xl_5_25 - xl_5_27 - middle_5_24 - middle_5_25 + middle_5_26 >= -4
middle_5_24 + xr_5_24 - xl_6_21 >= 0
middle_5_24 - xr_5_24 + xl_6_21 >= 0
-1 middle_5_24 + xr_5_24 + xl_6_21 >= 0
-1 middle_5_24 - xr_5_24 - xl_6_21 >= -2
middle_5_24 + xl_6_24 - xr_6_31 >= 0
middle_5_24 - xl_6_24 + xr_6_31 >= 0
-1 middle_5_24 + xl_6_24 + xr_6_31 >= 0
-1 middle_5_24 - xl_6_24 - xr_6_31 >= -2
middle_5_25 + xr_5_25 - xl_6_22 >= 0
middle_5_25 - xr_5_25 + xl_6_22 >= 0
-1 middle_5_25 + xr_5_25 + xl_6_22 >= 0
-1 middle_5_25 - xr_5_25 - xl_6_22 >= -2
middle_5_25 + xl_6_25 - xr_6_0 >= 0
middle_5_25 - xl_6_25 + xr_6_0 >= 0
-1 middle_5_25 + xl_6_25 + xr_6_0 >= 0
-1 middle_5_25 - xl_6_25 - xr_6_0 >= -2
middle_5_26 + xr_5_26 - xl_6_23 >= 0
middle_5_26 - xr_5_26 + xl_6_23 >= 0
-1 middle_5_26 + xr_5_26 + xl_6_23 >= 0
-1 middle_5_26 - xr_5_26 - xl_6_23 >= -2
middle_5_26 + xl_6_26 - xr_6_1 >= 0
middle_5_26 - xl_6_26 + xr_6_1 >= 0
-1 middle_5_26 + xl_6_26 + xr_6_1 >= 0
-1 middle_5_26 - xl_6_26 - xr_6_1 >= -2
middle_5_27 + xr_5_27 - xl_6_24 >= 0
middle_5_27 - xr_5_27 + xl_6_24 >= 0
-1 middle_5_27 + xr_5_27 + xl_6_24 >= 0
-1 middle_5_27 - xr_5_27 - xl_6_24 >= -2
middle_5_27 + xl_6_27 - xr_6_2 >= 0
middle_5_27 - xl_6_27 + xr_6_2 >= 0
-1 middle_5_27 + xl_6_27 + xr_6_2 >= 0
-1 middle_5_27 - xl_6_27 - xr_6_2 >= -2
- pr_5_7_0 - pr_5_7_1 >= -1
- xl_5_30 + middle_5_31 + pr_5_7_0 >= 0
- xl_5_30 + xl_5_31 - pr_5_7_1 >= -1
- middle_5_31 + pr_5_7_0 + pr_5_7_1 >= 0
xl_5_30 - xl_5_31 - middle_5_28 + pr_5_7_0 >= -1
xl_5_31 - middle_5_28 - middle_5_31 - pr_5_7_1 >= -2
- xl_5_30 - xl_5_31 - middle_5_31 + pr_5_7_1 >= -2
- xl_5_29 + xl_5_30 + middle_5_31 + pr_5_7_1 >= 0
xl_5_30 + middle_5_28 - pr_5_7_0 + pr_5_7_1 >= 0
- xl_5_30 - xl_5_31 + middle_5_28 - middle_5_29 - middle_5_30 >= -3
- xl_5_28 - xl_5_29 + xl_5_30 + xl_5_31 - middle_5_31 >= -2
xl_5_28 + xl_5_29 + xl_5_30 + xl_5_31 - middle_5_31 >= 0
- xl_5_28 + xl_5_30 - xl_5_31 - middle_5_28 - middle_5_31 >= -3
xl_5_29 - xl_5_30 - middle_5_28 + middle_5_29 - middle_5_31 >= -2
- xl_5_30 + middle_5_28 + middle_5_29 - middle_5_30 - middle_5_31 >= -2
- xl_5_31 + middle_5_28 - middle_5_29 + middle_5_30 - middle_5_31 >= -2
- xl_5_28 + xl_5_29 + xl_5_30 + xl_5_31 + middle_5_31 >= 0
xl_5_28 + xl_5_30 + xl_5_31 - middle_5_28 + middle_5_31 >= 0
xl_5_31 + middle_5_28 - middle_5_29 + middle_5_30 + middle_5_31 >= 0
xl_5_28 + xl_5_31 + middle_5_30 + middle_5_31 - pr_5_7_0 >= 0
xl_5_31 + middle_5_28 - middle_5_29 - middle_5_30 + pr_5_7_0 >= -1
xl_5_29 + xl_5_30 - xl_5_31 + middle_5_31 + pr_5_7_0 >= 0
middle_5_28 + middle_5_29 - middle_5_30 + middle_5_31 + pr_5_7_0 >= 0
xl_5_28 + xl_5_30 - xl_5_31 - middle_5_31 - pr_5_7_1 >= -2
- xl_5_30 + middle_5_28 + middle_5_29 + middle_5_30 + pr_5_7_1 >= 0
xl_5_30 + middle_5_28 + middle_5_29 + middle_5_30 + pr_5_7_0 - pr_5_7_1 >= 0
- xl_5_28 + xl_5_31 - middle_5_28 - middle_5_30 + middle_5_31 + pr_5_7_1 >= -2
- xl_5_28 + xl_5_29 - xl_5_30 - xl_5_31 - middle_5_28 - middle_5_29 - middle_5_30 >= -5
- xl_5_28 - xl_5_29 - xl_5_30 - xl_5_31 - middle_5_28 + middle_5_29 - middle_5_30 >= -5
xl_5_28 + xl_5_29 - xl_5_30 - xl_5_31 - middle_5_28 - middle_5_29 + middle_5_30 >= -3
xl_5_28 - xl_5_29 - xl_5_30 - xl_5_31 - middle_5_28 + middle_5_29 + middle_5_30 >= -3
- xl_5_28 + xl_5_29 - xl_5_30 - xl_5_31 + middle_5_29 + middle_5_30 + pr_5_7_1 >= -2
xl_5_28 - xl_5_29 - xl_5_31 - middle_5_29 - middle_5_30 + middle_5_31 + pr_5_7_1 >= -3
- xl_5_29 - xl_5_30 - middle_5_28 - middle_5_29 - middle_5_31 >= -4
xl_5_28 + xl_5_29 - xl_5_30 - xl_5_31 - middle_5_28 + middle_5_29 - middle_5_30 >= -3
- xl_5_28 - xl_5_29 - xl_5_31 - middle_5_28 - middle_5_29 + middle_5_30 >= -4
middle_5_28 + xr_5_28 - xl_6_25 >= 0
middle_5_28 - xr_5_28 + xl_6_25 >= 0
-1 middle_5_28 + xr_5_28 + xl_6_25 >= 0
-1 middle_5_28 - xr_5_28 - xl_6_25 >= -2
middle_5_28 + xl_6_28 - xr_6_3 >= 0
middle_5_28 - xl_6_28 + xr_6_3 >= 0
-1 middle_5_28 + xl_6_28 + xr_6_3 >= 0
-1 middle_5_28 - xl_6_28 - xr_6_3 >= -2
middle_5_29 + xr_5_29 - xl_6_26 >= 0
middle_5_29 - xr_5_29 + xl_6_26 >= 0
-1 middle_5_29 + xr_5_29 + xl_6_26 >= 0
-1 middle_5_29 - xr_5_29 - xl_6_26 >= -2
middle_5_29 + xl_6_29 - xr_6_4 >= 0
middle_5_29 - xl_6_29 + xr_6_4 >= 0
-1 middle_5_29 + xl_6_29 + xr_6_4 >= 0
-1 middle_5_29 - xl_6_29 - xr_6_4 >= -2
middle_5_30 + xr_5_30 - xl_6_27 >= 0
middle_5_30 - xr_5_30 + xl_6_27 >= 0
-1 middle_5_30 + xr_5_30 + xl_6_27 >= 0
-1 middle_5_30 - xr_5_30 - xl_6_27 >= -2
middle_5_30 + xl_6_30 - xr_6_5 >= 0
middle_5_30 - xl_6_30 + xr_6_5 >= 0
-1 middle_5_30 + xl_6_30 + xr_6_5 >= 0
-1 middle_5_30 - xl_6_30 - xr_6_5 >= -2
middle_5_31 + xr_5_31 - xl_6_28 >= 0
middle_5_31 - xr_5_31 + xl_6_28 >= 0
-1 middle_5_31 + xr_5_31 + xl_6_28 >= 0
-1 middle_5_31 - xr_5_31 - xl_6_28 >= -2
middle_5_31 + xl_6_31 - xr_6_6 >= 0
middle_5_31 - xl_6_31 + xr_6_6 >= 0
-1 middle_5_31 + xl_6_31 + xr_6_6 >= 0
-1 middle_5_31 - xl_6_31 - xr_6_6 >= -2
- pr_6_0_0 - pr_6_0_1 >= -1
- xl_6_2 + middle_6_3 + pr_6_0_0 >= 0
- xl_6_2 + xl_6_3 - pr_6_0_1 >= -1
- middle_6_3 + pr_6_0_0 + pr_6_0_1 >= 0
xl_6_2 - xl_6_3 - middle_6_0 + pr_6_0_0 >= -1
xl_6_3 - middle_6_0 - middle_6_3 - pr_6_0_1 >= -2
- xl_6_2 - xl_6_3 - middle_6_3 + pr_6_0_1 >= -2
- xl_6_1 + xl_6_2 + middle_6_3 + pr_6_0_1 >= 0
xl_6_2 + middle_6_0 - pr_6_0_0 + pr_6_0_1 >= 0
- xl_6_2 - xl_6_3 + middle_6_0 - middle_6_1 - middle_6_2 >= -3
- xl_6_0 - xl_6_1 + xl_6_2 + xl_6_3 - middle_6_3 >= -2
xl_6_0 + xl_6_1 + xl_6_2 + xl_6_3 - middle_6_3 >= 0
- xl_6_0 + xl_6_2 - xl_6_3 - middle_6_0 - middle_6_3 >= -3
xl_6_1 - xl_6_2 - middle_6_0 + middle_6_1 - middle_6_3 >= -2
- xl_6_2 + middle_6_0 + middle_6_1 - middle_6_2 - middle_6_3 >= -2
- xl_6_3 + middle_6_0 - middle_6_1 + middle_6_2 - middle_6_3 >= -2
- xl_6_0 + xl_6_1 + xl_6_2 + xl_6_3 + middle_6_3 >= 0
xl_6_0 + xl_6_2 + xl_6_3 - middle_6_0 + middle_6_3 >= 0
xl_6_3 + middle_6_0 - middle_6_1 + middle_6_2 + middle_6_3 >= 0
xl_6_0 + xl_6_3 + middle_6_2 + middle_6_3 - pr_6_0_0 >= 0
xl_6_3 + middle_6_0 - middle_6_1 - middle_6_2 + pr_6_0_0 >= -1
xl_6_1 + xl_6_2 - xl_6_3 + middle_6_3 + pr_6_0_0 >= 0
middle_6_0 + middle_6_1 - middle_6_2 + middle_6_3 + pr_6_0_0 >= 0
xl_6_0 + xl_6_2 - xl_6_3 - middle_6_3 - pr_6_0_1 >= -2
- xl_6_2 + middle_6_0 + middle_6_1 + middle_6_2 + pr_6_0_1 >= 0
xl_6_2 + middle_6_0 + middle_6_1 + middle_6_2 + pr_6_0_0 - pr_6_0_1 >= 0
- xl_6_0 + xl_6_3 - middle_6_0 - middle_6_2 + middle_6_3 + pr_6_0_1 >= -2
- xl_6_0 + xl_6_1 - xl_6_2 - xl_6_3 - middle_6_0 - middle_6_1 - middle_6_2 >= -5
- xl_6_0 - xl_6_1 - xl_6_2 - xl_6_3 - middle_6_0 + middle_6_1 - middle_6_2 >= -5
xl_6_0 + xl_6_1 - xl_6_2 - xl_6_3 - middle_6_0 - middle_6_1 + middle_6_2 >= -3
xl_6_0 - xl_6_1 - xl_6_2 - xl_6_3 - middle_6_0 + middle_6_1 + middle_6_2 >= -3
- xl_6_0 + xl_6_1 - xl_6_2 - xl_6_3 + middle_6_1 + middle_6_2 + pr_6_0_1 >= -2
xl_6_0 - xl_6_1 - xl_6_3 - middle_6_1 - middle_6_2 + middle_6_3 + pr_6_0_1 >= -3
- xl_6_1 - xl_6_2 - middle_6_0 - middle_6_1 - middle_6_3 >= -4
xl_6_0 + xl_6_1 - xl_6_2 - xl_6_3 - middle_6_0 + middle_6_1 - middle_6_2 >= -3
- xl_6_0 - xl_6_1 - xl_6_3 - middle_6_0 - middle_6_1 + middle_6_2 >= -4
middle_6_0 + xr_6_0 - xl_7_29 >= 0
middle_6_0 - xr_6_0 + xl_7_29 >= 0
-1 middle_6_0 + xr_6_0 + xl_7_29 >= 0
-1 middle_6_0 - xr_6_0 - xl_7_29 >= -2
middle_6_0 + xl_7_0 - xr_7_7 >= 0
middle_6_0 - xl_7_0 + xr_7_7 >= 0
-1 middle_6_0 + xl_7_0 + xr_7_7 >= 0
-1 middle_6_0 - xl_7_0 - xr_7_7 >= -2
middle_6_1 + xr_6_1 - xl_7_30 >= 0
middle_6_1 - xr_6_1 + xl_7_30 >= 0
-1 middle_6_1 + xr_6_1 + xl_7_30 >= 0
-1 middle_6_1 - xr_6_1 - xl_7_30 >= -2
middle_6_1 + xl_7_1 - xr_7_8 >= 0
middle_6_1 - xl_7_1 + xr_7_8 >= 0
-1 middle_6_1 + xl_7_1 + xr_7_8 >= 0
-1 middle_6_1 - xl_7_1 - xr_7_8 >= -2
middle_6_2 + xr_6_2 - xl_7_31 >= 0
middle_6_2 - xr_6_2 + xl_7_31 >= 0
-1 middle_6_2 + xr_6_2 + xl_7_31 >= 0
-1 middle_6_2 - xr_6_2 - xl_7_31 >= -2
middle_6_2 + xl_7_2 - xr_7_9 >= 0
middle_6_2 - xl_7_2 + xr_7_9 >= 0
-1 middle_6_2 + xl_7_2 + xr_7_9 >= 0
-1 middle_6_2 - xl_7_2 - xr_7_9 >= -2
middle_6_3 + xr_6_3 - xl_7_0 >= 0
middle_6_3 - xr_6_3 + xl_7_0 >= 0
-1 middle_6_3 + xr_6_3 + xl_7_0 >= 0
-1 middle_6_3 - xr_6_3 - xl_7_0 >= -2
middle_6_3 + xl_7_3 - xr_7_10 >= 0
middle_6_3 - xl_7_3 + xr_7_10 >= 0
-1 middle_6_3 + xl_7_3 + xr_7_10 >= 0
-1 middle_6_3 - xl_7_3 - xr_7_10 >= -2
- pr_6_1_0 - pr_6_1_1 >= -1
- xl_6_6 + middle_6_7 + pr_6_1_0 >= 0
- xl_6_6 + xl_6_7 - pr_6_1_1 >= -1
- middle_6_7 + pr_6_1_0 + pr_6_1_1 >= 0
xl_6_6 - xl_6_7 - middle_6_4 + pr_6_1_0 >= -1
xl_6_7 - middle_6_4 - middle_6_7 - pr_6_1_1 >= -2
- xl_6_6 - xl_6_7 - middle_6_7 + pr_6_1_1 >= -2
- xl_6_5 + xl_6_6 + middle_6_7 + pr_6_1_1 >= 0
xl_6_6 + middle_6_4 - pr_6_1_0 + pr_6_1_1 >= 0
- xl_6_6 - xl_6_7 + middle_6_4 - middle_6_5 - middle_6_6 >= -3
- xl_6_4 - xl_6_5 + xl_6_6 + xl_6_7 - middle_6_7 >= -2
xl_6_4 + xl_6_5 + xl_6_6 + xl_6_7 - middle_6_7 >= 0
- xl_6_4 + xl_6_6 - xl_6_7 - middle_6_4 - middle_6_7 >= -3
xl_6_5 - xl_6_6 - middle_6_4 + middle_6_5 - middle_6_7 >= -2
- xl_6_6 + middle_6_4 + middle_6_5 - middle_6_6 - middle_6_7 >= -2
- xl_6_7 + middle_6_4 - middle_6_5 + middle_6_6 - middle_6_7 >= -2
- xl_6_4 + xl_6_5 + xl_6_6 + xl_6_7 + middle_6_7 >= 0
xl_6_4 + xl_6_6 + xl_6_7 - middle_6_4 + middle_6_7 >= 0
xl_6_7 + middle_6_4 - middle_6_5 + middle_6_6 + middle_6_7 >= 0
xl_6_4 + xl_6_7 + middle_6_6 + middle_6_7 - pr_6_1_0 >= 0
xl_6_7 + middle_6_4 - middle_6_5 - middle_6_6 + pr_6_1_0 >= -1
xl_6_5 + xl_6_6 - xl_6_7 + middle_6_7 + pr_6_1_0 >= 0
middle_6_4 + middle_6_5 - middle_6_6 + middle_6_7 + pr_6_1_0 >= 0
xl_6_4 + xl_6_6 - xl_6_7 - middle_6_7 - pr_6_1_1 >= -2
- xl_6_6 + middle_6_4 + middle_6_5 + middle_6_6 + pr_6_1_1 >= 0
xl_6_6 + middle_6_4 + middle_6_5 + middle_6_6 + pr_6_1_0 - pr_6_1_1 >= 0
- xl_6_4 + xl_6_7 - middle_6_4 - middle_6_6 + middle_6_7 + pr_6_1_1 >= -2
- xl_6_4 + xl_6_5 - xl_6_6 - xl_6_7 - middle_6_4 - middle_6_5 - middle_6_6 >= -5
- xl_6_4 - xl_6_5 - xl_6_6 - xl_6_7 - middle_6_4 + middle_6_5 - middle_6_6 >= -5
xl_6_4 + xl_6_5 - xl_6_6 - xl_6_7 - middle_6_4 - middle_6_5 + middle_6_6 >= -3
xl_6_4 - xl_6_5 - xl_6_6 - xl_6_7 - middle_6_4 + middle_6_5 + middle_6_6 >= -3
- xl_6_4 + xl_6_5 - xl_6_6 - xl_6_7 + middle_6_5 + middle_6_6 + pr_6_1_1 >= -2
xl_6_4 - xl_6_5 - xl_6_7 - middle_6_5 - middle_6_6 + middle_6_7 + pr_6_1_1 >= -3
- xl_6_5 - xl_6_6 - middle_6_4 - middle_6_5 - middle_6_7 >= -4
xl_6_4 + xl_6_5 - xl_6_6 - xl_6_7 - middle_6_4 + middle_6_5 - middle_6_6 >= -3
- xl_6_4 - xl_6_5 - xl_6_7 - middle_6_4 - middle_6_5 + middle_6_6 >= -4
middle_6_4 + xr_6_4 - xl_7_1 >= 0
middle_6_4 - xr_6_4 + xl_7_1 >= 0
-1 middle_6_4 + xr_6_4 + xl_7_1 >= 0
-1 middle_6_4 - xr_6_4 - xl_7_1 >= -2
middle_6_4 + xl_7_4 - xr_7_11 >= 0
middle_6_4 - xl_7_4 + xr_7_11 >= 0
-1 middle_6_4 + xl_7_4 + xr_7_11 >= 0
-1 middle_6_4 - xl_7_4 - xr_7_11 >= -2
middle_6_5 + xr_6_5 - xl_7_2 >= 0
middle_6_5 - xr_6_5 + xl_7_2 >= 0
-1 middle_6_5 + xr_6_5 + xl_7_2 >= 0
-1 middle_6_5 - xr_6_5 - xl_7_2 >= -2
middle_6_5 + xl_7_5 - xr_7_12 >= 0
middle_6_5 - xl_7_5 + xr_7_12 >= 0
-1 middle_6_5 + xl_7_5 + xr_7_12 >= 0
-1 middle_6_5 - xl_7_5 - xr_7_12 >= -2
middle_6_6 + xr_6_6 - xl_7_3 >= 0
middle_6_6 - xr_6_6 + xl_7_3 >= 0
-1 middle_6_6 + xr_6_6 + xl_7_3 >= 0
-1 middle_6_6 - xr_6_6 - xl_7_3 >= -2
middle_6_6 + xl_7_6 - xr_7_13 >= 0
middle_6_6 - xl_7_6 + xr_7_13 >= 0
-1 middle_6_6 + xl_7_6 + xr_7_13 >= 0
-1 middle_6_6 - xl_7_6 - xr_7_13 >= -2
middle_6_7 + xr_6_7 - xl_7_4 >= 0
middle_6_7 - xr_6_7 + xl_7_4 >= 0
-1 middle_6_7 + xr_6_7 + xl_7_4 >= 0
-1 middle_6_7 - xr_6_7 - xl_7_4 >= -2
middle_6_7 + xl_7_7 - xr_7_14 >= 0
middle_6_7 - xl_7_7 + xr_7_14 >= 0
-1 middle_6_7 + xl_7_7 + xr_7_14 >= 0
-1 middle_6_7 - xl_7_7 - xr_7_14 >= -2
- pr_6_2_0 - pr_6_2_1 >= -1
- xl_6_10 + middle_6_11 + pr_6_2_0 >= 0
- xl_6_10 + xl_6_11 - pr_6_2_1 >= -1
- middle_6_11 + pr_6_2_0 + pr_6_2_1 >= 0
xl_6_10 - xl_6_11 - middle_6_8 + pr_6_2_0 >= -1
xl_6_11 - middle_6_8 - middle_6_11 - pr_6_2_1 >= -2
- xl_6_10 - xl_6_11 - middle_6_11 + pr_6_2_1 >= -2
- xl_6_9 + xl_6_10 + middle_6_11 + pr_6_2_1 >= 0
xl_6_10 + middle_6_8 - pr_6_2_0 + pr_6_2_1 >= 0
- xl_6_10 - xl_6_11 + middle_6_8 - middle_6_9 - middle_6_10 >= -3
- xl_6_8 - xl_6_9 + xl_6_10 + xl_6_11 - middle_6_11 >= -2
xl_6_8 + xl_6_9 + xl_6_10 + xl_6_11 - middle_6_11 >= 0
- xl_6_8 + xl_6_10 - xl_6_11 - middle_6_8 - middle_6_11 >= -3
xl_6_9 - xl_6_10 - middle_6_8 + middle_6_9 - middle_6_11 >= -2
- xl_6_10 + middle_6_8 + middle_6_9 - middle_6_10 - middle_6_11 >= -2
- xl_6_11 + middle_6_8 - middle_6_9 + middle_6_10 - middle_6_11 >= -2
- xl_6_8 + xl_6_9 + xl_6_10 + xl_6_11 + middle_6_11 >= 0
xl_6_8 + xl_6_10 + xl_6_11 - middle_6_8 + middle_6_11 >= 0
xl_6_11 + middle_6_8 - middle_6_9 + middle_6_10 + middle_6_11 >= 0
xl_6_8 + xl_6_11 + middle_6_10 + middle_6_11 - pr_6_2_0 >= 0
xl_6_11 + middle_6_8 - middle_6_9 - middle_6_10 + pr_6_2_0 >= -1
xl_6_9 + xl_6_10 - xl_6_11 + middle_6_11 + pr_6_2_0 >= 0
middle_6_8 + middle_6_9 - middle_6_10 + middle_6_11 + pr_6_2_0 >= 0
xl_6_8 + xl_6_10 - xl_6_11 - middle_6_11 - pr_6_2_1 >= -2
- xl_6_10 + middle_6_8 + middle_6_9 + middle_6_10 + pr_6_2_1 >= 0
xl_6_10 + middle_6_8 + middle_6_9 + middle_6_10 + pr_6_2_0 - pr_6_2_1 >= 0
- xl_6_8 + xl_6_11 - middle_6_8 - middle_6_10 + middle_6_11 + pr_6_2_1 >= -2
- xl_6_8 + xl_6_9 - xl_6_10 - xl_6_11 - middle_6_8 - middle_6_9 - middle_6_10 >= -5
- xl_6_8 - xl_6_9 - xl_6_10 - xl_6_11 - middle_6_8 + middle_6_9 - middle_6_10 >= -5
xl_6_8 + xl_6_9 - xl_6_10 - xl_6_11 - middle_6_8 - middle_6_9 + middle_6_10 >= -3
xl_6_8 - xl_6_9 - xl_6_10 - xl_6_11 - middle_6_8 + middle_6_9 + middle_6_10 >= -3
- xl_6_8 + xl_6_9 - xl_6_10 - xl_6_11 + middle_6_9 + middle_6_10 + pr_6_2_1 >= -2
xl_6_8 - xl_6_9 - xl_6_11 - middle_6_9 - middle_6_10 + middle_6_11 + pr_6_2_1 >= -3
- xl_6_9 - xl_6_10 - middle_6_8 - middle_6_9 - middle_6_11 >= -4
xl_6_8 + xl_6_9 - xl_6_10 - xl_6_11 - middle_6_8 + middle_6_9 - middle_6_10 >= -3
- xl_6_8 - xl_6_9 - xl_6_11 - middle_6_8 - middle_6_9 + middle_6_10 >= -4
middle_6_8 + xr_6_8 - xl_7_5 >= 0
middle_6_8 - xr_6_8 + xl_7_5 >= 0
-1 middle_6_8 + xr_6_8 + xl_7_5 >= 0
-1 middle_6_8 - xr_6_8 - xl_7_5 >= -2
middle_6_8 + xl_7_8 - xr_7_15 >= 0
middle_6_8 - xl_7_8 + xr_7_15 >= 0
-1 middle_6_8 + xl_7_8 + xr_7_15 >= 0
-1 middle_6_8 - xl_7_8 - xr_7_15 >= -2
middle_6_9 + xr_6_9 - xl_7_6 >= 0
middle_6_9 - xr_6_9 + xl_7_6 >= 0
-1 middle_6_9 + xr_6_9 + xl_7_6 >= 0
-1 middle_6_9 - xr_6_9 - xl_7_6 >= -2
middle_6_9 + xl_7_9 - xr_7_16 >= 0
middle_6_9 - xl_7_9 + xr_7_16 >= 0
-1 middle_6_9 + xl_7_9 + xr_7_16 >= 0
-1 middle_6_9 - xl_7_9 - xr_7_16 >= -2
middle_6_10 + xr_6_10 - xl_7_7 >= 0
middle_6_10 - xr_6_10 + xl_7_7 >= 0
-1 middle_6_10 + xr_6_10 + xl_7_7 >= 0
-1 middle_6_10 - xr_6_10 - xl_7_7 >= -2
middle_6_10 + xl_7_10 - xr_7_17 >= 0
middle_6_10 - xl_7_10 + xr_7_17 >= 0
-1 middle_6_10 + xl_7_10 + xr_7_17 >= 0
-1 middle_6_10 - xl_7_10 - xr_7_17 >= -2
middle_6_11 + xr_6_11 - xl_7_8 >= 0
middle_6_11 - xr_6_11 + xl_7_8 >= 0
-1 middle_6_11 + xr_6_11 + xl_7_8 >= 0
-1 middle_6_11 - xr_6_11 - xl_7_8 >= -2
middle_6_11 + xl_7_11 - xr_7_18 >= 0
middle_6_11 - xl_7_11 + xr_7_18 >= 0
-1 middle_6_11 + xl_7_11 + xr_7_18 >= 0
-1 middle_6_11 - xl_7_11 - xr_7_18 >= -2
- pr_6_3_0 - pr_6_3_1 >= -1
- xl_6_14 + middle_6_15 + pr_6_3_0 >= 0
- xl_6_14 + xl_6_15 - pr_6_3_1 >= -1
- middle_6_15 + pr_6_3_0 + pr_6_3_1 >= 0
xl_6_14 - xl_6_15 - middle_6_12 + pr_6_3_0 >= -1
xl_6_15 - middle_6_12 - middle_6_15 - pr_6_3_1 >= -2
- xl_6_14 - xl_6_15 - middle_6_15 + pr_6_3_1 >= -2
- xl_6_13 + xl_6_14 + middle_6_15 + pr_6_3_1 >= 0
xl_6_14 + middle_6_12 - pr_6_3_0 + pr_6_3_1 >= 0
- xl_6_14 - xl_6_15 + middle_6_12 - middle_6_13 - middle_6_14 >= -3
- xl_6_12 - xl_6_13 + xl_6_14 + xl_6_15 - middle_6_15 >= -2
xl_6_12 + xl_6_13 + xl_6_14 + xl_6_15 - middle_6_15 >= 0
- xl_6_12 + xl_6_14 - xl_6_15 - middle_6_12 - middle_6_15 >= -3
xl_6_13 - xl_6_14 - middle_6_12 + middle_6_13 - middle_6_15 >= -2
- xl_6_14 + middle_6_12 + middle_6_13 - middle_6_14 - middle_6_15 >= -2
- xl_6_15 + middle_6_12 - middle_6_13 + middle_6_14 - middle_6_15 >= -2
- xl_6_12 + xl_6_13 + xl_6_14 + xl_6_15 + middle_6_15 >= 0
xl_6_12 + xl_6_14 + xl_6_15 - middle_6_12 + middle_6_15 >= 0
xl_6_15 + middle_6_12 - middle_6_13 + middle_6_14 + middle_6_15 >= 0
xl_6_12 + xl_6_15 + middle_6_14 + middle_6_15 - pr_6_3_0 >= 0
xl_6_15 + middle_6_12 - middle_6_13 - middle_6_14 + pr_6_3_0 >= -1
xl_6_13 + xl_6_14 - xl_6_15 + middle_6_15 + pr_6_3_0 >= 0
middle_6_12 + middle_6_13 - middle_6_14 + middle_6_15 + pr_6_3_0 >= 0
xl_6_12 + xl_6_14 - xl_6_15 - middle_6_15 - pr_6_3_1 >= -2
- xl_6_14 + middle_6_12 + middle_6_13 + middle_6_14 + pr_6_3_1 >= 0
xl_6_14 + middle_6_12 + middle_6_13 + middle_6_14 + pr_6_3_0 - pr_6_3_1 >= 0
- xl_6_12 + xl_6_15 - middle_6_12 - middle_6_14 + middle_6_15 + pr_6_3_1 >= -2
- xl_6_12 + xl_6_13 - xl_6_14 - xl_6_15 - middle_6_12 - middle_6_13 - middle_6_14 >= -5
- xl_6_12 - xl_6_13 - xl_6_14 - xl_6_15 - middle_6_12 + middle_6_13 - middle_6_14 >= -5
xl_6_12 + xl_6_13 - xl_6_14 - xl_6_15 - middle_6_12 - middle_6_13 + middle_6_14 >= -3
xl_6_12 - xl_6_13 - xl_6_14 - xl_6_15 - middle_6_12 + middle_6_13 + middle_6_14 >= -3
- xl_6_12 + xl_6_13 - xl_6_14 - xl_6_15 + middle_6_13 + middle_6_14 + pr_6_3_1 >= -2
xl_6_12 - xl_6_13 - xl_6_15 - middle_6_13 - middle_6_14 + middle_6_15 + pr_6_3_1 >= -3
- xl_6_13 - xl_6_14 - middle_6_12 - middle_6_13 - middle_6_15 >= -4
xl_6_12 + xl_6_13 - xl_6_14 - xl_6_15 - middle_6_12 + middle_6_13 - middle_6_14 >= -3
- xl_6_12 - xl_6_13 - xl_6_15 - middle_6_12 - middle_6_13 + middle_6_14 >= -4
middle_6_12 + xr_6_12 - xl_7_9 >= 0
middle_6_12 - xr_6_12 + xl_7_9 >= 0
-1 middle_6_12 + xr_6_12 + xl_7_9 >= 0
-1 middle_6_12 - xr_6_12 - xl_7_9 >= -2
middle_6_12 + xl_7_12 - xr_7_19 >= 0
middle_6_12 - xl_7_12 + xr_7_19 >= 0
-1 middle_6_12 + xl_7_12 + xr_7_19 >= 0
-1 middle_6_12 - xl_7_12 - xr_7_19 >= -2
middle_6_13 + xr_6_13 - xl_7_10 >= 0
middle_6_13 - xr_6_13 + xl_7_10 >= 0
-1 middle_6_13 + xr_6_13 + xl_7_10 >= 0
-1 middle_6_13 - xr_6_13 - xl_7_10 >= -2
middle_6_13 + xl_7_13 - xr_7_20 >= 0
middle_6_13 - xl_7_13 + xr_7_20 >= 0
-1 middle_6_13 + xl_7_13 + xr_7_20 >= 0
-1 middle_6_13 - xl_7_13 - xr_7_20 >= -2
middle_6_14 + xr_6_14 - xl_7_11 >= 0
middle_6_14 - xr_6_14 + xl_7_11 >= 0
-1 middle_6_14 + xr_6_14 + xl_7_11 >= 0
-1 middle_6_14 - xr_6_14 - xl_7_11 >= -2
middle_6_14 + xl_7_14 - xr_7_21 >= 0
middle_6_14 - xl_7_14 + xr_7_21 >= 0
-1 middle_6_14 + xl_7_14 + xr_7_21 >= 0
-1 middle_6_14 - xl_7_14 - xr_7_21 >= -2
middle_6_15 + xr_6_15 - xl_7_12 >= 0
middle_6_15 - xr_6_15 + xl_7_12 >= 0
-1 middle_6_15 + xr_6_15 + xl_7_12 >= 0
-1 middle_6_15 - xr_6_15 - xl_7_12 >= -2
middle_6_15 + xl_7_15 - xr_7_22 >= 0
middle_6_15 - xl_7_15 + xr_7_22 >= 0
-1 middle_6_15 + xl_7_15 + xr_7_22 >= 0
-1 middle_6_15 - xl_7_15 - xr_7_22 >= -2
- pr_6_4_0 - pr_6_4_1 >= -1
- xl_6_18 + middle_6_19 + pr_6_4_0 >= 0
- xl_6_18 + xl_6_19 - pr_6_4_1 >= -1
- middle_6_19 + pr_6_4_0 + pr_6_4_1 >= 0
xl_6_18 - xl_6_19 - middle_6_16 + pr_6_4_0 >= -1
xl_6_19 - middle_6_16 - middle_6_19 - pr_6_4_1 >= -2
- xl_6_18 - xl_6_19 - middle_6_19 + pr_6_4_1 >= -2
- xl_6_17 + xl_6_18 + middle_6_19 + pr_6_4_1 >= 0
xl_6_18 + middle_6_16 - pr_6_4_0 + pr_6_4_1 >= 0
- xl_6_18 - xl_6_19 + middle_6_16 - middle_6_17 - middle_6_18 >= -3
- xl_6_16 - xl_6_17 + xl_6_18 + xl_6_19 - middle_6_19 >= -2
xl_6_16 + xl_6_17 + xl_6_18 + xl_6_19 - middle_6_19 >= 0
- xl_6_16 + xl_6_18 - xl_6_19 - middle_6_16 - middle_6_19 >= -3
xl_6_17 - xl_6_18 - middle_6_16 + middle_6_17 - middle_6_19 >= -2
- xl_6_18 + middle_6_16 + middle_6_17 - middle_6_18 - middle_6_19 >= -2
- xl_6_19 + middle_6_16 - middle_6_17 + middle_6_18 - middle_6_19 >= -2
- xl_6_16 + xl_6_17 + xl_6_18 + xl_6_19 + middle_6_19 >= 0
xl_6_16 + xl_6_18 + xl_6_19 - middle_6_16 + middle_6_19 >= 0
xl_6_19 + middle_6_16 - middle_6_17 + middle_6_18 + middle_6_19 >= 0
xl_6_16 + xl_6_19 + middle_6_18 + middle_6_19 - pr_6_4_0 >= 0
xl_6_19 + middle_6_16 - middle_6_17 - middle_6_18 + pr_6_4_0 >= -1
xl_6_17 + xl_6_18 - xl_6_19 + middle_6_19 + pr_6_4_0 >= 0
middle_6_16 + middle_6_17 - middle_6_18 + middle_6_19 + pr_6_4_0 >= 0
xl_6_16 + xl_6_18 - xl_6_19 - middle_6_19 - pr_6_4_1 >= -2
- xl_6_18 + middle_6_16 + middle_6_17 + middle_6_18 + pr_6_4_1 >= 0
xl_6_18 + middle_6_16 + middle_6_17 + middle_6_18 + pr_6_4_0 - pr_6_4_1 >= 0
- xl_6_16 + xl_6_19 - middle_6_16 - middle_6_18 + middle_6_19 + pr_6_4_1 >= -2
- xl_6_16 + xl_6_17 - xl_6_18 - xl_6_19 - middle_6_16 - middle_6_17 - middle_6_18 >= -5
- xl_6_16 - xl_6_17 - xl_6_18 - xl_6_19 - middle_6_16 + middle_6_17 - middle_6_18 >= -5
xl_6_16 + xl_6_17 - xl_6_18 - xl_6_19 - middle_6_16 - middle_6_17 + middle_6_18 >= -3
xl_6_16 - xl_6_17 - xl_6_18 - xl_6_19 - middle_6_16 + middle_6_17 + middle_6_18 >= -3
- xl_6_16 + xl_6_17 - xl_6_18 - xl_6_19 + middle_6_17 + middle_6_18 + pr_6_4_1 >= -2
xl_6_16 - xl_6_17 - xl_6_19 - middle_6_17 - middle_6_18 + middle_6_19 + pr_6_4_1 >= -3
- xl_6_17 - xl_6_18 - middle_6_16 - middle_6_17 - middle_6_19 >= -4
xl_6_16 + xl_6_17 - xl_6_18 - xl_6_19 - middle_6_16 + middle_6_17 - middle_6_18 >= -3
- xl_6_16 - xl_6_17 - xl_6_19 - middle_6_16 - middle_6_17 + middle_6_18 >= -4
middle_6_16 + xr_6_16 - xl_7_13 >= 0
middle_6_16 - xr_6_16 + xl_7_13 >= 0
-1 middle_6_16 + xr_6_16 + xl_7_13 >= 0
-1 middle_6_16 - xr_6_16 - xl_7_13 >= -2
middle_6_16 + xl_7_16 - xr_7_23 >= 0
middle_6_16 - xl_7_16 + xr_7_23 >= 0
-1 middle_6_16 + xl_7_16 + xr_7_23 >= 0
-1 middle_6_16 - xl_7_16 - xr_7_23 >= -2
middle_6_17 + xr_6_17 - xl_7_14 >= 0
middle_6_17 - xr_6_17 + xl_7_14 >= 0
-1 middle_6_17 + xr_6_17 + xl_7_14 >= 0
-1 middle_6_17 - xr_6_17 - xl_7_14 >= -2
middle_6_17 + xl_7_17 - xr_7_24 >= 0
middle_6_17 - xl_7_17 + xr_7_24 >= 0
-1 middle_6_17 + xl_7_17 + xr_7_24 >= 0
-1 middle_6_17 - xl_7_17 - xr_7_24 >= -2
middle_6_18 + xr_6_18 - xl_7_15 >= 0
middle_6_18 - xr_6_18 + xl_7_15 >= 0
-1 middle_6_18 + xr_6_18 + xl_7_15 >= 0
-1 middle_6_18 - xr_6_18 - xl_7_15 >= -2
middle_6_18 + xl_7_18 - xr_7_25 >= 0
middle_6_18 - xl_7_18 + xr_7_25 >= 0
-1 middle_6_18 + xl_7_18 + xr_7_25 >= 0
-1 middle_6_18 - xl_7_18 - xr_7_25 >= -2
middle_6_19 + xr_6_19 - xl_7_16 >= 0
middle_6_19 - xr_6_19 + xl_7_16 >= 0
-1 middle_6_19 + xr_6_19 + xl_7_16 >= 0
-1 middle_6_19 - xr_6_19 - xl_7_16 >= -2
middle_6_19 + xl_7_19 - xr_7_26 >= 0
middle_6_19 - xl_7_19 + xr_7_26 >= 0
-1 middle_6_19 + xl_7_19 + xr_7_26 >= 0
-1 middle_6_19 - xl_7_19 - xr_7_26 >= -2
- pr_6_5_0 - pr_6_5_1 >= -1
- xl_6_22 + middle_6_23 + pr_6_5_0 >= 0
- xl_6_22 + xl_6_23 - pr_6_5_1 >= -1
- middle_6_23 + pr_6_5_0 + pr_6_5_1 >= 0
xl_6_22 - xl_6_23 - middle_6_20 + pr_6_5_0 >= -1
xl_6_23 - middle_6_20 - middle_6_23 - pr_6_5_1 >= -2
- xl_6_22 - xl_6_23 - middle_6_23 + pr_6_5_1 >= -2
- xl_6_21 + xl_6_22 + middle_6_23 + pr_6_5_1 >= 0
xl_6_22 + middle_6_20 - pr_6_5_0 + pr_6_5_1 >= 0
- xl_6_22 - xl_6_23 + middle_6_20 - middle_6_21 - middle_6_22 >= -3
- xl_6_20 - xl_6_21 + xl_6_22 + xl_6_23 - middle_6_23 >= -2
xl_6_20 + xl_6_21 + xl_6_22 + xl_6_23 - middle_6_23 >= 0
- xl_6_20 + xl_6_22 - xl_6_23 - middle_6_20 - middle_6_23 >= -3
xl_6_21 - xl_6_22 - middle_6_20 + middle_6_21 - middle_6_23 >= -2
- xl_6_22 + middle_6_20 + middle_6_21 - middle_6_22 - middle_6_23 >= -2
- xl_6_23 + middle_6_20 - middle_6_21 + middle_6_22 - middle_6_23 >= -2
- xl_6_20 + xl_6_21 + xl_6_22 + xl_6_23 + middle_6_23 >= 0
xl_6_20 + xl_6_22 + xl_6_23 - middle_6_20 + middle_6_23 >= 0
xl_6_23 + middle_6_20 - middle_6_21 + middle_6_22 + middle_6_23 >= 0
xl_6_20 + xl_6_23 + middle_6_22 + middle_6_23 - pr_6_5_0 >= 0
xl_6_23 + middle_6_20 - middle_6_21 - middle_6_22 + pr_6_5_0 >= -1
xl_6_21 + xl_6_22 - xl_6_23 + middle_6_23 + pr_6_5_0 >= 0
middle_6_20 + middle_6_21 - middle_6_22 + middle_6_23 + pr_6_5_0 >= 0
xl_6_20 + xl_6_22 - xl_6_23 - middle_6_23 - pr_6_5_1 >= -2
- xl_6_22 + middle_6_20 + middle_6_21 + middle_6_22 + pr_6_5_1 >= 0
xl_6_22 + middle_6_20 + middle_6_21 + middle_6_22 + pr_6_5_0 - pr_6_5_1 >= 0
- xl_6_20 + xl_6_23 - middle_6_20 - middle_6_22 + middle_6_23 + pr_6_5_1 >= -2
- xl_6_20 + xl_6_21 - xl_6_22 - xl_6_23 - middle_6_20 - middle_6_21 - middle_6_22 >= -5
- xl_6_20 - xl_6_21 - xl_6_22 - xl_6_23 - middle_6_20 + middle_6_21 - middle_6_22 >= -5
xl_6_20 + xl_6_21 - xl_6_22 - xl_6_23 - middle_6_20 - middle_6_21 + middle_6_22 >= -3
xl_6_20 - xl_6_21 - xl_6_22 - xl_6_23 - middle_6_20 + middle_6_21 + middle_6_22 >= -3
- xl_6_20 + xl_6_21 - xl_6_22 - xl_6_23 + middle_6_21 + middle_6_22 + pr_6_5_1 >= -2
xl_6_20 - xl_6_21 - xl_6_23 - middle_6_21 - middle_6_22 + middle_6_23 + pr_6_5_1 >= -3
- xl_6_21 - xl_6_22 - middle_6_20 - middle_6_21 - middle_6_23 >= -4
xl_6_20 + xl_6_21 - xl_6_22 - xl_6_23 - middle_6_20 + middle_6_21 - middle_6_22 >= -3
- xl_6_20 - xl_6_21 - xl_6_23 - middle_6_20 - middle_6_21 + middle_6_22 >= -4
middle_6_20 + xr_6_20 - xl_7_17 >= 0
middle_6_20 - xr_6_20 + xl_7_17 >= 0
-1 middle_6_20 + xr_6_20 + xl_7_17 >= 0
-1 middle_6_20 - xr_6_20 - xl_7_17 >= -2
middle_6_20 + xl_7_20 - xr_7_27 >= 0
middle_6_20 - xl_7_20 + xr_7_27 >= 0
-1 middle_6_20 + xl_7_20 + xr_7_27 >= 0
-1 middle_6_20 - xl_7_20 - xr_7_27 >= -2
middle_6_21 + xr_6_21 - xl_7_18 >= 0
middle_6_21 - xr_6_21 + xl_7_18 >= 0
-1 middle_6_21 + xr_6_21 + xl_7_18 >= 0
-1 middle_6_21 - xr_6_21 - xl_7_18 >= -2
middle_6_21 + xl_7_21 - xr_7_28 >= 0
middle_6_21 - xl_7_21 + xr_7_28 >= 0
-1 middle_6_21 + xl_7_21 + xr_7_28 >= 0
-1 middle_6_21 - xl_7_21 - xr_7_28 >= -2
middle_6_22 + xr_6_22 - xl_7_19 >= 0
middle_6_22 - xr_6_22 + xl_7_19 >= 0
-1 middle_6_22 + xr_6_22 + xl_7_19 >= 0
-1 middle_6_22 - xr_6_22 - xl_7_19 >= -2
middle_6_22 + xl_7_22 - xr_7_29 >= 0
middle_6_22 - xl_7_22 + xr_7_29 >= 0
-1 middle_6_22 + xl_7_22 + xr_7_29 >= 0
-1 middle_6_22 - xl_7_22 - xr_7_29 >= -2
middle_6_23 + xr_6_23 - xl_7_20 >= 0
middle_6_23 - xr_6_23 + xl_7_20 >= 0
-1 middle_6_23 + xr_6_23 + xl_7_20 >= 0
-1 middle_6_23 - xr_6_23 - xl_7_20 >= -2
middle_6_23 + xl_7_23 - xr_7_30 >= 0
middle_6_23 - xl_7_23 + xr_7_30 >= 0
-1 middle_6_23 + xl_7_23 + xr_7_30 >= 0
-1 middle_6_23 - xl_7_23 - xr_7_30 >= -2
- pr_6_6_0 - pr_6_6_1 >= -1
- xl_6_26 + middle_6_27 + pr_6_6_0 >= 0
- xl_6_26 + xl_6_27 - pr_6_6_1 >= -1
- middle_6_27 + pr_6_6_0 + pr_6_6_1 >= 0
xl_6_26 - xl_6_27 - middle_6_24 + pr_6_6_0 >= -1
xl_6_27 - middle_6_24 - middle_6_27 - pr_6_6_1 >= -2
- xl_6_26 - xl_6_27 - middle_6_27 + pr_6_6_1 >= -2
- xl_6_25 + xl_6_26 + middle_6_27 + pr_6_6_1 >= 0
xl_6_26 + middle_6_24 - pr_6_6_0 + pr_6_6_1 >= 0
- xl_6_26 - xl_6_27 + middle_6_24 - middle_6_25 - middle_6_26 >= -3
- xl_6_24 - xl_6_25 + xl_6_26 + xl_6_27 - middle_6_27 >= -2
xl_6_24 + xl_6_25 + xl_6_26 + xl_6_27 - middle_6_27 >= 0
- xl_6_24 + xl_6_26 - xl_6_27 - middle_6_24 - middle_6_27 >= -3
xl_6_25 - xl_6_26 - middle_6_24 + middle_6_25 - middle_6_27 >= -2
- xl_6_26 + middle_6_24 + middle_6_25 - middle_6_26 - middle_6_27 >= -2
- xl_6_27 + middle_6_24 - middle_6_25 + middle_6_26 - middle_6_27 >= -2
- xl_6_24 + xl_6_25 + xl_6_26 + xl_6_27 + middle_6_27 >= 0
xl_6_24 + xl_6_26 + xl_6_27 - middle_6_24 + middle_6_27 >= 0
xl_6_27 + middle_6_24 - middle_6_25 + middle_6_26 + middle_6_27 >= 0
xl_6_24 + xl_6_27 + middle_6_26 + middle_6_27 - pr_6_6_0 >= 0
xl_6_27 + middle_6_24 - middle_6_25 - middle_6_26 + pr_6_6_0 >= -1
xl_6_25 + xl_6_26 - xl_6_27 + middle_6_27 + pr_6_6_0 >= 0
middle_6_24 + middle_6_25 - middle_6_26 + middle_6_27 + pr_6_6_0 >= 0
xl_6_24 + xl_6_26 - xl_6_27 - middle_6_27 - pr_6_6_1 >= -2
- xl_6_26 + middle_6_24 + middle_6_25 + middle_6_26 + pr_6_6_1 >= 0
xl_6_26 + middle_6_24 + middle_6_25 + middle_6_26 + pr_6_6_0 - pr_6_6_1 >= 0
- xl_6_24 + xl_6_27 - middle_6_24 - middle_6_26 + middle_6_27 + pr_6_6_1 >= -2
- xl_6_24 + xl_6_25 - xl_6_26 - xl_6_27 - middle_6_24 - middle_6_25 - middle_6_26 >= -5
- xl_6_24 - xl_6_25 - xl_6_26 - xl_6_27 - middle_6_24 + middle_6_25 - middle_6_26 >= -5
xl_6_24 + xl_6_25 - xl_6_26 - xl_6_27 - middle_6_24 - middle_6_25 + middle_6_26 >= -3
xl_6_24 - xl_6_25 - xl_6_26 - xl_6_27 - middle_6_24 + middle_6_25 + middle_6_26 >= -3
- xl_6_24 + xl_6_25 - xl_6_26 - xl_6_27 + middle_6_25 + middle_6_26 + pr_6_6_1 >= -2
xl_6_24 - xl_6_25 - xl_6_27 - middle_6_25 - middle_6_26 + middle_6_27 + pr_6_6_1 >= -3
- xl_6_25 - xl_6_26 - middle_6_24 - middle_6_25 - middle_6_27 >= -4
xl_6_24 + xl_6_25 - xl_6_26 - xl_6_27 - middle_6_24 + middle_6_25 - middle_6_26 >= -3
- xl_6_24 - xl_6_25 - xl_6_27 - middle_6_24 - middle_6_25 + middle_6_26 >= -4
middle_6_24 + xr_6_24 - xl_7_21 >= 0
middle_6_24 - xr_6_24 + xl_7_21 >= 0
-1 middle_6_24 + xr_6_24 + xl_7_21 >= 0
-1 middle_6_24 - xr_6_24 - xl_7_21 >= -2
middle_6_24 + xl_7_24 - xr_7_31 >= 0
middle_6_24 - xl_7_24 + xr_7_31 >= 0
-1 middle_6_24 + xl_7_24 + xr_7_31 >= 0
-1 middle_6_24 - xl_7_24 - xr_7_31 >= -2
middle_6_25 + xr_6_25 - xl_7_22 >= 0
middle_6_25 - xr_6_25 + xl_7_22 >= 0
-1 middle_6_25 + xr_6_25 + xl_7_22 >= 0
-1 middle_6_25 - xr_6_25 - xl_7_22 >= -2
middle_6_25 + xl_7_25 - xr_7_0 >= 0
middle_6_25 - xl_7_25 + xr_7_0 >= 0
-1 middle_6_25 + xl_7_25 + xr_7_0 >= 0
-1 middle_6_25 - xl_7_25 - xr_7_0 >= -2
middle_6_26 + xr_6_26 - xl_7_23 >= 0
middle_6_26 - xr_6_26 + xl_7_23 >= 0
-1 middle_6_26 + xr_6_26 + xl_7_23 >= 0
-1 middle_6_26 - xr_6_26 - xl_7_23 >= -2
middle_6_26 + xl_7_26 - xr_7_1 >= 0
middle_6_26 - xl_7_26 + xr_7_1 >= 0
-1 middle_6_26 + xl_7_26 + xr_7_1 >= 0
-1 middle_6_26 - xl_7_26 - xr_7_1 >= -2
middle_6_27 + xr_6_27 - xl_7_24 >= 0
middle_6_27 - xr_6_27 + xl_7_24 >= 0
-1 middle_6_27 + xr_6_27 + xl_7_24 >= 0
-1 middle_6_27 - xr_6_27 - xl_7_24 >= -2
middle_6_27 + xl_7_27 - xr_7_2 >= 0
middle_6_27 - xl_7_27 + xr_7_2 >= 0
-1 middle_6_27 + xl_7_27 + xr_7_2 >= 0
-1 middle_6_27 - xl_7_27 - xr_7_2 >= -2
- pr_6_7_0 - pr_6_7_1 >= -1
- xl_6_30 + middle_6_31 + pr_6_7_0 >= 0
- xl_6_30 + xl_6_31 - pr_6_7_1 >= -1
- middle_6_31 + pr_6_7_0 + pr_6_7_1 >= 0
xl_6_30 - xl_6_31 - middle_6_28 + pr_6_7_0 >= -1
xl_6_31 - middle_6_28 - middle_6_31 - pr_6_7_1 >= -2
- xl_6_30 - xl_6_31 - middle_6_31 + pr_6_7_1 >= -2
- xl_6_29 + xl_6_30 + middle_6_31 + pr_6_7_1 >= 0
xl_6_30 + middle_6_28 - pr_6_7_0 + pr_6_7_1 >= 0
- xl_6_30 - xl_6_31 + middle_6_28 - middle_6_29 - middle_6_30 >= -3
- xl_6_28 - xl_6_29 + xl_6_30 + xl_6_31 - middle_6_31 >= -2
xl_6_28 + xl_6_29 + xl_6_30 + xl_6_31 - middle_6_31 >= 0
- xl_6_28 + xl_6_30 - xl_6_31 - middle_6_28 - middle_6_31 >= -3
xl_6_29 - xl_6_30 - middle_6_28 + middle_6_29 - middle_6_31 >= -2
- xl_6_30 + middle_6_28 + middle_6_29 - middle_6_30 - middle_6_31 >= -2
- xl_6_31 + middle_6_28 - middle_6_29 + middle_6_30 - middle_6_31 >= -2
- xl_6_28 + xl_6_29 + xl_6_30 + xl_6_31 + middle_6_31 >= 0
xl_6_28 + xl_6_30 + xl_6_31 - middle_6_28 + middle_6_31 >= 0
xl_6_31 + middle_6_28 - middle_6_29 + middle_6_30 + middle_6_31 >= 0
xl_6_28 + xl_6_31 + middle_6_30 + middle_6_31 - pr_6_7_0 >= 0
xl_6_31 + middle_6_28 - middle_6_29 - middle_6_30 + pr_6_7_0 >= -1
xl_6_29 + xl_6_30 - xl_6_31 + middle_6_31 + pr_6_7_0 >= 0
middle_6_28 + middle_6_29 - middle_6_30 + middle_6_31 + pr_6_7_0 >= 0
xl_6_28 + xl_6_30 - xl_6_31 - middle_6_31 - pr_6_7_1 >= -2
- xl_6_30 + middle_6_28 + middle_6_29 + middle_6_30 + pr_6_7_1 >= 0
xl_6_30 + middle_6_28 + middle_6_29 + middle_6_30 + pr_6_7_0 - pr_6_7_1 >= 0
- xl_6_28 + xl_6_31 - middle_6_28 - middle_6_30 + middle_6_31 + pr_6_7_1 >= -2
- xl_6_28 + xl_6_29 - xl_6_30 - xl_6_31 - middle_6_28 - middle_6_29 - middle_6_30 >= -5
- xl_6_28 - xl_6_29 - xl_6_30 - xl_6_31 - middle_6_28 + middle_6_29 - middle_6_30 >= -5
xl_6_28 + xl_6_29 - xl_6_30 - xl_6_31 - middle_6_28 - middle_6_29 + middle_6_30 >= -3
xl_6_28 - xl_6_29 - xl_6_30 - xl_6_31 - middle_6_28 + middle_6_29 + middle_6_30 >= -3
- xl_6_28 + xl_6_29 - xl_6_30 - xl_6_31 + middle_6_29 + middle_6_30 + pr_6_7_1 >= -2
xl_6_28 - xl_6_29 - xl_6_31 - middle_6_29 - middle_6_30 + middle_6_31 + pr_6_7_1 >= -3
- xl_6_29 - xl_6_30 - middle_6_28 - middle_6_29 - middle_6_31 >= -4
xl_6_28 + xl_6_29 - xl_6_30 - xl_6_31 - middle_6_28 + middle_6_29 - middle_6_30 >= -3
- xl_6_28 - xl_6_29 - xl_6_31 - middle_6_28 - middle_6_29 + middle_6_30 >= -4
middle_6_28 + xr_6_28 - xl_7_25 >= 0
middle_6_28 - xr_6_28 + xl_7_25 >= 0
-1 middle_6_28 + xr_6_28 + xl_7_25 >= 0
-1 middle_6_28 - xr_6_28 - xl_7_25 >= -2
middle_6_28 + xl_7_28 - xr_7_3 >= 0
middle_6_28 - xl_7_28 + xr_7_3 >= 0
-1 middle_6_28 + xl_7_28 + xr_7_3 >= 0
-1 middle_6_28 - xl_7_28 - xr_7_3 >= -2
middle_6_29 + xr_6_29 - xl_7_26 >= 0
middle_6_29 - xr_6_29 + xl_7_26 >= 0
-1 middle_6_29 + xr_6_29 + xl_7_26 >= 0
-1 middle_6_29 - xr_6_29 - xl_7_26 >= -2
middle_6_29 + xl_7_29 - xr_7_4 >= 0
middle_6_29 - xl_7_29 + xr_7_4 >= 0
-1 middle_6_29 + xl_7_29 + xr_7_4 >= 0
-1 middle_6_29 - xl_7_29 - xr_7_4 >= -2
middle_6_30 + xr_6_30 - xl_7_27 >= 0
middle_6_30 - xr_6_30 + xl_7_27 >= 0
-1 middle_6_30 + xr_6_30 + xl_7_27 >= 0
-1 middle_6_30 - xr_6_30 - xl_7_27 >= -2
middle_6_30 + xl_7_30 - xr_7_5 >= 0
middle_6_30 - xl_7_30 + xr_7_5 >= 0
-1 middle_6_30 + xl_7_30 + xr_7_5 >= 0
-1 middle_6_30 - xl_7_30 - xr_7_5 >= -2
middle_6_31 + xr_6_31 - xl_7_28 >= 0
middle_6_31 - xr_6_31 + xl_7_28 >= 0
-1 middle_6_31 + xr_6_31 + xl_7_28 >= 0
-1 middle_6_31 - xr_6_31 - xl_7_28 >= -2
middle_6_31 + xl_7_31 - xr_7_6 >= 0
middle_6_31 - xl_7_31 + xr_7_6 >= 0
-1 middle_6_31 + xl_7_31 + xr_7_6 >= 0
-1 middle_6_31 - xl_7_31 - xr_7_6 >= -2
xl_0_0 + xl_0_1 + xl_0_2 + xl_0_3 + xl_0_4 + xl_0_5 + xl_0_6 + xl_0_7 + xl_0_8 + xl_0_9 + xl_0_10 + xl_0_11 + xl_0_12 + xl_0_13 + xl_0_14 + xl_0_15 + xl_0_16 + xl_0_17 + xl_0_18 + xl_0_19 + xl_0_20 + xl_0_21 + xl_0_22 + xl_0_23 + xl_0_24 + xl_0_25 + xl_0_26 + xl_0_27 + xl_0_28 + xl_0_29 + xl_0_30 + xl_0_31 + xr_0_0 + xr_0_1 + xr_0_2 + xr_0_3 + xr_0_4 + xr_0_5 + xr_0_6 + xr_0_7 + xr_0_8 + xr_0_9 + xr_0_10 + xr_0_11 + xr_0_12 + xr_0_13 + xr_0_14 + xr_0_15 + xr_0_16 + xr_0_17 + xr_0_18 + xr_0_19 + xr_0_20 + xr_0_21 + xr_0_22 + xr_0_23 + xr_0_24 + xr_0_25 + xr_0_26 + xr_0_27 + xr_0_28 + xr_0_29 + xr_0_30 + xr_0_31 >= 1
xl_0_0 = 0
xr_0_0 = 0
xl_0_1 = 0
xr_0_1 = 0
xl_0_2 = 0
xr_0_2 = 0
xl_0_3 = 0
xr_0_3 = 1
xl_0_4 = 0
xr_0_4 = 1
xl_0_5 = 0
xr_0_5 = 0
xl_0_6 = 0
xr_0_6 = 0
xl_0_7 = 0
xr_0_7 = 1
xl_0_8 = 0
xr_0_8 = 0
xl_0_9 = 0
xr_0_9 = 1
xl_0_10 = 0
xr_0_10 = 0
xl_0_11 = 0
xr_0_11 = 1
xl_0_12 = 1
xr_0_12 = 0
xl_0_13 = 1
xr_0_13 = 1
xl_0_14 = 0
xr_0_14 = 0
xl_0_15 = 0
xr_0_15 = 1
xl_0_16 = 0
xr_0_16 = 1
xl_0_17 = 0
xr_0_17 = 0
xl_0_18 = 0
xr_0_18 = 0
xl_0_19 = 0
xr_0_19 = 0
xl_0_20 = 0
xr_0_20 = 0
xl_0_21 = 0
xr_0_21 = 0
xl_0_22 = 0
xr_0_22 = 0
xl_0_23 = 0
xr_0_23 = 0
xl_0_24 = 0
xr_0_24 = 0
xl_0_25 = 0
xr_0_25 = 0
xl_0_26 = 0
xr_0_26 = 0
xl_0_27 = 0
xr_0_27 = 0
xl_0_28 = 1
xr_0_28 = 0
xl_0_29 = 0
xr_0_29 = 1
xl_0_30 = 1
xr_0_30 = 1
xl_0_31 = 1
xr_0_31 = 1
xl_7_0 = 0
xr_7_0 = 0
xl_7_1 = 0
xr_7_1 = 0
xl_7_2 = 0
xr_7_2 = 0
xl_7_3 = 0
xr_7_3 = 0
xl_7_4 = 0
xr_7_4 = 0
xl_7_5 = 0
xr_7_5 = 0
xl_7_6 = 0
xr_7_6 = 0
xl_7_7 = 0
xr_7_7 = 0
xl_7_8 = 0
xr_7_8 = 0
xl_7_9 = 0
xr_7_9 = 0
xl_7_10 = 0
xr_7_10 = 0
xl_7_11 = 0
xr_7_11 = 0
xl_7_12 = 0
xr_7_12 = 0
xl_7_13 = 0
xr_7_13 = 0
xl_7_14 = 0
xr_7_14 = 0
xl_7_15 = 0
xr_7_15 = 1
xl_7_16 = 0
xr_7_16 = 0
xl_7_17 = 0
xr_7_17 = 0
xl_7_18 = 0
xr_7_18 = 0
xl_7_19 = 0
xr_7_19 = 0
xl_7_20 = 0
xr_7_20 = 0
xl_7_21 = 0
xr_7_21 = 0
xl_7_22 = 0
xr_7_22 = 0
xl_7_23 = 0
xr_7_23 = 0
xl_7_24 = 0
xr_7_24 = 0
xl_7_25 = 0
xr_7_25 = 0
xl_7_26 = 0
xr_7_26 = 0
xl_7_27 = 0
xr_7_27 = 0
xl_7_28 = 0
xr_7_28 = 0
xl_7_29 = 0
xr_7_29 = 0
xl_7_30 = 0
xr_7_30 = 0
xl_7_31 = 0
xr_7_31 = 0
Binary
xl_0_0
xl_0_1
xl_0_2
xl_0_3
xl_0_4
xl_0_5
xl_0_6
xl_0_7
xl_0_8
xl_0_9
xl_0_10
xl_0_11
xl_0_12
xl_0_13
xl_0_14
xl_0_15
xl_0_16
xl_0_17
xl_0_18
xl_0_19
xl_0_20
xl_0_21
xl_0_22
xl_0_23
xl_0_24
xl_0_25
xl_0_26
xl_0_27
xl_0_28
xl_0_29
xl_0_30
xl_0_31
xr_0_0
xr_0_1
xr_0_2
xr_0_3
xr_0_4
xr_0_5
xr_0_6
xr_0_7
xr_0_8
xr_0_9
xr_0_10
xr_0_11
xr_0_12
xr_0_13
xr_0_14
xr_0_15
xr_0_16
xr_0_17
xr_0_18
xr_0_19
xr_0_20
xr_0_21
xr_0_22
xr_0_23
xr_0_24
xr_0_25
xr_0_26
xr_0_27
xr_0_28
xr_0_29
xr_0_30
xr_0_31
pr_0_0_0
pr_0_0_1
pr_0_1_0
pr_0_1_1
pr_0_2_0
pr_0_2_1
pr_0_3_0
pr_0_3_1
pr_0_4_0
pr_0_4_1
pr_0_5_0
pr_0_5_1
pr_0_6_0
pr_0_6_1
pr_0_7_0
pr_0_7_1
middle_0_0
middle_0_1
middle_0_2
middle_0_3
middle_0_4
middle_0_5
middle_0_6
middle_0_7
middle_0_8
middle_0_9
middle_0_10
middle_0_11
middle_0_12
middle_0_13
middle_0_14
middle_0_15
middle_0_16
middle_0_17
middle_0_18
middle_0_19
middle_0_20
middle_0_21
middle_0_22
middle_0_23
middle_0_24
middle_0_25
middle_0_26
middle_0_27
middle_0_28
middle_0_29
middle_0_30
middle_0_31
xl_1_0
xl_1_1
xl_1_2
xl_1_3
xl_1_4
xl_1_5
xl_1_6
xl_1_7
xl_1_8
xl_1_9
xl_1_10
xl_1_11
xl_1_12
xl_1_13
xl_1_14
xl_1_15
xl_1_16
xl_1_17
xl_1_18
xl_1_19
xl_1_20
xl_1_21
xl_1_22
xl_1_23
xl_1_24
xl_1_25
xl_1_26
xl_1_27
xl_1_28
xl_1_29
xl_1_30
xl_1_31
xr_1_0
xr_1_1
xr_1_2
xr_1_3
xr_1_4
xr_1_5
xr_1_6
xr_1_7
xr_1_8
xr_1_9
xr_1_10
xr_1_11
xr_1_12
xr_1_13
xr_1_14
xr_1_15
xr_1_16
xr_1_17
xr_1_18
xr_1_19
xr_1_20
xr_1_21
xr_1_22
xr_1_23
xr_1_24
xr_1_25
xr_1_26
xr_1_27
xr_1_28
xr_1_29
xr_1_30
xr_1_31
pr_1_0_0
pr_1_0_1
pr_1_1_0
pr_1_1_1
pr_1_2_0
pr_1_2_1
pr_1_3_0
pr_1_3_1
pr_1_4_0
pr_1_4_1
pr_1_5_0
pr_1_5_1
pr_1_6_0
pr_1_6_1
pr_1_7_0
pr_1_7_1
middle_1_0
middle_1_1
middle_1_2
middle_1_3
middle_1_4
middle_1_5
middle_1_6
middle_1_7
middle_1_8
middle_1_9
middle_1_10
middle_1_11
middle_1_12
middle_1_13
middle_1_14
middle_1_15
middle_1_16
middle_1_17
middle_1_18
middle_1_19
middle_1_20
middle_1_21
middle_1_22
middle_1_23
middle_1_24
middle_1_25
middle_1_26
middle_1_27
middle_1_28
middle_1_29
middle_1_30
middle_1_31
xl_2_0
xl_2_1
xl_2_2
xl_2_3
xl_2_4
xl_2_5
xl_2_6
xl_2_7
xl_2_8
xl_2_9
xl_2_10
xl_2_11
xl_2_12
xl_2_13
xl_2_14
xl_2_15
xl_2_16
xl_2_17
xl_2_18
xl_2_19
xl_2_20
xl_2_21
xl_2_22
xl_2_23
xl_2_24
xl_2_25
xl_2_26
xl_2_27
xl_2_28
xl_2_29
xl_2_30
xl_2_31
xr_2_0
xr_2_1
xr_2_2
xr_2_3
xr_2_4
xr_2_5
xr_2_6
xr_2_7
xr_2_8
xr_2_9
xr_2_10
xr_2_11
xr_2_12
xr_2_13
xr_2_14
xr_2_15
xr_2_16
xr_2_17
xr_2_18
xr_2_19
xr_2_20
xr_2_21
xr_2_22
xr_2_23
xr_2_24
xr_2_25
xr_2_26
xr_2_27
xr_2_28
xr_2_29
xr_2_30
xr_2_31
pr_2_0_0
pr_2_0_1
pr_2_1_0
pr_2_1_1
pr_2_2_0
pr_2_2_1
pr_2_3_0
pr_2_3_1
pr_2_4_0
pr_2_4_1
pr_2_5_0
pr_2_5_1
pr_2_6_0
pr_2_6_1
pr_2_7_0
pr_2_7_1
middle_2_0
middle_2_1
middle_2_2
middle_2_3
middle_2_4
middle_2_5
middle_2_6
middle_2_7
middle_2_8
middle_2_9
middle_2_10
middle_2_11
middle_2_12
middle_2_13
middle_2_14
middle_2_15
middle_2_16
middle_2_17
middle_2_18
middle_2_19
middle_2_20
middle_2_21
middle_2_22
middle_2_23
middle_2_24
middle_2_25
middle_2_26
middle_2_27
middle_2_28
middle_2_29
middle_2_30
middle_2_31
xl_3_0
xl_3_1
xl_3_2
xl_3_3
xl_3_4
xl_3_5
xl_3_6
xl_3_7
xl_3_8
xl_3_9
xl_3_10
xl_3_11
xl_3_12
xl_3_13
xl_3_14
xl_3_15
xl_3_16
xl_3_17
xl_3_18
xl_3_19
xl_3_20
xl_3_21
xl_3_22
xl_3_23
xl_3_24
xl_3_25
xl_3_26
xl_3_27
xl_3_28
xl_3_29
xl_3_30
xl_3_31
xr_3_0
xr_3_1
xr_3_2
xr_3_3
xr_3_4
xr_3_5
xr_3_6
xr_3_7
xr_3_8
xr_3_9
xr_3_10
xr_3_11
xr_3_12
xr_3_13
xr_3_14
xr_3_15
xr_3_16
xr_3_17
xr_3_18
xr_3_19
xr_3_20
xr_3_21
xr_3_22
xr_3_23
xr_3_24
xr_3_25
xr_3_26
xr_3_27
xr_3_28
xr_3_29
xr_3_30
xr_3_31
pr_3_0_0
pr_3_0_1
pr_3_1_0
pr_3_1_1
pr_3_2_0
pr_3_2_1
pr_3_3_0
pr_3_3_1
pr_3_4_0
pr_3_4_1
pr_3_5_0
pr_3_5_1
pr_3_6_0
pr_3_6_1
pr_3_7_0
pr_3_7_1
middle_3_0
middle_3_1
middle_3_2
middle_3_3
middle_3_4
middle_3_5
middle_3_6
middle_3_7
middle_3_8
middle_3_9
middle_3_10
middle_3_11
middle_3_12
middle_3_13
middle_3_14
middle_3_15
middle_3_16
middle_3_17
middle_3_18
middle_3_19
middle_3_20
middle_3_21
middle_3_22
middle_3_23
middle_3_24
middle_3_25
middle_3_26
middle_3_27
middle_3_28
middle_3_29
middle_3_30
middle_3_31
xl_4_0
xl_4_1
xl_4_2
xl_4_3
xl_4_4
xl_4_5
xl_4_6
xl_4_7
xl_4_8
xl_4_9
xl_4_10
xl_4_11
xl_4_12
xl_4_13
xl_4_14
xl_4_15
xl_4_16
xl_4_17
xl_4_18
xl_4_19
xl_4_20
xl_4_21
xl_4_22
xl_4_23
xl_4_24
xl_4_25
xl_4_26
xl_4_27
xl_4_28
xl_4_29
xl_4_30
xl_4_31
xr_4_0
xr_4_1
xr_4_2
xr_4_3
xr_4_4
xr_4_5
xr_4_6
xr_4_7
xr_4_8
xr_4_9
xr_4_10
xr_4_11
xr_4_12
xr_4_13
xr_4_14
xr_4_15
xr_4_16
xr_4_17
xr_4_18
xr_4_19
xr_4_20
xr_4_21
xr_4_22
xr_4_23
xr_4_24
xr_4_25
xr_4_26
xr_4_27
xr_4_28
xr_4_29
xr_4_30
xr_4_31
pr_4_0_0
pr_4_0_1
pr_4_1_0
pr_4_1_1
pr_4_2_0
pr_4_2_1
pr_4_3_0
pr_4_3_1
pr_4_4_0
pr_4_4_1
pr_4_5_0
pr_4_5_1
pr_4_6_0
pr_4_6_1
pr_4_7_0
pr_4_7_1
middle_4_0
middle_4_1
middle_4_2
middle_4_3
middle_4_4
middle_4_5
middle_4_6
middle_4_7
middle_4_8
middle_4_9
middle_4_10
middle_4_11
middle_4_12
middle_4_13
middle_4_14
middle_4_15
middle_4_16
middle_4_17
middle_4_18
middle_4_19
middle_4_20
middle_4_21
middle_4_22
middle_4_23
middle_4_24
middle_4_25
middle_4_26
middle_4_27
middle_4_28
middle_4_29
middle_4_30
middle_4_31
xl_5_0
xl_5_1
xl_5_2
xl_5_3
xl_5_4
xl_5_5
xl_5_6
xl_5_7
xl_5_8
xl_5_9
xl_5_10
xl_5_11
xl_5_12
xl_5_13
xl_5_14
xl_5_15
xl_5_16
xl_5_17
xl_5_18
xl_5_19
xl_5_20
xl_5_21
xl_5_22
xl_5_23
xl_5_24
xl_5_25
xl_5_26
xl_5_27
xl_5_28
xl_5_29
xl_5_30
xl_5_31
xr_5_0
xr_5_1
xr_5_2
xr_5_3
xr_5_4
xr_5_5
xr_5_6
xr_5_7
xr_5_8
xr_5_9
xr_5_10
xr_5_11
xr_5_12
xr_5_13
xr_5_14
xr_5_15
xr_5_16
xr_5_17
xr_5_18
xr_5_19
xr_5_20
xr_5_21
xr_5_22
xr_5_23
xr_5_24
xr_5_25
xr_5_26
xr_5_27
xr_5_28
xr_5_29
xr_5_30
xr_5_31
pr_5_0_0
pr_5_0_1
pr_5_1_0
pr_5_1_1
pr_5_2_0
pr_5_2_1
pr_5_3_0
pr_5_3_1
pr_5_4_0
pr_5_4_1
pr_5_5_0
pr_5_5_1
pr_5_6_0
pr_5_6_1
pr_5_7_0
pr_5_7_1
middle_5_0
middle_5_1
middle_5_2
middle_5_3
middle_5_4
middle_5_5
middle_5_6
middle_5_7
middle_5_8
middle_5_9
middle_5_10
middle_5_11
middle_5_12
middle_5_13
middle_5_14
middle_5_15
middle_5_16
middle_5_17
middle_5_18
middle_5_19
middle_5_20
middle_5_21
middle_5_22
middle_5_23
middle_5_24
middle_5_25
middle_5_26
middle_5_27
middle_5_28
middle_5_29
middle_5_30
middle_5_31
xl_6_0
xl_6_1
xl_6_2
xl_6_3
xl_6_4
xl_6_5
xl_6_6
xl_6_7
xl_6_8
xl_6_9
xl_6_10
xl_6_11
xl_6_12
xl_6_13
xl_6_14
xl_6_15
xl_6_16
xl_6_17
xl_6_18
xl_6_19
xl_6_20
xl_6_21
xl_6_22
xl_6_23
xl_6_24
xl_6_25
xl_6_26
xl_6_27
xl_6_28
xl_6_29
xl_6_30
xl_6_31
xr_6_0
xr_6_1
xr_6_2
xr_6_3
xr_6_4
xr_6_5
xr_6_6
xr_6_7
xr_6_8
xr_6_9
xr_6_10
xr_6_11
xr_6_12
xr_6_13
xr_6_14
xr_6_15
xr_6_16
xr_6_17
xr_6_18
xr_6_19
xr_6_20
xr_6_21
xr_6_22
xr_6_23
xr_6_24
xr_6_25
xr_6_26
xr_6_27
xr_6_28
xr_6_29
xr_6_30
xr_6_31
pr_6_0_0
pr_6_0_1
pr_6_1_0
pr_6_1_1
pr_6_2_0
pr_6_2_1
pr_6_3_0
pr_6_3_1
pr_6_4_0
pr_6_4_1
pr_6_5_0
pr_6_5_1
pr_6_6_0
pr_6_6_1
pr_6_7_0
pr_6_7_1
middle_6_0
middle_6_1
middle_6_2
middle_6_3
middle_6_4
middle_6_5
middle_6_6
middle_6_7
middle_6_8
middle_6_9
middle_6_10
middle_6_11
middle_6_12
middle_6_13
middle_6_14
middle_6_15
middle_6_16
middle_6_17
middle_6_18
middle_6_19
middle_6_20
middle_6_21
middle_6_22
middle_6_23
middle_6_24
middle_6_25
middle_6_26
middle_6_27
middle_6_28
middle_6_29
middle_6_30
middle_6_31
xl_7_0
xl_7_1
xl_7_2
xl_7_3
xl_7_4
xl_7_5
xl_7_6
xl_7_7
xl_7_8
xl_7_9
xl_7_10
xl_7_11
xl_7_12
xl_7_13
xl_7_14
xl_7_15
xl_7_16
xl_7_17
xl_7_18
xl_7_19
xl_7_20
xl_7_21
xl_7_22
xl_7_23
xl_7_24
xl_7_25
xl_7_26
xl_7_27
xl_7_28
xl_7_29
xl_7_30
xl_7_31
xr_7_0
xr_7_1
xr_7_2
xr_7_3
xr_7_4
xr_7_5
xr_7_6
xr_7_7
xr_7_8
xr_7_9
xr_7_10
xr_7_11
xr_7_12
xr_7_13
xr_7_14
xr_7_15
xr_7_16
xr_7_17
xr_7_18
xr_7_19
xr_7_20
xr_7_21
xr_7_22
xr_7_23
xr_7_24
xr_7_25
xr_7_26
xr_7_27
xr_7_28
xr_7_29
xr_7_30
xr_7_31
end