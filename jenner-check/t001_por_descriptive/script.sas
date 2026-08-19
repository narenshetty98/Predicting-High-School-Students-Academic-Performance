/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 22-27):
   the proc print / proc univariate descriptive pass over the Portuguese
   ("por") grades dataset. Logic and options are unchanged from the
   original; only the data source (infile -> inline datalines, see
   autoexec.sas) was substituted. */

proc univariate data=por;
var G1 G2 G3;
run;

proc print data=por(obs=10);
run;
