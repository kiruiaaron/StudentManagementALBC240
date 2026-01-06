report 51523223 "Exam Marks2_Portal_Phd"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Exam Marks2_Portal_Phd.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Exam Results")
        {
            DataItemTableView = WHERE(Cancelled=FILTER(false));
            RequestFilterFields = UserID,Semester,Unit;
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(USERID;UserID)
            {
            }
            column(GName_;GName)
            {
            }
            column(StudentNo_;"Student No.")
            {
            }
            column(Prog_;GProg)
            {
            }
            column(Sem_;GSem)
            {
            }
            column(Stage_;Stage)
            {
            }
            column(Unit_;GUnit)
            {
            }
            column(ExamType_;Exam)
            {
            }
            column(Assign1_;GAssign1)
            {
            }
            column(Assign2_;GAssign2)
            {
            }
            column(Assign3_;GAssign3)
            {
            }
            column(Assign4_;GAssign4)
            {
            }
            column(CAT_;GCAT)
            {
            }
            column(CAT2_;GCAT2)
            {
            }
            column(CAT3_;GCAT3)
            {
            }
            column(CAT4_;GCAT4)
            {
            }
            column(TermPaper_;TermPaper)
            {
            }
            column(TermPaper_II;TermPaperII)
            {
            }
            column(TermPaper_III;TermPaperIII)
            {
            }
            column(TotalCourse_;GTotalCourse)
            {
            }
            column(Exam_;GExam)
            {
            }
            column(TotalMarks_;GTotalMarks)
            {
            }
            column(Grade_;GGrade)
            {
            }
            column(GRNo_;GRNo)
            {
            }
            column(GLecName_;GLecName)
            {
            }
            column(Lec_;UserID)
            {
            }
            column(GFaculty_;GFaculty)
            {
            }
            column(ProgDescription_;ProgDescription)
            {
            }
            column(UnitDescription_;UnitDescription)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GAssign1:=0;
                GAssign2:=0;
                GAssign3:=0;
                GCAT:=0;
                GCAT2:=0;
                GExam:=0;
                GTotalCourse:=0;
                GTotalMarks:=0;
                GGrade:='';
                GName:='';
                GProg:='';
                GSem:='';
                GUnit:='';
                
                
                IF GLec.GET(UserID)THEN
                GLecName:=GLec."First Name"+' '+GLec."Middle Name"+' '+GLec."Last Name";
                
                IF GCust.GET("Student No.")THEN
                GName:=GCust.Name;
                
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType,'ASS 1');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                GAssign1:=GExamResult.Score;
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType,'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                GAssign2:=GExamResult.Score;
                
                //Covid -19 Changes 16th Aug 2020
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType,'ASS 3');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                GAssign3:=GExamResult.Score;
                //Covid -19 Changes 16th Aug 2020 -- End
                
                //Covid -19 Changes 2nd Nov 2020_Masters
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'ASSIGNMENT');
                GExamResult.SETRANGE(GExamResult.ExamType,'ASS 4');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                GAssign4:=GExamResult.Score;
                //Covid -19 Changes 2nd Nov 2020 -- End
                
                //CALCFIELDS("CAT Total Marks","Exam Marks");
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType,'CAT 1');
                //GExamResult.SETRANGE(GExamResult.ExamType,'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                //REPEAT
                //GCAT:=GCAT+GExamResult.Score;
                GCAT:=GExamResult.Score;
                END;
                
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType,'CAT 2');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                //REPEAT
                GCAT2:=GExamResult.Score;
                //UNTIL GExamResult.NEXT = 0;
                END;
                
                //Covid -19 Changes 2nd Nov 2020_Masters
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType,'CAT 3');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                GCAT3:=GExamResult.Score;
                END;
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'CAT');
                GExamResult.SETRANGE(GExamResult.ExamType,'CAT 4');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN BEGIN
                GCAT4:=GExamResult.Score;
                END;
                //Covid -19 Changes 2nd Nov 2020 -- End_Masters
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.Exam,'FINAL EXAM');
                //GExamResult.SETRANGE(GExamResult.ExamType,'ASS 2');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                GExam:=GExamResult.Score;
                
                //Term PAPER - Covid Era 2nd Nov 2020
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                //GExamResult.SETRANGE(GExamResult.Exam,'FINAL EXAM');
                GExamResult.SETRANGE(GExamResult.ExamType,'TPAPER I');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                TermPaper:=GExamResult.Score;
                
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                //GExamResult.SETRANGE(GExamResult.Exam,'FINAL EXAM');
                GExamResult.SETRANGE(GExamResult.ExamType,'TPAPER II');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                TermPaperII:=GExamResult.Score;
                
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                //GExamResult.SETRANGE(GExamResult.Exam,'FINAL EXAM');
                GExamResult.SETRANGE(GExamResult.ExamType,'TPAPER III');
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN
                TermPaperIII:=GExamResult.Score;
                //Term PAPER - Covid Era 2nd Nov 2020 - End JKN CBSL
                
                GTotalCourse:=GAssign1+GAssign2+TermPaper;//GAssign3+GAssign4+GCAT+GCAT2+GCAT3+GCAT4;
                GTotalMarks:=GTotalCourse+TermPaperII+TermPaperIII+GExam;
                
                
                //GTotalCourse:=GAssign1+GAssign2+GAssign3+GCAT+GCAT2;
                //GTotalMarks:=GTotalCourse+GExam;
                
                //GGrade:=Grade;
                
                
                //Row Nos:
                GExamResult.RESET;
                GExamResult.SETRANGE(GExamResult."Student No.","Student No.");
                GExamResult.SETRANGE(GExamResult.Programme,Programme);
                GExamResult.SETRANGE(GExamResult.Semester,Semester);
                GExamResult.SETRANGE(GExamResult.Stage,Stage);
                GExamResult.SETRANGE(GExamResult.Unit,Unit);
                GExamResult.SETRANGE(GExamResult.ExamType,ExamType);
                GExamResult.SETRANGE(GExamResult."Line No","Line No");
                GExamResult.SETRANGE(GExamResult.Cancelled,FALSE);
                IF GExamResult.FIND('-') THEN;
                GRNo:=GRNo+1;
                
                GProg:=Programme;
                GSem:=Semester;
                GUnit:=Unit;
                
                IF Prog.GET(Programme) THEN BEGIN
                Prog.TESTFIELD(Prog."Exam Category");
                GFaculty:=Prog.Faculty;
                ProgDescription:=Prog.Description;
                END;
                
                GUnitRec.RESET;
                GUnitRec.SETRANGE(GUnitRec."Programme Code",Programme);
                GUnitRec.SETRANGE(GUnitRec.Code,Unit);
                GUnitRec.SETRANGE(GUnitRec."Stage Code",Stage);
                IF GUnitRec.FIND('-') THEN BEGIN
                UnitDescription:=GUnitRec.Desription;
                END;
                
                IF NOT((Prog."Programme Level" =  Prog."Programme Level"::Masters) OR (Prog."Programme Level" =  Prog."Programme Level"::PHD)) THEN BEGIN
                
                   IF GCust.GET("Student No.")THEN BEGIN
                
                    IF GIntake.GET(GCust."Intake Period") AND NOT (GIntake."Use New Grading System")THEN
                    ExamCategory:=Prog."Exam Category"
                    ELSE
                    ExamCategory:='DEGREE';
                  END;
                END ELSE
                  ExamCategory:=Prog."Exam Category";
                
                
                //GPA Grading //May 2024
                SemRec.RESET;
                SemRec.SETRANGE(SemRec.Code,Semester);
               //todo SemRec.SETRANGE(SemRec."Use GPA Grading",TRUE);
                IF SemRec.FIND('-')THEN
                  ExamCategory:='GPA_PGRAD';
                
                /*IF ((GCAT = 0) OR (GExam =0)) THEN BEGIN
                  GGrade:='INC';
                END ELSE BEGIN*///Removed on 5th Feb 2024 Request by JKombe
                
                Gradings.RESET;
                Gradings.SETRANGE(Gradings.Category,ExamCategory);
                IF Gradings.FINDFIRST THEN BEGIN
                  REPEAT
                    LastScore:=Gradings."Up to";
                    IF GTotalMarks < LastScore THEN BEGIN
                      GGrade:=Gradings.Grade;
                      IF (GExam =0) THEN
                          GGrade:='INC';
                      EXIT;
                    END;
                  UNTIL Gradings.NEXT=0;
                END;
                //END;
                
                
                //Covid-19 Changes Grading System - 10th August 2020
                /*SemRec.RESET;
                SemRec.SETRANGE(SemRec.Code,"Exam Results".Semester);
                SemRec.SETRANGE(SemRec."Covid Grading System",TRUE);
                IF SemRec.FIND('-') THEN BEGIN
                
                  IF ((GAssign1=0) AND (GAssign2=0) AND (GAssign3=0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam =0))THEN
                    GGrade:='INCOMPLETE (ABSCONDED)';
                
                  IF ((GAssign1=0) AND (GAssign2=0) AND (GAssign3=0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam >0))THEN
                    GGrade:='INCOMPLETE (ABSCONDED BASED ON 2/3 RULE)';
                
                  IF (((GAssign1>0) OR (GAssign2>0) OR (GAssign3>0)) AND ((GCAT > 0) AND (GCAT2 > 0)) AND (GExam =0))THEN
                    GGrade:='INCOMPLETE (SPECIAL)';
                
                    END ELSE BEGIN
                        Gradings.RESET;
                        Gradings.SETRANGE(Gradings.Category,ExamCategory);
                        IF Gradings.FINDFIRST THEN BEGIN
                          REPEAT
                            LastScore:=Gradings."Up to";
                            IF GTotalMarks < LastScore THEN BEGIN
                              GGrade:=Gradings.Grade;
                              EXIT;
                            END;
                          UNTIL Gradings.NEXT=0;
                        END;
                    END;
                //END;
                //*End of Covid-19 Changes*///Removed on 5th Feb 2024 Request by JKombe
                
                
                IF ((GCAT = 0) OR (GAssign1 =0) OR (GAssign2=0)) THEN
                  CurrReport.SKIP;
                
                //Covid-19 Grading System - 16th August 2020 //- Reported by Matende
                
                /*SemRec.RESET;
                SemRec.SETRANGE(SemRec.Code,"Exam Results".Semester);
                SemRec.SETRANGE(SemRec."Covid Grading System",TRUE);
                IF SemRec.FIND('-') THEN BEGIN
                
                  IF ((GAssign1=0) AND (GAssign2=0) AND (GAssign3=0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam =0))THEN
                    GGrade:='INCOMPLETE (ABSCONDED)';
                
                  IF ((GAssign1=0) AND (GAssign2=0) AND (GAssign3=0) AND (GCAT = 0) AND (GCAT2 = 0) AND (GExam >0))THEN
                    GGrade:='INCOMPLETE (ABSCONDED BASED ON 2/3 RULE)';
                
                  IF (((GAssign1>0) OR (GAssign2>0) OR (GAssign3>0)) AND ((GCAT > 0) AND (GCAT2 > 0)) AND (GExam =0))THEN
                    GGrade:='INCOMPLETE (SPECIAL)';
                END;*///Removed on 5th Feb 2024 Request by JKombe
                

            end;

            trigger OnPreDataItem()
            begin
                GRNo:=0;
                GLecName:='';
                
                // Get Exam Category
                IF Prog.GET(Programme) THEN
                   ExamCategory:=Prog."Exam Category";
                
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
        TermPaperII: Decimal;
        TermPaperIII: Decimal;
}

