/* Adapted from STAT448_Team14_Progress_code (1) (2) (1).sas (lines 64-69):
   the categorical-variable frequency pass. Logic and options are
   unchanged from the original; only the data source (infile -> inline
   datalines, see autoexec.sas) was substituted. */

*STARTING WITH CATEGORICAL VARIABELES;

*School - Proportion of students;
PROC FREQ DATA = por;
    TABLES school sex address Pstatus internet romantic Dalc Walc health failures reason Medu Fedu Mjob Fjob absences famrel Pstatus;
RUN;
