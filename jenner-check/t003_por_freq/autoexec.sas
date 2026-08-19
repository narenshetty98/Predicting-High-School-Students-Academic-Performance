/* cap input rows for the captured run */
options obs=100;

/* Mock sample matching the UCI Student Performance ("por") schema the
   original script reads via infile from student-por.csv (dsd dlm=";").
   Source dataset: https://archive.ics.uci.edu/dataset/320/student+performance
   (Cortez & Silva; pseudonymized; CC BY 4.0). No real student records are
   used here -- these rows are synthetic values in the documented ranges. */
data por;
	infile datalines dsd dlm=";" missover;
	input school $ sex $ age address $ famsize $ Pstatus $ Medu Fedu Mjob $ Fjob $ reason$ guardian $ traveltime
	studytime failures schoolsup $ famsup $ paid $ activities $ nursery $ higher $
	internet $ romantic $ famrel freetime goout Dalc Walc health absences G1 G2 G3;
	datalines;
GP;F;18;U;GT3;A;4;4;at_home;teacher;course;mother;2;2;0;yes;no;no;no;yes;yes;no;no;4;3;4;1;1;3;4;11;11;11
GP;F;17;U;GT3;T;1;1;at_home;other;course;father;1;2;0;no;yes;no;no;no;yes;yes;no;5;3;3;1;1;3;2;9;11;11
GP;F;15;U;LE3;T;1;1;at_home;other;other;mother;1;2;3;yes;no;no;no;yes;yes;yes;no;4;3;2;2;3;3;6;12;13;12
GP;F;15;U;GT3;T;4;2;health;services;home;mother;1;3;0;no;yes;yes;yes;yes;yes;yes;yes;3;2;2;1;1;5;0;14;14;14
GP;F;16;U;GT3;T;3;3;other;other;home;father;1;2;0;no;yes;yes;no;yes;yes;no;no;4;3;2;1;2;5;0;11;13;13
GP;M;16;U;LE3;T;4;3;services;other;reputation;mother;1;2;0;no;yes;yes;yes;yes;yes;yes;no;5;4;2;1;2;5;6;12;12;13
GP;M;16;U;LE3;T;2;2;other;other;home;mother;1;2;0;no;no;no;no;yes;yes;yes;no;4;4;4;1;1;3;0;13;12;13
GP;F;17;U;GT3;A;4;4;other;teacher;home;mother;2;2;0;yes;yes;no;no;yes;yes;no;no;4;1;3;1;4;1;12;13;12;13
GP;M;15;U;LE3;A;3;2;services;other;home;mother;1;2;0;no;yes;no;no;yes;yes;yes;no;4;2;3;1;3;2;0;15;16;15
GP;M;15;U;GT3;T;3;4;other;other;home;mother;1;2;0;no;yes;yes;no;yes;yes;yes;no;5;5;2;1;1;5;0;12;13;12
MS;F;18;R;GT3;T;3;2;services;other;other;mother;2;1;0;no;no;no;no;yes;yes;no;no;3;3;3;1;1;3;4;10;10;11
MS;F;18;R;LE3;T;1;1;other;other;course;mother;1;2;1;no;no;no;no;yes;yes;no;no;4;3;3;1;2;1;2;6;5;6
MS;M;17;U;LE3;T;2;2;services;services;course;mother;1;2;0;no;no;no;no;yes;yes;yes;no;5;4;2;2;3;5;4;8;9;10
MS;M;18;R;GT3;T;3;2;services;other;other;mother;2;3;1;no;no;no;no;yes;yes;no;no;4;2;3;1;3;3;18;9;9;9
MS;F;18;U;GT3;T;1;1;at_home;other;home;mother;1;2;0;no;no;no;no;no;yes;no;no;3;3;2;1;2;4;4;10;11;11
;
run;
