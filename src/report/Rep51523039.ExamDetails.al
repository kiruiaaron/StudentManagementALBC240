
report 51523039 "Exam Details"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Details.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = SORTING(Programme, Stage, Unit, "Reg. Transacton ID", "Student No.", Semester);
            RequestFilterFields = Programme, Stage, Unit, "Semester Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Unit_StudentUnits; "Student Units".Unit)
            {
            }
            column(Programme_StudentUnits; "Student Units".Programme)
            {
            }
            column(Stage_StudentUnits; "Student Units".Stage)
            {
            }
            column(StudentNo_; "Student Units"."Student No.")
            {
            }
            column(StudentNAme_; "Student Units"."Student Name")
            {
            }
            column(Cat_; "Student Units"."CAT Total Marks")
            {
            }
            column(AssignMarks_; "Student Units"."Ass Total Marks")
            {
            }
            column(GrandTotal_; "Student Units"."CAT Total Marks" + "Student Units"."Ass Total Marks")
            {
            }
            column(ExamTotal_; "Student Units"."Exam Marks")
            {
            }
            column(TotalScore_; TotalScore)
            {
            }
            column(StudAttend_; StudAttendance)
            {
            }
            column("Count"; RCount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                RCount := RCount + 1;

                StudAttend.RESET;
                StudAttend.SETRANGE(StudAttend.Programme, "Student Units".Programme);
                StudAttend.SETRANGE(StudAttend.Semester, "Student Units".Semester);
                StudAttend.SETRANGE(StudAttend.Unit, "Student Units".Unit);
                StudAttend.SETRANGE(StudAttend."Student No.", "Student Units"."Student No.");
                IF StudAttend.FIND('-') THEN
                    StudAttendance := StudAttend.Attendance;

                TotalScore := "Student Units"."Ass Total Marks" + "Student Units"."CAT Total Marks" + "Student Units"."Exam Marks";
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO(Unit);
                "Student Units".SETFILTER("Student Units".Semester, "Student Units".GETFILTER("Student Units"."Semester Filter"));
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
        TotalScore: Decimal;
        StudAttend: Record "Students Attendance";
        StudAttendance: Decimal;
        RCount: Integer;
}

