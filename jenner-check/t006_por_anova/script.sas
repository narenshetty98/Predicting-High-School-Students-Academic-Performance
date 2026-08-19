/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 191-196):
   the ANOVA + Tukey HSD test for final grade (G3) by father's job.
   Logic and options are unchanged from the original; only the data
   source (infile -> inline datalines, see autoexec.sas) was substituted. */

proc anova data=por;
   class Fjob;
   model G3 = Fjob;
   title 'ANOVA for Final Grade by Father''s Job';
   means Fjob /hovtest tukey cldiff;
run;
