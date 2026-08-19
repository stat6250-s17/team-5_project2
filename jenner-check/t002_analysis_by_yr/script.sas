* --- Jenner bundle note --------------------------------------------------- ;
* Adapted from STAT6250-02_s17-team-5_project2_data_analysis_by_YR.sas. That ;
* file %includes data_preparation.sas (PROC HTTP + PROC IMPORT over the      ;
* wire) to build ClassEnroll14F12_raw / ClassEnroll14M12_raw /               ;
* CoursesTaught14_NCLB_raw, then runs these three research-question steps.   ;
* Jenner has no outbound network access and the runner sends script text     ;
* only, so the upstream datasets are rebuilt here from a small, real         ;
* excerpt of the same four public California Dept. of Education files       ;
* (inlined as DATALINES, same column layout as data_preparation.sas). The    ;
* three PROC steps below are the original _by_YR logic, with two dataset/   ;
* column-name typos fixed to match what data_preparation.sas actually       ;
* produces: CorseCode -> CourseCode, and CoursesTaught14_raw ->             ;
* CoursesTaught14_NCLB_raw (the dataset data_preparation.sas creates).       ;
* --------------------------------------------------------------------------;

data ClassEnroll14F12_raw;
    length CountyName $15 DistrictName $39 SchoolName $52 ClassID $19 FileCreated $10;
    input AcademicYear DistrictCode SchoolCode CountyName $ DistrictName $ SchoolName $
          ClassID $ CourseCode GradeLevel GenderCode $ EnrollNoEthRptd EnrollAmInd
          EnrollAsian EnrollPacIsl EnrollFilipino EnrollHispanic EnrollAfrAm EnrollWhite
          EnrollTwoOrMore EnrollTotal EnrollEL FileCreated $;
    datalines;
1415 3367033 3331600 RIVERSIDE Corona-Norco_Unified Corona_High 07-01-I05 2480 12 F 0 0 1 0 1 6 0 3 1 12 0 2/8/2016
1415 3367033 3334232 RIVERSIDE Corona-Norco_Unified Norco_High 03-01-N201 2480 12 F 0 1 2 0 0 1 0 11 0 15 0 2/8/2016
1415 3367033 3334232 RIVERSIDE Corona-Norco_Unified Norco_High 06-01-N103 2481 12 F 0 0 3 0 0 2 0 1 0 6 0 2/8/2016
1415 3367033 110627 RIVERSIDE Corona-Norco_Unified Eleanor_Roosevelt_High 03-01-C104 2480 12 F 1 0 4 0 1 4 1 3 0 14 0 2/8/2016
1415 3367033 110627 RIVERSIDE Corona-Norco_Unified Eleanor_Roosevelt_High 03-01-C206 2483 12 F 2 0 4 0 1 3 3 4 1 18 0 2/8/2016
1415 161234 130054 ALAMEDA Newark_Unified Newark_Memorial_High 6313457 2480 12 F 0 0 3 0 3 5 1 4 0 16 0 2/8/2016
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 04-01-307 2480 12 F 0 0 9 0 6 3 1 1 1 21 0 2/8/2016
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 08-01-105 2483 12 F 0 0 9 0 5 1 0 0 1 16 0 2/8/2016
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 03-01-D-23 2483 12 F 0 0 11 0 2 0 0 3 0 16 0 2/8/2016
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 03-01-D-6 2481 12 F 0 0 12 0 0 0 0 2 1 15 0 2/8/2016
;
run;

data ClassEnroll14M12_raw;
    length CountyName $15 DistrictName $39 SchoolName $52 ClassID $19 FileCreated $10;
    input AcademicYear DistrictCode SchoolCode CountyName $ DistrictName $ SchoolName $
          ClassID $ CourseCode GradeLevel GenderCode $ EnrollNoEthRptd EnrollAmInd
          EnrollAsian EnrollPacIsl EnrollFilipino EnrollHispanic EnrollAfrAm EnrollWhite
          EnrollTwoOrMore EnrollTotal EnrollEL FileCreated $;
    datalines;
1415 3367033 3331600 RIVERSIDE Corona-Norco_Unified Corona_High 06-01-K03 2480 12 M 0 0 1 1 0 8 0 2 0 12 0 2/8/2016
1415 3367033 3331600 RIVERSIDE Corona-Norco_Unified Corona_High 07-01-I05 2480 12 M 0 0 4 0 1 8 1 3 0 17 1 2/8/2016
1415 3367033 3334232 RIVERSIDE Corona-Norco_Unified Norco_High 03-01-N201 2480 12 M 0 0 0 0 0 5 0 13 0 18 0 2/8/2016
1415 3367033 3334232 RIVERSIDE Corona-Norco_Unified Norco_High 06-01-N103 2481 12 M 0 0 0 0 0 1 0 8 0 9 0 2/8/2016
1415 3367033 110627 RIVERSIDE Corona-Norco_Unified Eleanor_Roosevelt_High 03-01-C104 2480 12 M 1 0 8 0 3 3 2 2 0 19 0 2/8/2016
1415 3367033 110627 RIVERSIDE Corona-Norco_Unified Eleanor_Roosevelt_High 03-01-C206 2483 12 M 0 0 5 0 0 1 1 3 0 10 0 2/8/2016
1415 161234 130054 ALAMEDA Newark_Unified Newark_Memorial_High 6313457 2480 12 M 0 0 4 2 1 2 0 2 1 12 0 2/8/2016
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 04-01-307 2480 12 M 0 0 13 0 5 2 0 0 0 20 0 2/8/2016
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 08-01-105 2483 12 M 0 0 11 0 1 0 0 1 0 13 0 2/8/2016
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 03-01-D-23 2483 12 M 0 0 13 0 0 0 0 5 0 18 0 2/8/2016
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 03-01-D-6 2481 12 M 0 1 15 0 0 1 0 4 1 22 0 2/8/2016
;
run;

data CoursesTaught14_NCLB_raw;
    length CountyName $15 DistrictName $39 SchoolName $52 ClassID $19
           UC_CSU_Approved $1 NCLB_Core $1 NCLB_HQT $1 DistanceLearning $1
           IndependentStudy $1;
    input AcademicYear DistrictCode schoolCode CountyName $ DistrictName $ SchoolName $
          ClassID $ CourseCode ClassCourseID UC_CSU_Approved $ NCLB_Core $ NCLB_HQT $
          DistanceLearning $ IndependentStudy $ Enrollment;
    datalines;
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 04-01-D-6 2481 2095408 Y Y B N N 38
1415 161234 130054 ALAMEDA Newark_Unified Newark_Memorial_High 6313457 2480 2080380 Y Y B N N 28
1415 161234 130054 ALAMEDA Newark_Unified Newark_Memorial_High 23172159 2483 2080110 Y Y B N N 16
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 03-01-307 2480 2081349 Y Y A N N 27
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 9/1/1951 2481 2081771 Y Y B N N 33
;
run;

*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;
*
Question: What are the top ten schools have most people selected Multi-course Mathematics?
(Rationale: This would help to know which schools has better education and learning
motivation in math in California.)
Note: Hispanic or Latino students has a big percentages in this data, mostly over 90% are Hispanic or Latino students.

Methodology: Use PROC PRINT to print out the first 10 observations, for the course code column in the dataset created in the data prep file.
which are Classenrollment14f12 and Classenrollment14m12, then compare which had course code between 2400 to 2433.

Limitations: There might be classes close to mathematics but not listed in the AssignmentCode file.

Followup Steps:
;

proc print
        data= ClassEnroll14F12_raw (obs=10)
    ;
    id
        SchoolCode
    ;
    var
        CourseCode
    ;
run;

proc print
        data= ClassEnroll14M12_raw (obs=10)
    ;
    id
        SchoolCode
    ;
    var
        CourseCode
    ;
run;

*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;
*
Question:  Does ethnic affects what class they pick?
(Rationale: This would help people or state education department to know which ethnic group
student more into what kind of classes and want they want to be in the future maybe.)

Methodology: Use proc means to find the sum for the columns EnrollAmInd, EnrollAsian, etc
in the ClassEnroll14F12_raw / ClassEnroll14M12_raw files created in data preparation.
Then see which one has the highest number.

Limitations: The limition must be Hispanic or Latino students has a big percentages in this data, mostly over 90% are Hispanic or Latino students.
Followup Steps:
;

proc means
        data= ClassEnroll14F12_raw
        sum
    ;
    id
        SchoolCode
    ;
    var
    EnrollNoEthRptd	EnrollAmInd	EnrollAsian	EnrollPacIsl	EnrollFilipino	EnrollHispanic	EnrollAfrAm	EnrollWhite	EnrollTwoOrMore	EnrollTotal	EnrollEL
    ;
run;

proc means
        data= ClassEnroll14M12_raw
        sum
    ;
    id
        SchoolCode
    ;
    var
    EnrollNoEthRptd	EnrollAmInd	EnrollAsian	EnrollPacIsl	EnrollFilipino	EnrollHispanic	EnrollAfrAm	EnrollWhite	EnrollTwoOrMore	EnrollTotal	EnrollEL
    ;
run;

*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;
*
Question: What are the top five districts that have most teachers in school?
(Rationale:  This would help us to know which districts have bigger teaching force and more
teacher selections in a class.)
note: Teacher does have different types in different school.
Methodology: Use PROC PRINT to print out the first 5 observations, for the column Enrollment in the dataset created in the data prep file.
Limitations: Different type teachers teachs different kinds of class or even dont teach, so its may or may not affect the result.
Followup Steps:
;

proc print
        data= CoursesTaught14_NCLB_raw (obs=5)
    ;
    id
        SchoolCode
    ;
    var
        Enrollment
    ;
run;
