/* Mock stand-in for WORK.IMPORT (the original reads an imported CSV): 40 rows, same two columns the analysis uses. */
data WORK.IMPORT;
	input id Vehicle_Damage $ Annual_Premium;
	datalines;
1 Yes 34464
2 No 32068
3 Yes 34643
4 No 27109
5 Yes 30419
6 No 27720
7 Yes 42671
8 No 31544
9 Yes 42221
10 No 30493
11 Yes 38368
12 No 30111
13 Yes 26003
14 No 34131
15 Yes 39038
16 No 31992
17 Yes 25851
18 No 18536
19 Yes 30662
20 No 26190
21 Yes 37832
22 No 28724
23 Yes 39125
24 No 25146
25 Yes 37852
26 No 31364
27 Yes 32033
28 No 39305
29 Yes 39339
30 No 36182
31 Yes 32278
32 No 24562
33 Yes 33935
34 No 28361
35 Yes 39792
36 No 30490
37 Yes 33315
38 No 23258
39 Yes 32876
40 No 36325
;
run;

ods noproctitle;
ods graphics / imagemap=on;

/* Test for normality */
proc univariate data=WORK.IMPORT normal mu0=0;
	ods select TestsForNormality;
	class Vehicle_Damage;
	var Annual_Premium;
run;

/* t test */
proc ttest data=WORK.IMPORT sides=2 h0=0 plots(showh0);
	class Vehicle_Damage;
	var Annual_Premium;
run;
