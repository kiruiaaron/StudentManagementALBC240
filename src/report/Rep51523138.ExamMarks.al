

report 51523138 "Exam Marks"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Marks.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            RequestFilterFields = Lecturer, Semester, Programme, Unit;
            column(GName_; GName)
            {
            }
            column(StudentNo_; "Student Units"."Student No.")
            {
            }
            column(Prog_; GProg)
            {
            }
            column(Sem_; GSem)
            {
            }
            column(Stage_; "Student Units".Stage)
            {
            }
            column(Unit_; GUnit)
            {
            }
            column(ExamType_; "Student Units".Exam)
            {
            }
            column(Assign1_; GAssign1)
            {
            }
            column(Assign2_; GAssign2)
            {
            }
            column(CAT_; GCAT)
            {
            }
            column(TotalCourse_; GTotalCourse)
            {
            }
            column(Exam_; GExam)
            {
            }
            column(TotalMarks_; GTotalMarks)
            {
            }
            column(Grade_; GGrade)
            {
            }
            column(GRNo_; GRNo)
            {
            }
            column(GLecName_; GLecName)
            {
            }
            column(Lec_; "Student Units".Lecturer)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GAssign1 := 0;
                GAssign1 := 0;
                GCAT := 0;
                GExam := 0;
                GTotalCourse := 0;
                GTotalMarks := 0;
                GGrade := '';
                GName := '';
                GProg := '';
                GSem := '';
                GUnit := '';


                IF GLec.GET("Student Units".Lecturer) THEN
                    GLecName := GLec."First Name" + '' + GLec."Middle Name" + '' + GLec."Last Name";

                IF GCust.GET("Student Units"."Student No.") THEN
                    GName := GCust.Name;

                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Student Units"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Student Units".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Student Units".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Student Units".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Student Units".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'ASS 1');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GAssign1 := GExamResult.Score;

                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Student Units"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Student Units".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Student Units".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Student Units".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Student Units".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GAssign2 := GExamResult.Score;

                "Student Units".CALCFIELDS("CAT Total Marks", "Exam Marks");
                GCAT := "CAT Total Marks";
                GExam := "Exam Marks";

                GTotalCourse := GAssign1 + GAssign2 + GCAT;
                GTotalMarks := GTotalCourse + GExam;
                GGrade := Grade;

                GRNo := GRNo + 1;

                GProg := "Student Units".Programme;
                GSem := "Student Units".Semester;
                GUnit := "Student Units".Unit;
            end;

            trigger OnPreDataItem()
            begin
                GRNo := 0;
                GLecName := '';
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
        GAssign1: Decimal;
        GAssign2: Decimal;
        GCAT: Decimal;
        GExam: Decimal;
        GTotalCourse: Decimal;
        GTotalMarks: Decimal;
        GGrade: Code[20];
        GName: Text;
        GExamResult: Record "Exam Results";
        GCust: Record Customer;
        GRNo: Integer;
        GLec: Record "HR Employee";
        GLecName: Text;
        GProg: Code[20];
        GSem: Code[20];
        GUnit: Code[20];
}

