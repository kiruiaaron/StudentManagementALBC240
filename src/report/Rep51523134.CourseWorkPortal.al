

report 51523134 "Course Work-Portal"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Work-Portal.rdlc';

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
            column(TotalCourseWork; TotalCourseWork)
            {
            }
            column(Assignment_1; Assignment1)
            {
            }
            column(Assignment_2; Assignment2)
            {
            }
            column(CATScore; CATScore)
            {
            }
            column(Grade_StudentUnits; "Student Units".Grade)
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

                Ass1.RESET;
                Ass1.SETRANGE(Exam, 'ASSIGNMENT');
                Ass1.SETRANGE(Programme, "Student Units".Programme);
                Ass1.SETRANGE("Student No.", "Student Units"."Student No.");
                Ass1.SETRANGE(Unit, "Student Units".Unit);
                Ass1.SETRANGE(Semester, "Student Units".Semester);
                Ass1.SETRANGE(ExamType, 'ASS 1');
                Ass1.SETRANGE(Cancelled, FALSE);
                IF Ass1.FIND('-') THEN
                    Assignment1 := Ass1.Score;

                Ass2.RESET;
                Ass2.SETRANGE(Exam, 'ASSIGNMENT');
                Ass2.SETRANGE(Programme, "Student Units".Programme);
                Ass2.SETRANGE("Student No.", "Student Units"."Student No.");
                Ass2.SETRANGE(Unit, "Student Units".Unit);
                Ass2.SETRANGE(Semester, "Student Units".Semester);
                Ass2.SETRANGE(ExamType, 'ASS 2');
                Ass2.SETRANGE(Cancelled, FALSE);
                IF Ass2.FIND('-') THEN
                    Assignment2 := Ass2.Score;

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
        Ass1: Record "Exam Results";
        Ass2: Record "Exam Results";
        TotalCourseWork: Decimal;
        Assignment1: Decimal;
        Assignment2: Decimal;
        CAT: Record "Exam Results";
        CATScore: Decimal;
}

