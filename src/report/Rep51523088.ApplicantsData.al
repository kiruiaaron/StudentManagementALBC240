report 51523088 "Applicants Data"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Applicants Data.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Application Form Header")
        {
            DataItemTableView = ORDER(Ascending);
            RequestFilterFields = "Application No.",Campus,"First Choice Course",Cohort,"Academic Year",Select,"Batch No.","Admissible Status",Status,"Application Date";
            column(ApplicationNo_ApplicationFormHeader;"Application No.")
            {
            }
            column(Names;FullName)
            {
            }
            column(MeanGradeAcquired_ApplicationFormHeader;"Mean Grade Acquired")
            {
            }
            column(Campus_ApplicationFormHeader;Campus)
            {
            }
            column(AdmissibleStatus_ApplicationFormHeader;"Admissible Status")
            {
            }
            column(CourseName;CourseName)
            {
            }
            column(PeriodFilter;PeriodFilter)
            {
            }
            column(AcademicYear_ApplicationFormHeader;"Academic Year")
            {
            }
            column(Maths;Math)
            {
            }
            column(Eng;Eng)
            {
            }
            column(Other_Subjects;OtherSubj)
            {
            }
            column(Age;AgeCacl)
            {
            }
            column(ALevel_ApplicationFormHeader;"A Level")
            {
            }
            column(Qualification;Qualification)
            {
            }
            column(AddressforCorrespondence1_ApplicationFormHeader;"Address for Correspondence1"+' '+"Post Code")
            {
            }
            column(PostCode_ApplicationFormHeader;"Telephone No. 1")
            {
            }
            column(ModeofStudy_ApplicationFormHeader;studenttype)
            {
            }
            column(Comment;Comment)
            {
            }
            column(Counter;Counter)
            {
            }
            column(Student_Names;Surname+' '+"Other Names")
            {
            }
            column("Count";COUNT)
            {
            }
            column(StudentNo_;"Student No")
            {
            }
            column(Work_Years;WorkYears)
            {
            }
            column(AcademicYear;AcademicY)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CLEAR(StudentNo);
                
                /*IF AppRec.GET ("Application No.") THEN
                  StudentNo:= AppRec."Student No";*/
                  //Get Academic Year for Cohort
                    IF IntakeSetup.GET(GETFILTER(Cohort)) THEN BEGIN
                       AcademicY:=IntakeSetup."Academic Year";
                    END;
                
                   //Get Course Name
                    IF ProgrammeSetUp.GET(GETFILTER("First Choice Course")) THEN BEGIN
                       CourseName:=ProgrammeSetUp.Description;
                       EntryGrade:=ProgrammeSetUp."Minimum Grade" ;
                    END;
                
                    IF "Interview Status"="Interview Status"::Fail THEN
                      SetRank:=0
                    ELSE
                      SetRank:="Interview District Rank";
                
                Counter:=Counter+1;
                
                   IF "Date Of Birth"<>0D THEN BEGIN
                   AgeCacl:=ROUND((TODAY-"Date Of Birth")/365,2)
                   END;
                 QualiRec.RESET;
                 Qualification:='';//RONO
                 QualiRec.SETRANGE(QualiRec."Application No.","Application No.");
                 IF QualiRec.FIND('-') THEN BEGIN
                 REPEAT
                 IF QualiRec.Course<>'' THEN
                 Qualification:=PADSTR((QualiRec."Where Obtained"+' '+QualiRec.Course+' '+QualiRec.Qualification),300);
                 UNTIL QualiRec.NEXT=0;
                 END;
                
                 EmpExp.RESET;
                 EmpExp.SETRANGE(EmpExp."Application No.","Application No.");
                 IF EmpExp.FIND('-') THEN BEGIN
                 REPEAT
                 Qualification:=PADSTR((Qualification+EmpExp.Duration+' '+EmpExp."Job Title"+' '+EmpExp.Organisation),300);
                 UNTIL EmpExp.NEXT=0;
                 END;
                 IF Examination<>Examination::KCSE THEN
                 "Mean Grade Acquired":=FORMAT(Examination)+';'+
                 "Mean Grade Acquired";
                
                
                IF "Mode of Study"="Mode of Study"::"FT-Module I" THEN
                studenttype:='Full Time';
                
                IF "Mode of Study"="Mode of Study"::"PT-Module II" THEN
                studenttype:='Part Time';
                IF "Mode of Study"="Mode of Study"::"WK-Module III" THEN
                studenttype:='Weekend';
                
                AppSubjects.SETRANGE("Application No.","Application No.");
                AppSubjects.SETFILTER(AppSubjects.Subject,'MATHS');
                IF AppSubjects.FIND('-') THEN BEGIN
                  Math:=AppSubjects.Grade;
                  END;
                
                 AppSubjects.SETRANGE("Application No.","Application No.");
                AppSubjects.SETFILTER(AppSubjects.Subject,'ENGLISH');
                IF AppSubjects.FIND('-') THEN BEGIN
                  Eng:=AppSubjects.Grade;
                   END;
                
                AppEmployment.SETRANGE("Application No.","Application No.");
                IF AppEmployment.FIND('-') THEN BEGIN
                  WorkYears:=AppEmployment.Duration;
                   END;

            end;

            trigger OnPreDataItem()
            begin

                LastFieldNo := FIELDNO("Application No.");
                //RankInterview;

                 PeriodFilter:=FORMAT(GETFILTER(Cohort));
                 IF AdmissableRec.GET(GETFILTER("Admissible Status")) THEN
                 Remarks:=AdmissableRec.Remarks;

                    CompInf.GET;
                    CompInf.CALCFIELDS(CompInf.Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Programmes: Record Programme;
        programmeEntry: Record "Programme Entry Subjects";
        MinimumEntryPoints: Decimal;
        Interview: Boolean;
        RequiredSubjects: Integer;
        AppSubjects: Record "Application Form Academic";
        SubjectsCounter: Integer;
        AppGrades: Record "Application Setup Grade";
        Rank: Integer;
        Eng: Code[20];
        AccRec: Record "Application Form Academic";
        FullName: Text[300];
        AppRec: Record "Application Form Header";
        "Commit Ranking": Boolean;
        Counter: Integer;
        AppEmployment: Record "Application Form Employment";
        UseExperience: Boolean;
        AppSeup: Record "Application Setup";
        ProgrammeSetUp: Record Programme;
        CourseName: Text[300];
        SetRank: Integer;
        Math: Code[20];
        PeriodFilter: Code[100];
        AgeCacl: Integer;
        Registrar: Code[180];
        EntryGrade: Code[20];
        Qualification: Text[300];
        QualiRec: Record  "Application Form Qualification"
;
        OtherSubj: Code[20];
        ListNo: Integer;
        EmpExp: Record "Application Form Employment";
        Remarks: Text[300];
        AdmissableRec: Record "Admissable Code Setup";
        CompInf: Record "Company Information";
        ExcelBuf: Record "Excel Buffer" temporary;
        Course: Record "Course Registration";
        PrintToExcel: Boolean;
        i: Integer;
        ColumnV: array [100] of Code[50];
        sCount: Integer;
        ColumnK: array [1000] of Code[50];
        studenttype: Code[10];
        Text002: Label 'Data';
        Text003: Label 'Customer - Order Detail';
        mathcal: Code[10];
        StudentNo: Code[20];
        WorkYears: Text[20];
        IntakeSetup: Record Intake;
        AcademicY: Text;

    procedure RankInterview()
    var
        Provs: Record "Application Setup Provinces";
        me: Record "Application Form Header";
        rnk: Integer;
        rnk2: Integer;
        me2: Record "Application Form Header";
        mak: Decimal;
    begin
        Provs.SETFILTER(Provs.Code,'<>%1','');
        Counter:=Counter+1;
    end;
}

