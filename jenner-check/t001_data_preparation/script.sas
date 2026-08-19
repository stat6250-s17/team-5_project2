*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

*
[Dataset 1 Name] ClassEnrollment14F12.csv (Jenner bundle: small excerpt)

[Dataset Description] This dataset pertains to Class Enrollment records
for 2014 for students by gender and ethnicity and by type of course and
specific class. A record is created for every class, gender and ethnicity
in a school that has students enrolled on Information Day and includes
unduplicated count of students in a class. Original source pertains to
class enrollment by 12th grade female students.

[Experimental Unit Description] Schools within California

[Data Source]http://www3.cde.ca.gov/download/dq/ClassEnrollment14.zip

[Data Dictionary]http://www.cde.ca.gov/ds/sd/df/fsclassenroll.asp

[Unique ID Schema] DistrictCode, SchoolCode, ClassID, and CourseCode form a Primary
key, a unique ID.

--

[Dataset 2 Name] ClassEnrollment14M12.csv (Jenner bundle: small excerpt)

[Dataset Description] Same as above, pertaining to class enrollment by
12th grade male students.

[Data Source]http://www3.cde.ca.gov/download/dq/ClassEnrollment14.zip

--

[Dataset 3 Name] AssignmentCodes.csv (Jenner bundle: small excerpt)

[Dataset Description] This dataset contains information pertaining
to staff assignment record, matching unique course codes to course
descriptions.

[Data Source]http://www3.cde.ca.gov/download/dq/AssignmentCodes12On.xls

--
[Dataset 4 Name] CoursesTaught14_NCLB.csv (Jenner bundle: small excerpt)

[Dataset Description] This dataset provides information about teachers
assigned to specific courses and class sections, filtered for teachers
that are NCLB-qualified.

[Data Source]http://www3.cde.ca.gov/download/dq/CoursesTaught14.zip
;


* --- Jenner bundle note --------------------------------------------------- ;
* The original script pulls these four CDE DataQuest files over the wire     ;
* with PROC HTTP + PROC IMPORT (%loadDataIfNotAlreadyAvailable). Jenner runs ;
* have no outbound network access and the runner uploads script text only    ;
* (no data files), so this bundle substitutes a small, real excerpt of the   ;
* same four public California Dept. of Education files, inlined below as    ;
* DATALINES with the original column layout. Everything from the sort and   ;
* check raw datasets step onward is the original data_preparation.sas       ;
* logic, unmodified.                                                        ;
* --------------------------------------------------------------------------;

data ClassEnroll14F12;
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
1415 1965094 1939537 LOS_ANGELES West_Covina_Unified West_Covina_High 33_Y_53_3 2100 12 F 0 0 0 0 0 3 1 0 0 4 0 2/8/2016
;
run;

data ClassEnroll14M12;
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

data AssignmentCodes;
    length AssignmentName $60 AssignmentType $1 AssignmentSubject $30
           AP_Course $1 IB_Course $1 CTE_Course $1 MeetsUC_CSU_Requirements $1
           EffectiveStartDate $10 EffectiveEndDate $10;
    input AssignmentCode AssignmentName $ AssignmentType $ AssignmentSubject $
          AP_Course $ IB_Course $ CTE_Course $ MeetsUC_CSU_Requirements $
          EffectiveStartDate $ EffectiveEndDate $;
    datalines;
2100 Reading_improvement/developmental_reading T English_Language_Arts N N N N 7/1/1990 .
2403 Beginning_algebra/algebra_I_(one_year_course) T Mathematics N N N U 7/1/1990 .
2480 AP_Calculus_AB T Mathematics Y N N Y 7/1/1990 .
2481 AP_Calculus_BC T Mathematics Y N N Y 7/1/1990 .
2483 AP_Statistics T Mathematics Y N N Y 7/1/1990 .
;
run;

data CoursesTaught14_NCLB;
    length CountyName $15 DistrictName $39 SchoolName $52 ClassID $19
           UC_CSU_Approved $1 NCLB_Core $1 NCLB_HQT $1 DistanceLearning $1
           IndependentStudy $1 MultipleTeacherCode $1 CTE_FundingProvider $1
           SEID_Indicator $1;
    input AcademicYear DistrictCode schoolCode CountyName $ DistrictName $ SchoolName $
          ClassID $ CourseCode ClassCourseID UC_CSU_Approved $ NCLB_Core $ NCLB_HQT $
          DistanceLearning $ IndependentStudy $ MultipleTeacherCode $ CTE_FundingProvider $
          Enrollment SEID_Indicator $;
    datalines;
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 04-01-D-6 2481 2095408 Y Y B N N . . 38 Y
1415 161234 130054 ALAMEDA Newark_Unified Newark_Memorial_High 6313457 2480 2080380 Y Y B N N . . 28 Y
1415 161234 130054 ALAMEDA Newark_Unified Newark_Memorial_High 23172159 2483 2080110 Y Y B N N . . 16 Y
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 03-01-307 2480 2081349 Y Y A N N . . 27 Y
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 9/1/1951 2481 2081771 Y Y B N N . . 33 Y
1415 161242 134668 ALAMEDA New_Haven_Unified James_Logan_High 08-01-105 2483 2081639 Y Y B N N . . 29 Y
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 04-01-I-9 2480 2095422 Y Y B N N . . 25 Y
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 02-01-D-6 2481 2095272 Y Y B N N . . 36 Y
1415 175101 130096 ALAMEDA Pleasanton_Unified Foothill_High 04-01-D-23 2483 2095401 Y Y B N N . . 36 Y
;
run;


* sort and check raw datasets for duplicates with respect to their unique ids,
  removing blank rows, if needed;

proc sort
    nodupkey
    data=ClassEnroll14F12
    dupout=ClassEnroll14F12_dups
    out=ClassEnroll14F12_sorted;

    by
        DistrictCode
        SchoolCode
        ClassID
        CourseCode;
run;
proc sort
    nodupkey
    data=ClassEnroll14M12
    dupout=ClassEnroll14M12_dups
    out=ClassEnroll14M12_sorted;

    by
        DistrictCode
        SchoolCode
        ClassID
        CourseCode;
run;
proc sort
    nodupkey
    data=AssignmentCodes
    dupout=AssignmentCodes_dups
    out=AssignmentCodes_sorted;

    by
        AssignmentCode;
run;
proc sort
    nodupkey
    data=CoursesTaught14_NCLB
    dupout=CoursesTaught14_NCLB_dups
    out=CoursesTaught14_NCLB_sorted;

    by
        ClassID;
run;

* Variables in ClassEnroll14F12_raw and ClassEnroll14M12_raw relating to student
  enrollment information and student demographics such as self-identified ethnicity
  and gender by school and district. Set up variables in each file with keep/retain
  statements;

data ClassEnroll14F12_raw;
    set ClassEnroll14F12_sorted;

    keep
        AcademicYear
        DistrictCode
        SchoolCode
        CountyName
        DistrictName
        SchoolName
        ClassID
        CourseCode
        GradeLevel
        GenderCode
        EnrollNoEthRptd
        EnrollAmInd
        EnrollAsian
        EnrollPacIsl
        EnrollFilipino
        EnrollHispanic
        EnrollAfrAm
        EnrollWhite
        EnrollTwoorMore
        EnrollTotal
        EnrollEL;

    retain
        AcademicYear
        DistrictCode
        SchoolCode
        CountyName
        DistrictName
        SchoolName
        ClassID
        CourseCode
        GradeLevel
        GenderCode
        EnrollNoEthRptd
        EnrollAmInd
        EnrollAsian
        EnrollPacIsl
        EnrollFilipino
        EnrollHispanic
        EnrollAfrAm
        EnrollWhite
        EnrollTwoorMore
        EnrollTotal
        EnrollEL;

run;

data ClassEnroll14M12_raw;
    set ClassEnroll14M12_sorted;

    keep
        AcademicYear
        DistrictCode
        SchoolCode
        CountyName
        DistrictName
        SchoolName
        ClassID
        CourseCode
        GradeLevel
        GenderCode
        EnrollNoEthRptd
        EnrollAmInd
        EnrollAsian
        EnrollPacIsl
        EnrollFilipino
        EnrollHispanic
        EnrollAfrAm
        EnrollWhite
        EnrollTwoorMore
        EnrollTotal
        EnrollEL;

    retain
        AcademicYear
        DistrictCode
        SchoolCode
        CountyName
        DistrictName
        SchoolName
        ClassID
        CourseCode
        GradeLevel
        GenderCode
        EnrollNoEthRptd
        EnrollAmInd
        EnrollAsian
        EnrollPacIsl
        EnrollFilipino
        EnrollHispanic
        EnrollAfrAm
        EnrollWhite
        EnrollTwoorMore
        EnrollTotal
        EnrollEL;

run;
* Variables in AssignmentCodes relating to class and course description information.
  Set up variables in each file with keep/retain statements;

data AssignmentCodes_raw;
    set AssignmentCodes_sorted;

    keep
        AssignmentCode
        AssignmentName
        AssignmentType
        AssignmentSubject
        AP_Course
        IB_Course
        CTE_Course
        MeetsUC_CSU_Requirements;

    retain
        AssignmentCode
        AssignmentName
        AssignmentType
        AssignmentSubject
        AP_Course
        IB_Course
        CTE_Course
        MeetsUC_CSU_Requirements;

run;
* Variables in CoursesTaught14_NCLB relating to class and course description information.
  Set up variables in each file with keep/retain statements;

data CoursesTaught14_NCLB_raw;
    set CoursesTaught14_NCLB_sorted;

    keep
        AcademicYear
        DistrictCode
        schoolCode
        CountyName
        DistrictName
        SchoolName
        ClassID
        CourseCode
        ClassCourseID
        UC_CSU_Approved
        NCLB_Core
        NCLB_HQT
        DistanceLearning
        IndependentStudy
        Enrollment;

    retain
        AcademicYear
        DistrictCode
        schoolCode
        CountyName
        DistrictName
        SchoolName
        ClassID
        CourseCode
        ClassCourseID
        UC_CSU_Approved
        NCLB_Core
        NCLB_HQT
        DistanceLearning
        IndependentStudy
        Enrollment;

run;

* Combine files vertically to add male student data (ClassEnroll14M12_raw) to female
  student data (ClassEnroll14F12_raw) to calculate whole student population results for
  12th-grade students. Concatenate files and set length of variables with differing lengths
  in the source files to a new default length in the resulting all_student_enrollment file;

 data all_student_enrollment;
    length
        DistrictName    $39.
        SchoolName    $52.
        ClassID    $19.;

    format
        DistrictName    $39.
        SchoolName    $52.
        ClassID    $19.;

    set ClassEnroll14M12_raw ClassEnroll14F12_raw;

run;

* Prepare to combine files horizontally to accumulate information about course info.
  Files must be sorted on the merge variable for a one-to-one match. CourseCode/
  AssignmentCode is unique for each course offered. Sort files on
  AssignmentCode in Assignmentcodes_raw, and CourseCode in Coursestaught14_nclb_raw
  before merging;

proc sort data=Assignmentcodes_raw;
    by AssignmentCode;

run;

proc sort data=Coursestaught14_nclb_raw;
    by CourseCode;

run;

* Course description and teacher info in Course_Teacher_Info is merged with class
  enrollment data for all students in all_student_enrollment to combine course information
  and teacher qualification (NCLB qualification and type - by
  exam, by subject, by HOUSE exemption, etc.) data. The new resulting dataset
  ap_math_students is filtered to include only students enrolled in ap-level math courses;

data Course_Teacher_Info;
    merge AssignmentCodes_raw(rename=(AssignmentCode=CourseCode)) Coursestaught14_nclb_raw;

    by CourseCode;

run;

* Sort student info master file by Course info before merging with Course_Teacher_info file;

proc sort data=all_student_enrollment;
    by CourseCode;

run;

* Select all students who are enrolled in AP Math courses and subset as ap_math_students file;

data ap_math_students;
    merge all_student_enrollment Course_Teacher_Info;

    by CourseCode;
        if AssignmentSubject='Mathematics' and AP_Course='Y';

run;

* This step investigates percentages of each ethnicity of students available to determine
  if non-European ethnic students have gained more opportunity and access to tech career
  pathways through their representative enrollment in advanced math classes.
  Accumulated percentages of students of designated ethnic groups are calculated in the
  subsetted file ap_math_summary_by_ethnicity;

data ap_math_summary_by_ethnicity
    (keep=
    American_Indian
    Asian
    Pacific_Islander
    Filipino
    Hispanic
    African_American
    White
    Two_or_More);

    set ap_math_students end=last;

    format
        American_Indian
        Asian
        Pacific_Islander
        Filipino
        Hispanic
        African_American
        White
        Two_or_More percent8.2;

    EnrollAmInd_Sum+EnrollAmInd;
    EnrollAsian_Sum+EnrollAsian;
    EnrollPacIsl_Sum+EnrollPacIsl;
    EnrollFilipino_Sum+EnrollFilipino;
    EnrollHispanic_Sum+EnrollHispanic;
    EnrollAfrAm_Sum+EnrollAfrAm;
    EnrollWhite_Sum+EnrollWhite;
    EnrollTwoorMore_Sum+EnrollTwoorMore;
    EnrollTotal_Sum+EnrollTotal;

    American_Indian=EnrollAmInd_Sum/EnrollTotal_Sum;
    Asian=EnrollAsian_Sum/EnrollTotal_Sum;
    Pacific_Islander=EnrollPacIsl_Sum/EnrollTotal_Sum;
    Filipino=EnrollFilipino_Sum/EnrollTotal_Sum;
    Hispanic=EnrollHispanic_Sum/EnrollTotal_Sum;
    African_American=EnrollAfrAm_Sum/EnrollTotal_Sum;
    White=EnrollWhite_Sum/EnrollTotal_Sum;
    Two_or_More=EnrollTwoorMore_Sum/EnrollTotal_Sum;

    if last;

run;

* This step investigates percentages of each gender of students to determine
  if female students have gained more opportunity and access to tech career
  pathways through their representative enrollment in advanced math classes.
  Accumulated percentages of students of each gender are calculated in the
  subsetted file ap_math_students_by_gender;

data ap_math_students_by_gender noobs

    (keep=
        Female_Enrollment
        Male_Enrollment);

    set ap_math_students end=last;

    format
        Female_Enrollment
        Male_Enrollment percent8.2;

    if GenderCode='F' then
        EnrollFemale_Sum+EnrollTotal;

    else if GenderCode='M' then
        EnrollMale_Sum+EnrollTotal;

    EnrollTotal_Sum+EnrollTotal;

    Female_Enrollment=EnrollFemale_Sum/EnrollTotal_Sum;
    Male_Enrollment=EnrollMale_Sum/EnrollTotal_Sum;

    if last;

run;

* Prepare student enrollment data to be grouped and displayed by district.
  Sort ap_math_students file by DistrictName for use in proc means;

proc sort data=ap_math_students out=ap_math_students_by_district;
	by DistrictName;

run;

* Sum up student AP-math enrollment by district in sorted ap_math_students_by_district
  file and output results to summary_by_district, with additional new column named
  DistrictAPEnrollment;

proc means noprint data=ap_math_students_by_district;
    var EnrollTotal;

    by DistrictName;

    output out=summary_by_district sum(EnrollTotal)=DistrictAPEnrollment;

run;

* This is to investigate which districts offer the most opportunity for
  students in terms of classes at the AP level in math as well as
  participation levels in terms of enrollment.

  Create a top-10 list of districts with the highest enrollment of students
  in AP-math. Prepare for use in proc freq for display by first sorting
  summary_by_district file just created by descending DistrictAPEnrollment
  and output results to new file, ap_summary_by_district
  for use in creating table in proc freq;

proc sort data=summary_by_district out=ap_summary_by_district;
    by descending DistrictAPEnrollment;

run;

* Create table cross-tabulating DistrictName and DistrictAPEnrollment and
  output as DistrictAPTotals file for printing in order of descending
  DistrictAPEnrollment;

proc freq data=ap_summary_by_district noprint;

    tables DistrictName*DistrictAPEnrollment / nopercent nocum out=DistrictAPTotals;

run;

proc sort data=DistrictAPTotals;

by descending DistrictAPEnrollment;

run;

  * Embed a data statement to limit the number of observations displayed.Tried
	  doing this in a proper separate data statement, but for some
	  reason it didn't work the same way;

 data DistrictAPTotals10;
    set DistrictAPTotals (obs=10);

run;

* Sort ap_math_students file just created by SchoolName for use proc means;

proc sort data=ap_math_students out=ap_math_students_by_school;
    by SchoolName;

run;

* Sum up student AP-math enrollment by school in sorted ap_math_students_by_school
  file and output results to summary_by_school, with additional new column named
  SchoolAPEnrollment;

proc means noprint data=ap_math_students_by_school;
    var EnrollTotal;

    by SchoolName;

    output out=summary_by_school sum(EnrollTotal)=SchoolAPEnrollment;

run;

* This is to investigate which schools offer the most opportunity for
  students in terms of classes at the AP level in math as well as
  participation levels in terms of enrollment.

  Create a top-10 list of schools with the highest enrollment of students
  in AP-math. Prepare for use in proc freq for display by first sorting
  summary_by_school file just created by descending SchoolAPEnrollment
  and output results to new file, ap_summary_by_school
  for use in creating table in proc freq;

proc sort data=summary_by_school out=ap_summary_by_school;
    by descending SchoolAPEnrollment;

run;

* Create table cross-tabulating SchoolName and SchoolAPEnrollment and
  output as SchoolAPTotals file for printing in order of descending
  SchoolAPEnrollment;

proc freq data=ap_summary_by_school noprint;

    tables SchoolName*SchoolAPEnrollment / nopercent nocum
    out=SchoolAPTotals;

run;

data SchoolAPTotals10;
    set SchoolAPTotals (obs=10);

run;

proc print data=ap_math_summary_by_ethnicity noobs;
    var
    American_Indian
    Asian
    Pacific_Islander
    Filipino
    Hispanic
    African_American
    White
    Two_or_More;
run;

proc print data=ap_math_students_by_gender noobs;
    var
    Female_Enrollment
    Male_Enrollment;
run;

proc print data=DistrictAPTotals10;
run;

proc print data=SchoolAPTotals10;
run;
