/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 49-55):
   the descriptive-statistics pass (mean/median/std/var/min/max) over age
   and the three grade fields. Logic and options are unchanged from the
   original; only the data source (infile -> inline datalines, see
   autoexec.sas) was substituted. */

*Descriptive statistics starts here--------------------------------------------------------;

*Getting the mean, median, mode, std,  min, max for continous variables;

proc means data=por mean median std var min max maxdec = 1;
  var age G1 G2 G3;
run;
