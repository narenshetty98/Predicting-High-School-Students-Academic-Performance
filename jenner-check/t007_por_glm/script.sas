/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 291-295):
   the smallest PROC GLM model in the script (final grade regressed on
   age and absences, with Tukey means comparisons). Logic and options are
   unchanged from the original; only the data source (infile -> inline
   datalines, see autoexec.sas) was substituted. */

proc glm data=por;
    model G3 = age absences;
    means age absences / tukey cl;
    ods select OverallANOVA ModelANOVA Means TukeyGrouping;
run;
quit;
