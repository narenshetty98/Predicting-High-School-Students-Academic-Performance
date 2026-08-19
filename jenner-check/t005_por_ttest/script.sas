/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 152-164):
   the two-sample t-tests for the final grade (G3) by school and by sex.
   Logic and options are unchanged from the original; only the data
   source (infile -> inline datalines, see autoexec.sas) was substituted. */

/* T-test for the variable 'school' for G3 */
proc ttest data=por;
   class school;
   var G3;
   title 'T-test for Final Grade by School';
run;

/* T-test for the variable 'sex' for G3 */
proc ttest data=por;
   class sex;
   var G3;
   title 'T-test for Final Grade by Sex';
run;
