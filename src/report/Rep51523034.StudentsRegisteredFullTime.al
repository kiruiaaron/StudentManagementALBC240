
report 51523034 "Students Registered-Full Time"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Registered-Full Time.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = WHERE(Posted = CONST(true),
                                      Reversed = CONST(false));
            PrintOnlyIfDetail = false;
            RequestFilterFields = Campus, Programme, Stage, Semester, "Student Type", "Unit Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(USERID; USERID)
            {
            }
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(Names; Names)
            {
            }
            column("count"; RNo)
            {
            }
            column(Semester_CourseRegistration; "Course Registration".Semester)
            {
            }
            column(Programme_CourseRegistration; "Course Registration".Programme)
            {
            }
            column(Stage_CourseRegistration; "Course Registration".Stage)
            {
            }
            column(UnitFilter_CourseRegistration; "Course Registration".GETFILTER("Unit Filter"))
            {
            }
            column(AdmissionNo_CourseRegistration; "Course Registration"."Admission No.")
            {
            }
            column(Registerfor_CourseRegistration; "Course Registration"."Register for")
            {
            }
            dataitem("Student Units"; "Student Units")
            {
                DataItemLink = "Student No." = FIELD("Student No.");
                DataItemTableView = SORTING(Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester)
                                    ORDER(Ascending)
                                    WHERE(Taken = CONST(true));

                trigger OnAfterGetRecord()
                begin
                    //MESSAGE(FORMAT("Course Registration"."Student No."));
                    /*
                    CRegistration.RESET;
                    CRegistration.SETRANGE(CRegistration."Student Type",CRegistration."Student Type"::"Full Time");
                    CRegistration.SETFILTER(CRegistration.Programme,"Student Units".Programme);
                    CRegistration.SETFILTER(CRegistration.Stage,"Student Units".Stage);
                    CRegistration.SETFILTER(CRegistration."Student No.","Student Units"."Student No.");
                    IF CRegistration.FIND('-') THEN BEGIN
                     thsCount := thsCount +1;
                    IF Students.GET("Student Units"."Student No.") THEN BEGIN
                      Names := Students.Name;
                     Registration.RESET;
                     Registration.SETFILTER(Registration."Student No.","Student Units"."Student No.");
                     IF Registration.FIND('-') THEN
                      BEGIN
                      AdminNo := Registration."Admission No.";
                      SType := FORMAT(Registration."Student Type");
                      END;
                      END;
                    END
                    ELSE
                    BEGIN
                     CurrReport.SKIP;
                    END
                    */

                end;

                trigger OnPreDataItem()
                begin


                    //TESTFIELD("Student Units"."Student Type Filter");
                    "Student Units".SETFILTER("Student Units".Programme, "Course Registration".GETFILTER("Course Registration".Programme));
                    "Student Units".SETFILTER("Student Units".Stage, "Course Registration".GETFILTER("Course Registration".Stage));
                    "Student Units".SETFILTER("Student Units".Semester, "Course Registration".GETFILTER("Course Registration".Semester));
                    "Student Units".SETFILTER("Student Units"."Student Type", "Course Registration".GETFILTER("Course Registration"."Student Type"));
                    "Student Units".SETFILTER("Student Units".Unit, "Course Registration".GETFILTER("Course Registration"."Unit Filter"));
                    IF "Student Units".COUNT > 0 THEN BEGIN
                        thsCount := thsCount + 1;
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IF Students.GET("Course Registration"."Student No.") THEN
                    Names := Students.Name;

                RNo := RNo + 1;
            end;

            trigger OnPreDataItem()
            begin
                thsCount := 0;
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
        Examination_Attendance_ChecklistCaptionLbl: Label 'Examination Attendance Checklist';
        School_CaptionLbl: Label 'School:';
        Programme_of_Study_CaptionLbl: Label 'Programme of Study:';
        Department_CaptionLbl: Label 'Department:';
        VarTemp: Text[50];
        Registration: Record "Course Registration";
        Students: Record Customer;
        AdminNo: Code[150];
        Names: Text[150];
        thsCount: Integer;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        CRegistration: Record "Course Registration";
        SType: Text[150];
        Exam_Date_CaptionLbl: Label 'Exam Date:';
        Academic_Year_CaptionLbl: Label 'Academic Year:';
        Title_of_Paper_CaptionLbl: Label 'Title of Paper:';
        Registration_NumberCaptionLbl: Label 'Registration Number';
        Serial_NumberCaptionLbl: Label 'Serial Number';
        Name_of_CandidateCaptionLbl: Label 'Name of Candidate';
        SignCaptionLbl: Label 'Sign';
        RemarksCaptionLbl: Label 'Remarks';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NAME_OF_INVIGILATORSCaptionLbl: Label 'NAME OF INVIGILATORS';
        V1___________________________________________________CaptionLbl: Label '1. .................................................';
        CHIEF_INVIGILATOR_SIGNATURECaptionLbl: Label 'CHIEF INVIGILATOR SIGNATURE';
        TOTAL_NO_OF_CANDIDATES_ON_THE_SHEETCaptionLbl: Label 'TOTAL NO OF CANDIDATES ON THE SHEET';
        GRAND_TOTALCaptionLbl: Label 'GRAND TOTAL';
        EmptyStringCaptionLbl: Label '...................................................................';
        V2___________________________________________________CaptionLbl: Label '2. .................................................';
        V3___________________________________________________CaptionLbl: Label '3. .................................................';
        RNo: Integer;
}

