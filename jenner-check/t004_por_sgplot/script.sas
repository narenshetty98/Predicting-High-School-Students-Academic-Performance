/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 73-92):
   two of the sgplot bar-chart visualizations (school-by-sex clustered
   bars, and sex-by-school frequency bars). Logic and options are
   unchanged from the original; only the data source (infile -> inline
   datalines, see autoexec.sas) was substituted. */

*Plotting bar charts to visualise these findings;

proc sgplot data=por;
  vbar school / group=sex  groupdisplay=cluster datalabel datalabelattrs=(size=8 color=black);
  title "Bar Chart of School with Sex Grouped Bars";
run;

proc sgplot data=por;
  vbar sex / group=school stat=freq datalabel datalabelattrs=(size=8 color=black);
  title "Bar Chart of Sex Grouped by School";
run;
