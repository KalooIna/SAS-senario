options obs=100;   /* cap input rows for the captured run */

/* The upstream script reads two datasets from a local libname (A211),
   which points at an on-disk exam folder that isn't part of the repo.
   We recreate A211 here as a work-backed library holding small, mock
   Patients and Measure datasets that match the column shape the script
   reads (ID / Age on Patients, ID / Weight on Measure), so scenarii1.sas
   below runs exactly as written against sample data. */
libname A211 (work);

data A211.Patients;
    input ID Age;
    datalines;
1 34
2 61
3 47
4 52
5 29
6 68
7 41
8 55
9 38
10 73
;
run;

data A211.Measure;
    input ID Weight;
    datalines;
1 72
2 88
3 65
4 91
5 58
6 80
7 69
8 95
9 61
10 84
;
run;
