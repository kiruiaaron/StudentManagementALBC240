

report 51523150 "Exam Marks2 Portal2"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Marks2 Portal2.rdlc';

    dataset
    {
        dataitem("Exam Results"; "Exam Results")
        {
            DataItemTableView = WHERE(Cancelled = FILTER(false));
            RequestFilterFields = UserID, Semester, Unit;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; UserID)
            {
            }
            column(GName_; GName)
            {
            }
            column(StudentNo_; "Exam Results"."Student No.")
            {
            }
            column(Prog_; GProg)
            {
            }
            column(Sem_; GSem)
            {
            }
            column(Stage_; "Exam Results".Stage)
            {
            }
            column(Unit_; GUnit)
            {
            }
            column(ExamType_; "Exam Results".Exam)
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
            column(Lec_; "Exam Results".UserID)
            {
            }
            column(GFaculty_; GFaculty)
            {
            }
            column(ProgDescription_; ProgDescription)
            {
            }
            column(UnitDescription_; UnitDescription)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GAssign1 := 0;
                GAssign2 := 0;
                GCAT := 0;
                GExam := 0;
                GTotalCourse := 0;
                GTotalMarks := 0;
                GGrade := '';
                GName := '';
                GProg := '';
                GSem := '';
                GUnit := '';


                IF GLec.GET("Exam Results".UserID) THEN
                    GLecName := GLec."First Name" + ' ' + GLec."Middle Name" + ' ' + GLec."Last Name";

                IF GCust.GET("Exam Results"."Student No.") THEN
                    GName := GCust.Name;

                //JK Filter by lecturer who entered the exam results
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                //GExamResult.SETRANGE(GExamResult.Stage,"Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'FINAL EXAM');
                GExamResult.SETRANGE(GExamResult.ExamType, 'EXAM');
                GExamResult.SETRANGE(GExamResult.UserID, "Exam Results".UserID);
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF NOT GExamResult.FIND('-') THEN
                    CurrReport.SKIP;
                //JK Filter by lecturer who entered the exam results**End


                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'ASS 1');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GAssign1 := GExamResult.Score;

                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GAssign2 := GExamResult.Score;

                //"Exam Results".CALCFIELDS("CAT Total Marks","Exam Marks");
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'CAT');
                //GExamResult.SETRANGE(GExamResult.ExamType,'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                    REPEAT
                        GCAT := GCAT + GExamResult.Score;
                    UNTIL GExamResult.NEXT = 0;
                END;

                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'FINAL EXAM');
                //GExamResult.SETRANGE(GExamResult.ExamType,'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GExam := GExamResult.Score;
                ;

                GTotalCourse := GAssign1 + GAssign2 + GCAT;
                GTotalMarks := GTotalCourse + GExam;

                //GGrade:="Exam Results".Grade;


                //Row Nos:
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.ExamType, "Exam Results".ExamType);
                GExamResult.SETRANGE(GExamResult."Line No", "Exam Results"."Line No");
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN;
                GRNo := GRNo + 1;

                GProg := "Exam Results".Programme;
                GSem := "Exam Results".Semester;
                GUnit := "Exam Results".Unit;

                IF Prog.GET("Exam Results".Programme) THEN BEGIN
                    Prog.TESTFIELD(Prog."Exam Category");
                    GFaculty := Prog.Faculty;
                    ProgDescription := Prog.Description;
                END;

                GUnitRec.RESET;
                GUnitRec.SETRANGE(GUnitRec."Programme Code", "Exam Results".Programme);
                GUnitRec.SETRANGE(GUnitRec.Code, "Exam Results".Unit);
                GUnitRec.SETRANGE(GUnitRec."Stage Code", "Exam Results".Stage);
                IF GUnitRec.FIND('-') THEN BEGIN
                    UnitDescription := GUnitRec.Desription;
                END;

                IF NOT ((Prog."Programme Level" = Prog."Programme Level"::Masters) OR (Prog."Programme Level" = Prog."Programme Level"::PHD)) THEN BEGIN

                    IF GCust.GET("Exam Results"."Student No.") THEN BEGIN

                        /*  IF GIntake.GET(GCust."Intake Period") AND NOT (GIntake."Use New Grading System") THEN
                             ExamCategory := Prog."Exam Category"
                         ELSE
                             ExamCategory := 'DEGREE'; *///TODO
                    END;
                END ELSE
                    ExamCategory := Prog."Exam Category";


                //IF ((GCAT = 0) OR (GExam =0)) THEN BEGIN //  Changed on 16th  Jan 2020
                IF ((GCAT = 0) OR (GAssign1 = 0) OR (GAssign2 = 0) OR (GExam = 0)) THEN BEGIN
                    GGrade := 'INC';
                END ELSE BEGIN
                    Gradings.RESET;
                    Gradings.SETRANGE(Gradings.Category, ExamCategory);
                    IF Gradings.FINDFIRST THEN BEGIN
                        REPEAT
                            LastScore := Gradings."Up to";
                            IF GTotalMarks < LastScore THEN BEGIN
                                GGrade := Gradings.Grade;
                                EXIT;
                            END;
                        UNTIL Gradings.NEXT = 0;
                    END;
                END;

                IF ((GCAT = 0) OR (GAssign1 = 0) OR (GAssign2 = 0) OR (GExam = 0)) THEN
                    GGrade := 'INC'; //JK 15th Jan 2020

                /*IF ((GCAT = 0) OR (GAssign1 =0) OR (GAssign2=0)OR (GExam =0)) THEN
                  CurrReport.SKIP;*/

            end;

            trigger OnPreDataItem()
            begin
                GRNo := 0;
                GLecName := '';

                // Get Exam Category
                IF Prog.GET("Exam Results".Programme) THEN
                    ExamCategory := Prog."Exam Category";

                /*IF ExamCategory='' THEN
                ERROR('Exam Category for '+"Exam Results".Programme+' has not been set!');*/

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
        Gradings: Record "Grading System Setup";
        Prog: Record Programme;
        ExamCategory: Code[20];
        LastGrade: Code[10];
        LastScore: Decimal;
        GIntake: Record Intake;
        GUnitRec: Record "Units/Subjects.";
        GFaculty: Code[10];
        ProgDescription: Text;
        UnitDescription: Text;
}

