

report 51523172 "Exam Marks2 Portal_Masters"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Marks2 Portal_Masters.rdlc';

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
            column(Assign3_; GAssign3)
            {
            }
            column(Assign4_; GAssign4)
            {
            }
            column(CAT_; GCAT)
            {
            }
            column(CAT2_; GCAT2)
            {
            }
            column(CAT3_; GCAT3)
            {
            }
            column(CAT4_; GCAT4)
            {
            }
            column(TermPaper_; TermPaper)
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
                GAssign3 := 0;
                GAssign4 := 0;
                GCAT := 0;
                GCAT2 := 0;
                GCAT3 := 0;
                GCAT4 := 0;
                TermPaper := 0;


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

                //Covid -19 Changes 16th Aug 2020
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'ASS 3');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GAssign3 := GExamResult.Score;
                //Covid -19 Changes 16th Aug 2020 -- End

                //Covid -19 Changes 15th Sep 2020_Masters
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'ASS 4');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    GAssign4 := GExamResult.Score;
                //Covid -19 Changes 15th Sep 2020 -- End

                //"Exam Results".CALCFIELDS("CAT Total Marks","Exam Marks");
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'CAT 1');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                    //REPEAT
                    //GCAT:=GCAT+GExamResult.Score;
                    GCAT := GExamResult.Score;
                    //UNTIL GExamResult.NEXT = 0;
                END;


                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'CAT 2');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                    //REPEAT
                    GCAT2 := GExamResult.Score;
                    //UNTIL GExamResult.NEXT = 0;
                END;


                //Covid -19 Changes 15th Sep 2020_Masters
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'CAT 3');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                    GCAT3 := GExamResult.Score;
                END;

                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                GExamResult.SETRANGE(GExamResult.Exam, 'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType, 'CAT 4');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                    GCAT4 := GExamResult.Score;
                END;
                //Covid -19 Changes 15th Sep 2020 -- End_Masters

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


                //Term PAPER
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.", "Exam Results"."Student No.");
                GExamResult.SETRANGE(GExamResult.Programme, "Exam Results".Programme);
                GExamResult.SETRANGE(GExamResult.Semester, "Exam Results".Semester);
                GExamResult.SETRANGE(GExamResult.Stage, "Exam Results".Stage);
                GExamResult.SETRANGE(GExamResult.Unit, "Exam Results".Unit);
                //GExamResult.SETRANGE(GExamResult.Exam,'FINAL EXAM');
                GExamResult.SETRANGE(GExamResult.ExamType, 'TPAPER');
                GExamResult.SETRANGE(GExamResult.Cancelled, FALSE);
                IF GExamResult.FIND('-') THEN
                    TermPaper := GExamResult.Score;

                GTotalCourse := GAssign1 + GAssign2 + GAssign3 + GAssign4 + GCAT + GCAT2 + GCAT3 + GCAT4;
                GTotalMarks := GTotalCourse + TermPaper + GExam;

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
                //IF ((GCAT = 0) OR (GAssign1 =0) OR (GAssign2=0)OR (GExam =0)) THEN BEGIN //Changed on 28th May 2020 - Reported by Rose and Matende

                //-----//TO Review this IF NOT((Prog."Programme Level" =  Prog."Programme Level"::Masters) AND (Prog.Faculty ='COM')THEN BEGIN
                IF (((GAssign1 = 0) AND (GAssign2 = 0)) OR ((GCAT = 0) AND (GAssign1 = 0)) OR ((GCAT = 0) AND (GAssign2 = 0)) OR (GCAT = 0) OR (GExam = 0)) THEN BEGIN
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


                //Covid-19 Changes Grading System - 10th August 2020
                /*IF ExamCategory  = 'D_2020' THEN BEGIN
                    IF (((GAssign1=0) AND (GAssign2=0) AND (GAssign3=0) AND (GAssign4=0) AND (GAssign5=0)) OR (GExam =0))THEN BEGIN//- Reported by Matende
                       GGrade:='INC';*/


                SemRec.RESET;
                SemRec.SETRANGE(SemRec.Code, "Exam Results".Semester);
                SemRec.SETRANGE(SemRec."Covid Grading System", TRUE);
                IF SemRec.FIND('-') THEN BEGIN

                    IF ((GAssign1 = 0) AND (GAssign2 = 0) AND (GAssign3 = 0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam = 0)) THEN
                        GGrade := 'INCOMPLETE (ABSCONDED)';

                    IF ((GAssign1 = 0) AND (GAssign2 = 0) AND (GAssign3 = 0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam > 0)) THEN
                        GGrade := 'INCOMPLETE (ABSCONDED BASED ON 2/3 RULE)';

                    IF (((GAssign1 > 0) OR (GAssign2 > 0) OR (GAssign3 > 0)) AND ((GCAT > 0) AND (GCAT2 > 0)) AND (GExam = 0)) THEN
                        GGrade := 'INCOMPLETE (SPECIAL)';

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
                //END;
                //*End of Covid-19 Changes

                /*IF ((GCAT = 0) OR (GAssign1 =0) OR (GAssign2=0)OR (GExam =0)) THEN
                  CurrReport.SKIP;*/ //  Removed on 16th  Jan 2020

                IF (((GAssign1 = 0) AND (GAssign2 = 0)) OR ((GCAT = 0) AND (GAssign1 = 0)) OR ((GCAT = 0) AND (GAssign2 = 0)) OR (GCAT = 0) OR (GExam = 0)) THEN //Changed on 28th May 2020 - Reported by Rose and Matende
                    GGrade := 'INC';


                //Covid-19 Grading System - 16th August 2020 //- Reported by Matende

                SemRec.RESET;
                SemRec.SETRANGE(SemRec.Code, "Exam Results".Semester);
                SemRec.SETRANGE(SemRec."Covid Grading System", TRUE);
                IF SemRec.FIND('-') THEN BEGIN

                    IF ((GAssign1 = 0) AND (GAssign2 = 0) AND (GAssign3 = 0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam = 0)) THEN
                        GGrade := 'INCOMPLETE (ABSCONDED)';

                    IF ((GAssign1 = 0) AND (GAssign2 = 0) AND (GAssign3 = 0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam > 0)) THEN
                        GGrade := 'INCOMPLETE (ABSCONDED BASED ON 2/3 RULE)';

                    IF (((GAssign1 > 0) OR (GAssign2 > 0) OR (GAssign3 > 0)) AND ((GCAT > 0) AND (GCAT2 > 0)) AND (GExam = 0)) THEN
                        GGrade := 'INCOMPLETE (SPECIAL)';
                END;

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

    trigger OnPreReport()
    begin
        //IF USERID <> 'KCAU\NAVSERVICE' THEN
        //ERROR('This Section is Under Maintenance. Kindly check from Monday 17th/August/2020');
    end;

    var
        GAssign1: Decimal;
        GAssign2: Decimal;
        GCAT: Decimal;
        GExam: Decimal;
        GTotalCourse: Decimal;
        GTotalMarks: Decimal;
        GGrade: Code[50];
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
        "****Covid-19*************": Integer;
        GCAT2: Decimal;
        GCAT3: Decimal;
        GCAT4: Decimal;
        GCAT5: Decimal;
        GAssign3: Decimal;
        GAssign4: Decimal;
        GAssign5: Decimal;
        SemRec: Record Semester;
        TermPaper: Decimal;
}

