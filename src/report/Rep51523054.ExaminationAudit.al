

report 51523054 "Examination Audit"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Examination Audit.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = SORTING("Student No.", Unit)
                                WHERE(Taken = CONST(true));
            RequestFilterFields = Programme, Semester, "Student No.";
            column(Student_Units_Programme; Programme)
            {
            }
            column(Student_Units_Stage; Stage)
            {
            }
            column(Student_Units_Unit; Unit)
            {
            }
            column(Student_Units_Unit_Control1102760024; Unit)
            {
            }
            column(UnitDesc; UDesc)
            {
            }
            column(Semester_; "Student Units".Semester)
            {
            }
            column(Student_Units_Grade; Grade)
            {
            }
            column(Student_Units_Remarks; Remarks)
            {
            }
            column(Student_Units__Total_Score_; "Total Score")
            {
            }
            column(Student_Units__Student_No__; "Student No.")
            {
            }
            column(Cust_Name; Cust.Name)
            {
            }
            column(RemarkCaption; RemarkCaptionLbl)
            {
            }
            column(GradeCaption; GradeCaptionLbl)
            {
            }
            column(Units_CodeCaption; Units_CodeCaptionLbl)
            {
            }
            column(ResultsCaption; ResultsCaptionLbl)
            {
            }
            column(UniversityCaption; UniversityCaptionLbl)
            {
            }
            column(Examination_AuditCaption; Examination_AuditCaptionLbl)
            {
            }
            column(Student_Units__Student_No__Caption; FIELDCAPTION("Student No."))
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(Programme_FilterCaption; Programme_FilterCaptionLbl)
            {
            }
            column(Stage_FilterCaption; Stage_FilterCaptionLbl)
            {
            }
            column(Unit_FilterCaption; Unit_FilterCaptionLbl)
            {
            }
            column(Student_Units_Semester; Semester)
            {
            }
            column(Student_Units_Reg__Transacton_ID; "Reg. Transacton ID")
            {
            }
            column(TotalUnitsDone_; tDone + tDone2)
            {
            }
            column(TotalUnitsDone2_; tDone2)
            {
            }
            column(TotalExemptions_; tExempt)
            {
            }
            column(TotalUnits_; tDone + tDone2 + tExempt)
            {
            }
            column(GStudentCount_; GStudentCount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GradingRemarks := '';

                IF (("Student Units".Grade = 'E') AND ("Student Units".Remarks = 'SUPP')) THEN
                    GradingRemarks := 'SUPP';

                IF GradPeriod <> '' THEN BEGIN

                    Cust.RESET;
                    Cust.SETRANGE("No.", "Student Units"."Student No.");
                    Cust.SETRANGE("Graduation Period", GradPeriod);
                    Cust.SETRANGE("Cleared Programme", "Student Units".Programme);//;GETFILTER("Programme Filter"));
                    IF NOT Cust.FIND('-') THEN
                        CurrReport.SKIP;
                    GStudentCount := GStudentCount + 1;

                END;

                //MESSAGE(FORMAT(Cust."Graduation Period"));
                tExempt := 0;
                tDone := 0;
                tDone2 := 0;

                IF "Student Units".Taken = TRUE THEN BEGIN
                    UDesc := '';
                    ExamCategory := '';

                    Units.RESET;
                    Units.SETRANGE(Units."Programme Code", "Student Units".Programme);
                    Units.SETRANGE("Stage Code", "Student Units".Stage);//filter by stage
                    Units.SETRANGE(Units.Code, Unit);
                    IF Units.FIND('-') THEN
                        UDesc := Units.Desription;

                    IF Prog.GET("Student Units".Programme) THEN
                        Prog.TESTFIELD(Prog."Exam Category");

                    IF NOT ((Prog."Programme Level" = Prog."Programme Level"::Masters) OR (Prog."Programme Level" = Prog."Programme Level"::PHD)) THEN BEGIN

                        IF Cust.GET("Student Units"."Student No.") THEN BEGIN

                            /* IF GIntake.GET(Cust."Intake Period") AND NOT (GIntake."Use New Grading System") THEN
                                ExamCategory := Prog."Exam Category"
                            ELSE
                                ExamCategory := 'DEGREE'; *///TODO
                        END;
                    END ELSE
                        ExamCategory := Prog."Exam Category";


                    "Student Units".CALCFIELDS("Total Score");
                    /*IF "Student Units"."Total Score" = 0 THEN
                      CurrReport.SKIP;
                    */

                    IF "Student Units"."Total Score" > 0 THEN BEGIN
                        Gradings.RESET;
                        Gradings.SETRANGE(Gradings.Category, ExamCategory);
                        LastGrade := '';
                        LastRemark := '';
                        LastScore := 0;
                        IF Gradings.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF ("Student Units"."Total Score") < (LastScore) THEN BEGIN

                                    IF ExitDo = FALSE THEN BEGIN
                                        ExitDo := TRUE;
                                        Grade := LastGrade;
                                        //Grade:=Gradings.Grade;
                                        Remarks := LastRemark;
                                    END;

                                END;

                                LastGrade := Gradings.Grade;
                                LastScore := Gradings."Up to";
                                IF Gradings.Failed = TRUE THEN
                                    LastRemark := 'SUPP'
                                //LastRemark:='REPEAT' //10th Sep 2020 - Matende Request
                                ELSE
                                    LastRemark := Gradings.Remarks;

                            UNTIL Gradings.NEXT = 0;



                            IF ExitDo = FALSE THEN BEGIN
                                Gradings2.RESET;
                                Gradings2.SETRANGE(Gradings2.Category, ExamCategory);
                                IF Gradings2.FIND('+') THEN BEGIN
                                    Grade := Gradings2.Grade;
                                    Remarks := Gradings2.Remarks;

                                END;

                            END;
                        END;

                    END ELSE BEGIN
                        Grade := '';
                        Remarks := 'Not Done';
                    END;


                    OUnits := OUnits + 1;
                    OScore := OScore + "Student Units"."Total Score";

                END ELSE BEGIN
                    Grade := '';



                END;

                "Student Units".CALCFIELDS("Student Units"."Attachment Unit");
                IF "Student Units"."Attachment Unit" = TRUE THEN BEGIN
                    Remarks := '*Attachment*';
                    tDone2 := 1;
                END;

                "Student Units".CALCFIELDS("Student Units"."Exempted Count", "Total Score2");
                IF "Student Units"."Exempted Count" <> 0 THEN BEGIN
                    Remarks := '**Exempted**';
                    tExempt := tExempt + 1;
                END;

                //Added by Tshepo on 19/11/19 to update graduation total score
                IF "Student Units"."Total Score2" <> 0 THEN BEGIN
                    "Student Units"."Graduation Total Score" := "Student Units"."Total Score2";
                    "Student Units".MODIFY;
                END;
                //End

                IF "Student Units"."Total Score" <> 0 THEN BEGIN
                    tDone := 1;
                    TotaUnitslDone := TotaUnitslDone + 1;
                END;

                StudExempt.RESET;
                StudExempt.SETRANGE(StudExempt."Student No.", "Student Units"."Student No.");
                StudExempt.SETRANGE(StudExempt.Programme, "Student Units".Programme);
                //StudExempt.SETRANGE(Taken,TRUE);
                IF StudExempt.FIND('-') THEN
                    tExempt := StudExempt.COUNT;


                IF Cust.GET("Student Units"."Student No.") THEN BEGIN
                    Cust."Units Cleared" := TotaUnitslDone + tExempt;//tDone+tExempt;
                    Cust.MODIFY(TRUE);
                END;

                "Student Units".CALCFIELDS("Programme Category");
                "Student Units".CALCFIELDS("Project Unit");
                IF "Student Units"."Programme Category" <> "Student Units"."Programme Category"::Postgraduate THEN BEGIN
                    IF "Student Units"."Project Unit" = FALSE THEN BEGIN
                        IF "Student Units"."Repeat Unit" = FALSE THEN BEGIN
                            IF (COPYSTR("Student Units".Semester, 7, 2)) > '14' THEN BEGIN
                                "Student Units".CALCFIELDS("Student Units"."CAT Total Marks");
                                "Student Units".CALCFIELDS("Student Units"."Exam Marks");
                                "Student Units".CALCFIELDS("Student Units"."Ass Total Marks");
                                IF ("Student Units"."CAT Total Marks" = 0) OR ("Student Units"."Ass Total Marks" = 0) OR ("Student Units"."Exam Marks" = 0) THEN BEGIN
                                    "Student Units".Grade := 'INC';
                                    "Student Units".Remarks := 'INCOMPLETE';
                                END;


                                //New Covid Grading Remarks: 10th Sep 2020

                                //CW only - Incomplete
                                IF ("Student Units"."CAT Total Marks" > 0) AND ("Student Units"."Ass Total Marks" = 0) AND ("Student Units"."Exam Marks" = 0) THEN BEGIN
                                    "Student Units".Grade := 'INC';
                                    "Student Units".Remarks := 'INCOMPLETE';
                                END;

                                //1 assign + Exam - Repeat
                                IF ("Student Units"."CAT Total Marks" = 0) AND ("Student Units"."Ass Total Marks" > 0) AND ("Student Units"."Exam Marks" > 0) THEN BEGIN
                                    "Student Units".Remarks := 'REPEAT';
                                END;

                                //CAT + Exam - Repeat
                                IF ("Student Units"."CAT Total Marks" > 0) AND ("Student Units"."Ass Total Marks" = 0) AND ("Student Units"."Exam Marks" > 0) THEN BEGIN
                                    "Student Units".Remarks := 'REPEAT';
                                END;

                                //Exam only - Repeat
                                IF ("Student Units"."CAT Total Marks" = 0) AND ("Student Units"."Ass Total Marks" = 0) AND ("Student Units"."Exam Marks" > 0) THEN BEGIN
                                    "Student Units".Remarks := 'REPEAT';
                                END;

                                /*IF "Student Units".Grade = 'E' THEN BEGIN
                                IF GradingRemarks='SUPP'THEN
                                 "Student Units".Remarks:= 'REPEAT';
                                "Student Units".MODIFY;
                                END;*/

                            END;
                        END;
                    END;
                END;


                IF USERID = 'KCAU\DEVELOPER' THEN BEGIN
                    "Student Units".CALCFIELDS("Student Units"."CAT Total Marks");
                    "Student Units".CALCFIELDS("Student Units"."Exam Marks");
                    "Student Units".CALCFIELDS("Student Units"."Ass Total Marks");

                    IF ("Student Units"."CAT Total Marks" = 0) OR ("Student Units"."Ass Total Marks" = 0) OR ("Student Units"."Exam Marks" = 0) THEN BEGIN
                        "Student Units".Grade := 'INC';
                        "Student Units".Remarks := 'INCOMPLETE';
                    END;
                END;

            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("Student No.");
                tDone := 0;
                tDone2 := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Graduation Period"; GradPeriod)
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
        TotaltDone := 0;
        TotaUnitslDone := 0;
        GStudentCount := 0;
        UseGradEnabled := FALSE;
        //IF UseGraduationFilters THEN
        //IF USERID <> 'KCAU\NAVSERVICE' THEN
        //ERROR('This Section is Under Maintenance. Kindly check from Monday 17th/August/2020');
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
        GradingRemarks: Text;
}

