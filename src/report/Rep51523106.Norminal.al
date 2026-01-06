

report 51523106 Norminal
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Norminal.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Student Type")
                                ORDER(Ascending)
                                WHERE(Reversed = CONST(false),
                                      Posted = CONST(true));
            RequestFilterFields = Programme, Stage, Semester, Campus, "Student Type", "Intake Code";
            column(CampusFilter_Prog1; Campus)
            {
            }
            column(SemesterFilter_Prog1; "Course Registration".Semester)
            {
            }
            column(StudentTypeFilter_Prog1; "Course Registration"."Student Type")
            {
            }
            column(IntakeFilter_Prog1; "Course Registration"."Intake Code")
            {
            }
            column(Faculty_Prog1; "Course Registration".Faculty)
            {
            }
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Course_Registration_Semester; Semester)
            {
            }
            column(UPPERCASE_COMPANYNAME_; UPPERCASE(COMPANYNAME))
            {
            }
            column(Course_Registration__Student_No__; "Student No.")
            {
            }
            column(Course_Registration__Settlement_Type_; "Settlement Type")
            {
            }
            column(Course_Registration_Gender; Gender)
            {
            }
            column(CustName; SName)
            {
            }
            column(idno; idno)
            {
            }
            column(NCount; Rcount)
            {
            }
            column(AdmissionNo_CourseRegistration; "Course Registration"."Admission No.")
            {
            }
            column(UnitsTaken_CourseRegistration; "Course Registration"."Units Taken")
            {
            }
            column(Programme_CourseRegistration; "Course Registration".Programme)
            {
            }
            column(Contacts; Contacts)
            {
            }

            trigger OnAfterGetRecord()
            begin

                SName := '';
                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    SName := Cust.Name;
                    //TODO Gender := Cust.Gender;
                    //TODO  idno := Cust."ID No";
                    Contacts := Cust."Phone No.";
                END ELSE BEGIN
                    SName := '';
                END;
                Rcount := Rcount + 1;

                /*AppRec.SETRANGE(AppRec."Registration No","Course Registration"."Student No.");
                 IF AppRec.FIND('-') THEN
                 Cohort:=AppRec.Cohort;*/

            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("Student Type");

                /*
                "Course Registration".SETFILTER("Course Registration".Semester,"Programme Stages".GETFILTER("Programme Stages"."Semester Filter"))
                ;
                "Course Registration".SETFILTER("Course Registration"."Registration Date",
                "Programme Stages".GETFILTER("Programme Stages"."Date Filter"));
                "Course Registration".SETFILTER("Course Registration".Status,"Programme Stages".GETFILTER("Programme Stages".Status));
                */

                /*"Course Registration".SETFILTER("Course Registration".Programme,Prog1.GETFILTER(Prog1.Code));
                "Course Registration".SETFILTER("Course Registration".Semester,Prog1.GETFILTER(Prog1."Semester Filter"));
                "Course Registration".SETFILTER("Course Registration".Stage,Prog1.GETFILTER(Prog1."Stage Filter"));
                "Course Registration".SETFILTER("Course Registration"."Student Type",Prog1.GETFILTER(Prog1."Student Type"));
                "Course Registration".SETFILTER("Course Registration"."Intake Code",Prog1.GETFILTER(Prog1."Intake Filter"));
                */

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
        Enrollment_DetailsCaptionLbl: Label 'Enrollment Details';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Academic_Year_CaptionLbl: Label 'Academic Year:';
        Student_NameCaptionLbl: Label 'Student Name';
        Room_NoCaptionLbl: Label 'Room No';
        Total_Students_CaptionLbl: Label 'Total Students:';
        Total_Male_CaptionLbl: Label 'Total Male:';
        Total_Female_CaptionLbl: Label 'Total Female:';
        Total_IB_CaptionLbl: Label 'Total IB:';
        Total_SSP_CaptionLbl: Label 'Total SSP:';
        Total_JAB_CaptionLbl: Label 'Total JAB:';
        TotalIncome: Decimal;
        TotalReg: Integer;
        Cust: Record Customer;
        SName: Text[200];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Rcount: Integer;
        Campus: Text[30];
        CustBalance: Decimal;
        Sem: Code[30];
        AppRec: Record "Admission Form Header";
        Gender: Option " ",Male,Female;
        Cohort: Text[100];
        Fac: Code[80];
        Prog: Record Programme;
        Dimm: Record "Dimension Value";
        idno: Code[30];
        Contacts: Code[50];
}

