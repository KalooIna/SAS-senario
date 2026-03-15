/* Screnarii1 */

%let path = C:\Users\25H2\Documents\exam\A211 ;
libname A211 clear ;
libname A211 "&path" ;

/* worting A211.Patients by ID */
proc sort data = A211.Patients
			out = work.Patients ;
	by descending ID ;
run ;

title1 A211.Patients ;
proc print data = A211.Patients ;
run ;
title1 work.Patients ;
proc print data = work.Patients ;
run ;

/* sorting A211.Measure by ID */
proc sort data = A211.Measure
	out = work.Measure ;
	by descending ID ;
run ;

title1 A211.Measure ;
proc print data = A211.Measure ;
run ;
title1 work.Measure ;
proc print data = work.Measure ;
run ;

/* merge Patients and Measure into work.merge */
data work.merge ;
	merge A211.Patients A211.Measure ;
	by ID ;
run ;
title1 work.Merge ;
proc print data = work.merge ;
run ;

/* select patients with age < 50 */
title1 work.Merge with age under 50 ;
proc print data = work.merge ;
	where age < 50 ;
run ;

/* sort age by descending order */
proc sort data = work.merge
	out = work.Sortpatients ;
	by descending age ;
run ;
title1 work.Sortpatients ;
proc print data = work.Sortpatients ;
run ;

/* question 1 : value of Age for observation 6 of work.Sortpatients */
title1 value of Age for observation 6 of work.Sortpatients ;
proc print data = work.Sortpatients( firstobs = 6 obs = 6 ) ;
    var Age ;
run ;
data _null_ ;
    set work.Sortpatients ;
    if _N_ = 6 then call symputx( "answer1" , Age ) ;
run ;

/* question 2 : value of Weight for observation 3 of work.Sortpatients */
title1 value of Weight for observation 3 of work.Sortpatients ;
proc print data = work.Sortpatients( firstobs = 3 obs = 3 ) ;
    var Weight ;
run ;
data _null_ ;
    set work.Sortpatients ;
    if _N_ = 3 then call symputx( "answer2" , Weight ) ;
run ;

data _null_ ;
    file "C:\Users\25H2\Documents\exam\exam_Scenarii1_answers_firstnameLASTNAME.txt" ;
	put "SAS exam, Scenarii1                                        - firstname LASTNAME" ;
	put ;
	put ;
    put "Question 1 : The value of Age for observation 6 in Work.Sortpatients is &answer1 ." ;
    put "Question 2 : The value of Weight for observation 3 in Work.Sortpatients is &answer2 ." ;
run ;
