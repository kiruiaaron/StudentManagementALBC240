report 51523062 "Examination Audit_GPA"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Examination Audit_GPA.rdlc';

    dataset
    {
        dataitem(DataItem2992; "Student Units")
        {
            DataItemTableView = SORTING("Student No.",Unit)
                                WHERE(Taken=CONST(true));
            RequestFilterFields = Programme,Semester,"Student No.";
            column(Student_Units_Programme;Programme)
            {
            }
            column(Student_Units_Stage;Stage)
            {
            }
            column(Student_Units_Unit;Unit)
            {
            }
            column(Student_Units_Unit_Control1102760024;Unit)
            {
            }
            column(UnitDesc;UDesc)
            {
            }
            column(Semester_;Semester)
            {
            }
            column(Student_Units_Grade;Grade)
            {
            }
            column(Student_Units_Remarks;Remarks)
            {
            }
            column(Student_Units__Total_Score_;"Total Score")
            {
            }
            column(Student_Units__Total_Score2_;TotalScore2)
            {
            }
            column(Student_Units__Student_No__;"Student No.")
            {
            }
            column(Cust_Name;Cust.Name)
            {
            }
            column(RemarkCaption;RemarkCaptionLbl)
            {
            }
            column(GradeCaption;GradeCaptionLbl)
            {
            }
            column(Units_CodeCaption;Units_CodeCaptionLbl)
            {
            }
            column(ResultsCaption;ResultsCaptionLbl)
            {
            }
            column(UniversityCaption;UniversityCaptionLbl)
            {
            }
            column(Examination_AuditCaption;Examination_AuditCaptionLbl)
            {
            }
            column(Student_Units__Student_No__Caption;FIELDCAPTION("Student No."))
            {
            }
            column(NameCaption;NameCaptionLbl)
            {
            }
            column(Programme_FilterCaption;Programme_FilterCaptionLbl)
            {
            }
            column(Stage_FilterCaption;Stage_FilterCaptionLbl)
            {
            }
            column(Unit_FilterCaption;Unit_FilterCaptionLbl)
            {
            }
            column(Student_Units_Semester;Semester)
            {
            }
            column(Student_Units_Reg__Transacton_ID;"Reg. Transacton ID")
            {
            }
            column(TotalUnitsDone_;tDone+tDone2)
            {
            }
            column(TotalUnitsDone2_;tDone2)
            {
            }
            column(TotalExemptions_;tExempt)
            {
            }
            column(TotalUnits_;tDone+tDone2+tExempt)
            {
            }
            column(GStudentCount_;GStudentCount)
            {
            }
            column(UnitCF_;"Unit CF")
            {
            }

            trigger OnAfterGetRecord()
            begin
                // Only process the LAST (Student No., Unit)
                StudentUnitsRec.SETCURRENTKEY("Student No.", Unit,"Reg. Transacton ID");
                StudentUnitsRec.SETRANGE("Student No.", "Student No.");
                StudentUnitsRec.SETRANGE(Unit, Unit);
                StudentUnitsRec.ASCENDING(FALSE);
                IF StudentUnitsRec.FINDLAST THEN BEGIN
                  IF ((StudentUnitsRec."Reg. Transacton ID" <> "Reg. Transacton ID") AND (StudentUnitsRec.Unit <> Unit)) THEN
                    CurrReport.SKIP;
                END ELSE
                  CurrReport.SKIP;
                
                IF Unit='' THEN
                  CurrReport.SKIP;
                
                IF GradPeriod <> ''  THEN BEGIN
                
                Cust.RESET;
                Cust.SETRANGE("No.","Student No.");
                Cust.SETRANGE("Graduation Period",GradPeriod);
                Cust.SETRANGE("Cleared Programme",Programme);//;GETFILTER("Programme Filter"));
                IF NOT Cust.FIND('-') THEN
                  CurrReport.SKIP;
                GStudentCount:=GStudentCount+1;
                
                END;
                
                IF Cust.GET("Student No.") THEN
                  CampusFilter:=Cust."Global Dimension 1 Code";
                
                 SemFilter:='';
                
                 /*ProgSem.RESET;
                 ProgSem.SETRANGE("Programme Code","Student Units".Programme);
                 ProgSem.SETRANGE(Campus,CampusFilter);
                 ProgSem.SETRANGE(Current,FALSE);
                 ProgSem.SETRANGE("Allow Online Results",FALSE);
                 IF ProgSem.FINDSET THEN
                   REPEAT
                    SemFilter:=SemFilter+ProgSem.Semester+'|';
                    NewString := COPYSTR(SemFilter, 1, STRLEN(SemFilter) - 1);
                   UNTIL ProgSem.NEXT =0;
                
                  //IF USERID = 'KCAU\DEVELOPER' THEN
                  //MESSAGE(FORMAT(NewString));
                 "Student Units".SETFILTER(Semester,'<>%1','TRIM1 25');*/
                
                tExempt:=0;
                tDone:=0;
                tDone2:=0;
                
                IF Taken = TRUE THEN BEGIN
                UDesc:='';
                ExamCategory:='';
                
                Units.RESET;
                Units.SETRANGE(Units."Programme Code",Programme);
                Units.SETRANGE(Units."Stage Code",Stage);
                Units.SETRANGE(Units.Code,Unit);
                IF Units.FIND('-') THEN
                UDesc:=Units.Desription;
                
                
                IF Prog.GET(Programme) THEN
                Prog.TESTFIELD(Prog."Exam Category");
                
                /*IF NOT((Prog."Programme Level" =  Prog."Programme Level"::Masters) OR (Prog."Programme Level" =  Prog."Programme Level"::PHD)) THEN BEGIN
                
                 IF Cust.GET("Student Units"."Student No.")THEN BEGIN
                
                    IF GIntake.GET(Cust."Intake Period") AND NOT (GIntake."Use New Grading System")THEN
                    ExamCategory:=Prog."Exam Category"
                    ELSE
                    ExamCategory:='DEGREE';
                  END;
                  END ELSE
                  ExamCategory:=Prog."Exam Category"; */ //JKN CBSL 5th July 2020
                
                IF Prog.Category = Prog.Category::Postgraduate THEN
                ExamCategory:='GPA_PGRAD' //JKN CBSL 5th July 2020
                ELSE
                ExamCategory:='GPA';
                
                /*"Student Units".CALCFIELDS("Total Score");
                IF "Student Units"."Total Score" = 0 THEN
                  CurrReport.SKIP;
                */
                
                
                
                IF "Total Score" > 0 THEN BEGIN
                Gradings.RESET;
                Gradings.SETRANGE(Gradings.Category,ExamCategory);
                LastGrade:='';
                LastRemark:='';
                LastScore:=0;
                IF Gradings.FIND('-') THEN BEGIN
                ExitDo:=FALSE;
                REPEAT
                IF "Total Score" < LastScore THEN BEGIN
                IF ExitDo = FALSE THEN BEGIN
                ExitDo:=TRUE;
                Grade:=LastGrade;
                Remarks:=LastRemark;
                END;
                END;
                LastGrade:=Gradings.Grade;
                LastScore:=Gradings."Up to";
                IF Gradings.Failed = TRUE THEN
                LastRemark:='REPEAT'
                ELSE
                LastRemark:=Gradings.Remarks;
                
                UNTIL Gradings.NEXT = 0;
                
                IF ExitDo = FALSE THEN BEGIN
                Gradings2.RESET;
                Gradings2.SETRANGE(Gradings2.Category,ExamCategory);
                IF Gradings2.FIND('+') THEN BEGIN
                Grade:=Gradings2.Grade;
                Remarks:=Gradings2.Remarks;
                
                END;
                
                END;
                END;
                
                END ELSE BEGIN
                Grade:='';
                Remarks:='Not Done';
                END;
                
                
                OUnits:=OUnits + 1;
                OScore:=OScore + "Total Score";
                
                END ELSE BEGIN
                Grade:='';
                
                
                
                END;
                
                CALCFIELDS("Attachment Unit");
                IF "Attachment Unit"=TRUE THEN BEGIN
                Remarks:='*Attachment*';
                tDone2:=1;
                END;
                
                CALCFIELDS("Exempted Count","Total Score2");
                IF "Exempted Count"<>0 THEN BEGIN
                Remarks:='**Exempted**';
                tExempt:=tExempt+1;
                END;
                
                //Added by Tshepo on 19/11/19 to update graduation total score
                //Sum("Exam Results".Score WHERE ("Student No."=FIELD(Student No.),Unit=FIELD(Unit),Programme=FIELD(Programme),Cancelled=CONST(No)))
                ExamResults.RESET;
                ExamResults.SETRANGE("Student No.","Student No.");
                ExamResults.SETRANGE(Programme,Programme);
                ExamResults.SETRANGE(Unit,Unit);
                ExamResults.SETRANGE(Cancelled,FALSE);
                ExamResults.SETRANGE(Semester,Semester);
                ExamResults.CALCSUMS(Score);
                TotalScore2:=ExamResults.Score;
                
                //IF "Student Units"."Total Score2"<>0 THEN BEGIN
                IF TotalScore2<>0 THEN BEGIN
                "Graduation Total Score":=TotalScore2;//"Student Units"."Total Score2";
                MODIFY;
                END;
                
                //End
                IF "Total Score"<>0 THEN BEGIN
                tDone:=1;
                TotaUnitslDone:=TotaUnitslDone+1;
                END;
                
                StudExempt.RESET;
                StudExempt.SETRANGE(StudExempt."Student No.","Student No.");
                StudExempt.SETRANGE(StudExempt.Programme,Programme);
                //StudExempt.SETRANGE(Taken,TRUE);
                IF StudExempt.FIND('-') THEN
                tExempt:=StudExempt.COUNT;
                
                
                IF Cust.GET("Student No.") THEN BEGIN
                Cust."Units Cleared":=TotaUnitslDone+tExempt;//tDone+tExempt;
                Cust.MODIFY(TRUE);
                END;
                
                CALCFIELDS("Programme Category");
                CALCFIELDS("Project Unit");
                IF "Programme Category"<>"Programme Category"::Postgraduate THEN BEGIN
                IF "Project Unit"=FALSE THEN BEGIN
                IF "Repeat Unit"=FALSE THEN BEGIN
                IF (COPYSTR(Semester,7,2)) > '14' THEN BEGIN
                CALCFIELDS("CAT Total Marks");
                CALCFIELDS("Exam Marks");
                CALCFIELDS("Ass Total Marks");
                 IF ("CAT Total Marks"=0)  OR ("Ass Total Marks"=0)OR ("Exam Marks"=0) THEN BEGIN
                 Grade:='INC';
                 Remarks:='INCOMPLETE';
                  END;
                END;
                END;
                END;
                END;

            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("Student No.");
                tDone:=0;
                tDone2:=0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Graduation Period";GradPeriod)
                {
                    TableRelation = "Exam Periods";
                }
            }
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
        TotaltDone:=0;
        TotaUnitslDone:=0;
        GStudentCount:=0;
        UseGradEnabled:=FALSE;
        
        //IF UseGraduationFilters THEN
        /*IF USERID = 'KCAU\PORTAL' THEN
        ERROR('This report is not available');*/

    end;

    var
        Cust: Record Customer;
        Prog: Record Programme;
        Stages: Record "Programme Stages";
        RFound: Boolean;
        UDesc: Text[200];
        Units: Record "Units/Subjects.";
        Result: Decimal;
        Grade: Text[150];
        Remarks: Text[150];
        Gradings: Record "Grading System Setup";
        Gradings2: Record "Grading System Setup";
        TotalScore: Decimal;
        LastGrade: Code[20];
        LastScore: Decimal;
        ExitDo: Boolean;
        Desc: Text[200];
        OScore: Decimal;
        OUnits: Integer;
        MeanScore: Decimal;
        MeanGrade: Code[20];
        LastRemark: Text[200];
        CReg: Record "Course Registration";
        RemarkCaptionLbl: Label 'Remark';
        GradeCaptionLbl: Label 'Grade';
        Units_CodeCaptionLbl: Label 'Units Code';
        ResultsCaptionLbl: Label 'Results';
        UniversityCaptionLbl: Label 'KCA University';
        Examination_AuditCaptionLbl: Label 'Examination Audit';
        NameCaptionLbl: Label 'Name';
        Programme_FilterCaptionLbl: Label 'Programme Filter';
        Stage_FilterCaptionLbl: Label 'Stage Filter';
        Unit_FilterCaptionLbl: Label 'Unit Filter';
        LastFieldNo: Integer;
        tDone: Integer;
        tDone2: Integer;
        TotaUnitslDone: Integer;
        tExempt: Integer;
        StudExempt: Record "Student Units Exemptions";
        TotaltDone: Integer;
        ExamCategory: Code[30];
        GIntake: Record Intake;
        GradPeriod: Code[20];
        GStudentCount: Integer;
        UseGraduationFilters: Boolean;
        UseGradEnabled: Boolean;
        ProgSem: Record "Programme Semesters";
        StudentUnitsRec: Record "Student Units";
        SemFilter: Text;
        NonAllowedSemFilter: Text;
        CampusFilter: Code[10];
        NewString: Text;
        ExamResults: Record "Exam Results";
        TotalScore2: Decimal;
}

