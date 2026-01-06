
report 51523043 "Result Slip_GPA"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Result Slip_GPA.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Reg. Transacton ID", "Student No.", Programme, Semester, Stage)
                                ORDER(Ascending)
                                WHERE(Reversed = CONST(false));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Student No.", Programme, Stage, "Semester Filter";
            column(Course_Registration__Student_No__; "Student No.")
            {
            }
            column(Course_Registration__Registration_Date_; "Registration Date")
            {
            }
            column(Course_Registration__Student_Type_; "Student Type")
            {
            }
            column(Stages_Description; Stages.Description)
            {
            }
            column(Cust_Name; UPPERCASE(Cust.Name))
            {
            }
            column(Prog_Description; Prog.Description)
            {
            }
            column(Course_Registration__Course_Registration__Semester; "Course Registration".Semester)
            {
            }
            column(Course_Registration_Entry_No_; "Course Registration"."Reg. Transacton ID")
            {
            }
            column(Course_Registration__Student_No__Caption; FIELDCAPTION("Student No."))
            {
            }
            column(Course_Registration__Registration_Date_Caption; FIELDCAPTION("Registration Date"))
            {
            }
            column(Mode_of_StudyCaption; Mode_of_StudyCaptionLbl)
            {
            }
            column(ACADEMIC_RESULT_SLIPCaption; ACADEMIC_RESULT_SLIPCaptionLbl)
            {
            }
            column(Units_CodeCaption; Units_CodeCaptionLbl)
            {
            }
            column(LevelCaption; LevelCaptionLbl)
            {
            }
            column(ProgrammeCaption; ProgrammeCaptionLbl)
            {
            }
            column(Student_Name_Caption; Student_Name_CaptionLbl)
            {
            }
            column(DescriptionCaption; DescriptionCaptionLbl)
            {
            }
            column(ResultCaption; ResultCaptionLbl)
            {
            }
            column(GradeCaption; GradeCaptionLbl)
            {
            }
            column(RemarkCaption; RemarkCaptionLbl)
            {
            }
            column(SemesterCaption; SemesterCaptionLbl)
            {
            }
            column(Course_Registration_Reg__Transacton_ID; "Reg. Transacton ID")
            {
            }
            column(Course_Registration_Programme; Programme)
            {
            }
            column(Course_Registration_Register_for; "Register for")
            {
            }
            column(Course_Registration_Stage; Stage)
            {
            }
            column(Course_Registration_Unit; Unit)
            {
            }
            column(Course_Reg_Faculty; UPPERCASE(Faculty3))
            {
            }
            column(Faculty_; Dimm.Name)
            {
            }
            dataitem("Student Units"; "Student Units")
            {
                DataItemLink = "Student No." = FIELD("Student No."),
                               Programme = FIELD(Programme),
                               Stage = FIELD(Stage),
                               Semester = FIELD(Semester);
                DataItemTableView = SORTING("Student No.", Unit)
                                    ORDER(Ascending)
                                    WHERE("Total Score" = FILTER(> 0));
                RequestFilterFields = "Reg. Transacton ID", Programme, Stage, Semester;
                column(Student_Units_Unit; Unit)
                {
                }
                column(UDesc; UPPERCASE(UDesc))
                {
                }
                column(Student_Units__Student_Units___Total_Score_; "Student Units"."Total Score")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Student_Units_Grade; Grade)
                {
                }
                column(MeanGrade; MeanGrade)
                {
                }
                column(Mean_Grade_Caption; Mean_Grade_CaptionLbl)
                {
                }
                column(Student_Units_Programme; UPPERCASE(Programme))
                {
                }
                column(Student_Units_Stage; Stage)
                {
                }
                column(Student_Units_Semester; UPPERCASE(Semester))
                {
                }
                column(Student_Units_Reg__Transacton_ID; "Reg. Transacton ID")
                {
                }
                column(Student_Units_Student_No_; "Student No.")
                {
                }
                column(Points_; Points)
                {
                }
                column(PointsGPA; PointsGPA)
                {
                }
                column(AverageGPA_; AverageGPA)
                {
                }
                column(Remarks_StudentUnits; RemarksDesc)
                {
                }
                column(UnitNo_; UnitNo)
                {
                }
                column(GCode_1; GCode[1])
                {
                }
                column(GCode_2; GCode[2])
                {
                }
                column(GCode_3; GCode[3])
                {
                }
                column(GCode_4; GCode[4])
                {
                }
                column(GCode_5; GCode[5])
                {
                }
                column(GCode_6; GCode[6])
                {
                }
                column(GCode_7; GCode[7])
                {
                }
                column(GCode_8; GCode[8])
                {
                }
                column(GCode_9; GCode[9])
                {
                }
                column(GCode_10; GCode[10])
                {
                }
                column(GCode_11; GCode[11])
                {
                }
                column(GCode_12; GCode[12])
                {
                }
                column(GCode_13; GCode[13])
                {
                }
                column(GCode_14; GCode[14])
                {
                }
                column(GRange_1; GRange[1])
                {
                }
                column(GRange_2; GRange[2])
                {
                }
                column(GRange_3; GRange[3])
                {
                }
                column(GRange_4; GRange[4])
                {
                }
                column(GRange_5; GRange[5])
                {
                }
                column(GRange_6; GRange[6])
                {
                }
                column(GRange_7; GRange[7])
                {
                }
                column(GRange_8; GRange[8])
                {
                }
                column(GRange_9; GRange[9])
                {
                }
                column(GRange_10; GRange[10])
                {
                }
                column(GRange_11; GRange[11])
                {
                }
                column(GRange_12; GRange[12])
                {
                }
                column(GRange_13; GRange[13])
                {
                }
                column(GRange_14; GRange[14])
                {
                }
                column(GRange_15; GRange[15])
                {
                }
                column(GDesc_1; GDesc[1])
                {
                }
                column(GDesc_2; GDesc[2])
                {
                }
                column(GDesc_3; GDesc[3])
                {
                }
                column(GDesc_4; GDesc[4])
                {
                }
                column(GDesc_5; GDesc[5])
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Grade := '';
                    ExamCat := '';
                    ExamCategory := '';
                    FailedAny := FALSE; //JK
                    IncAnyUnit := FALSE;
                    Incomplete := FALSE;

                    UDesc := '';
                    Units.RESET;
                    Units.SETRANGE(Units."Programme Code", "Student Units".Programme);
                    Units.SETRANGE(Units.Code, Unit);
                    IF Units.FIND('-') THEN BEGIN
                        UDesc := Units.Desription;
                        UnitNo := Units."Credit Hours";
                    END;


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

                    ExamCategory := 'GPA';

                    "Student Units".CALCFIELDS("Student Units"."Total Score");
                    IF "Student Units".Grade <> '' THEN
                        "Student Units".Grade := '';
                    IF "Student Units".Remarks <> '' THEN
                        "Student Units".Remarks := '';

                    IF "Student Units"."Total Score" > 0 THEN BEGIN
                        TotalMarks := TotalMarks + "Student Units"."Total Score";
                        TotalUnits := TotalUnits + UnitsNo;

                        Gradings2.RESET;
                        Gradings2.SETRANGE(Gradings2.Category, ExamCategory);
                        LastGrade := '';
                        LastRemark := '';
                        LastScore := 0;

                        IF Gradings2.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF "Student Units"."Total Score" < LastScore THEN BEGIN
                                    IF ExitDo = FALSE THEN BEGIN
                                        Grade := LastGrade;
                                        //Remarksx:=LastRemark;
                                        ExitDo := TRUE;
                                        Points := UnitNo * PointsGPA;

                                        Gradings3.RESET;
                                        Gradings3.SETRANGE(Gradings3.Category, ExamCategory);
                                        Gradings3.SETRANGE(Gradings3.Grade, Grade);
                                        IF Gradings3.FIND('-') THEN
                                            IF Gradings3.Failed = TRUE THEN BEGIN

                                                Failed := TRUE;
                                                Grade := LastGrade;
                                                FailedAny := TRUE;

                                                "Student Units".Grade := 'E';
                                                "Student Units".Remarks := 'FAILED';
                                                "Student Units".MODIFY;
                                            END;
                                    END;
                                END;
                                LastGrade := Gradings2.Grade;
                                LastScore := Gradings2."Up to";
                                PointsGPA := Gradings2."4.0 Scale Points";
                                IF Gradings2.Failed = TRUE THEN
                                    //LastRemark:='Supplementary'
                                    IF STRLEN(FailUnits) < 240 THEN
                                        FailUnits := FailUnits + "Student Units".Unit + ','
                                    ELSE
                                        LastRemark := Gradings2.Remarks;

                            UNTIL Gradings2.NEXT = 0;

                            IF ExitDo = FALSE THEN BEGIN
                                Gradings2.RESET;
                                Gradings2.SETRANGE(Gradings2.Category, ExamCategory);
                                IF Gradings2.FIND('+') THEN BEGIN
                                    Grade := Gradings2.Grade;
                                    Points := UnitNo * PointsGPA;
                                    TotalPoints := TotalPoints + Points;
                                    IF Gradings2.Failed = TRUE THEN
                                        FailedAny := TRUE;

                                    //Remarksx:=Gradings2.Remarks;
                                END;
                            END;
                        END;

                    END ELSE BEGIN
                        Grade := '';

                        //Remarksx:='PASS';
                    END;

                    OUnits := OUnits + 1;
                    OScore := OScore + "Student Units"."Total Score";



                    "Student Units".CALCFIELDS("Student Units"."Programme Category");
                    "Student Units".CALCFIELDS("Project Unit");
                    IF "Student Units"."Programme Category" <> "Student Units"."Programme Category"::Postgraduate THEN BEGIN
                        IF "Student Units"."Project Unit" = FALSE THEN BEGIN
                            IF "Student Units"."Repeat Unit" = FALSE THEN BEGIN
                                IF (COPYSTR("Student Units".Semester, 7, 2)) > '14' THEN BEGIN//TRIM2 17

                                    "Student Units".CALCFIELDS("Student Units"."CAT Total Marks");
                                    "Student Units".CALCFIELDS("Student Units"."Exam Marks");
                                    "Student Units".CALCFIELDS("Student Units"."Ass Total Marks");

                                    //MESSAGE('CAT TOTAL %1, Exam Total %2, Ass Total %3 Unit%4',"Student Units"."CAT Total Marks","Student Units"."Exam Marks","Student Units"."Ass Total Marks","Student Units".Unit);
                                    IF ("Student Units"."CAT Total Marks" = 0) OR ("Student Units"."Ass Total Marks" = 0) OR ("Student Units"."Exam Marks" = 0) THEN BEGIN
                                        "Student Units".Grade := 'INC';
                                        "Student Units".Remarks := 'INCOMPLETE';
                                        "Student Units".MODIFY;
                                        Incomplete := TRUE;
                                    END;/* ELSE
                       "Student Units".Remarks:='PASS';*/ //To review this condition if it is necessary

                                END;
                            END;
                        END;
                    END;


                    //New Code JK
                    IF "Student Units".Grade = 'E' THEN BEGIN
                        FailedAny := TRUE;

                        IF FailedAny = TRUE THEN
                            IF IncludeFailed = FALSE THEN
                                CurrReport.SKIP;
                    END;
                    //JK

                    IF (TotalMarks <> 0) AND (TotalUnits <> 0) THEN
                        TotalMarks := (TotalMarks / TotalUnits);

                    IF FailedAny = FALSE THEN BEGIN

                        //IF Prog.GET("Student Units".Programme) THEN examcat:=Prog."Exam Category";
                        Gradings.RESET;
                        Gradings.SETRANGE(Gradings.Category, ExamCategory);
                        IF Gradings.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF TotalMarks < Gradings."Up to" THEN BEGIN
                                    IF ExitDo = FALSE THEN BEGIN
                                        ExitDo := TRUE;
                                        TotalGrade := Gradings.Grade;
                                        Remarks := Gradings.Remarks;
                                        //MESSAGE('Remarks %1, Grade %2',Remarks,Gradings.Grade);
                                    END;
                                END;


                            UNTIL Gradings.NEXT = 0;
                        END;
                    END ELSE BEGIN
                        RemarksDesc := 'FAIL';


                        //MESSAGE(FORMAT(TotalPoints)); Average GPA---------JK

                        AverageGPA := 0;
                        IF ((TotalPoints <> 0) AND (TotalUnits <> 0)) THEN
                            AverageGPA := ROUND((TotalPoints / TotalUnits), 0.01, '=');

                        GPALastScore := 0;
                        AverageGradeGPA := '';
                        GPAExitDo := FALSE;
                        GPALastGrade := '';

                        Grading5.RESET;
                        Grading5.SETRANGE(Grading5.Category, ExamCategory);
                        IF Grading5.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF AverageGPA < Grading5."4.0 Scale Points" THEN BEGIN
                                    IF GPAExitDo = FALSE THEN BEGIN
                                        GPAExitDo := TRUE;
                                        AverageGradeGPA := GPALastGrade;
                                    END;
                                END;

                                AverageGradeGPA := Grading5.Grade;

                            UNTIL Gradings.NEXT = 0;
                        END;

                        //MESSAGE(FORMAT(AverageGradeGPA));---------JK
                        //**********************************************

                    END;





                    //Trial JK Code:
                    //Put the code here JK
                    //New Code:

                    FailedAnyUnit := FALSE;
                    IncAnyUnit := FALSE;
                    RemarksDesc := '';
                    StudUnitRec.RESET;
                    StudUnitRec.SETRANGE("Student No.", "Course Registration"."Student No.");
                    StudUnitRec.SETRANGE(Programme, "Course Registration".Programme);
                    //StudUnitRec.SETRANGE(Stage,"Course Registration".stage);
                    StudUnitRec.SETRANGE(Semester, "Course Registration".Semester);
                    IF StudUnitRec.FIND('-') THEN BEGIN
                        REPEAT
                            IF StudUnitRec.Grade = 'E' THEN
                                FailedAnyUnit := TRUE;
                            IF StudUnitRec.Grade = 'INC' THEN
                                IncAnyUnit := TRUE;
                        //MESSAGE(StudUnitRec.Grade);

                        UNTIL StudUnitRec.NEXT = 0;
                    END;

                    IF FailedAnyUnit THEN
                        RemarksDesc := 'FAIL';


                    IF IncAnyUnit THEN
                        RemarksDesc := 'INCOMPLETE';

                    IF NOT FailedAnyUnit AND NOT IncAnyUnit THEN
                        RemarksDesc := 'PASS';

                end;

                trigger OnPostDataItem()
                begin
                    /*StudUnitRec.RESET;
                    StudUnitRec.SETRANGE("Student No.","Course Registration"."Student No.");
                    StudUnitRec.SETRANGE(Programme,"Course Registration".Programme);
                    //StudUnitRec.SETRANGE(Stage,"Course Registration".stage);
                    StudUnitRec.SETRANGE(Semester,"Course Registration".Semester);
                    IF StudUnitRec.FIND('-') THEN BEGIN
                      REPEAT
                        IF StudUnitRec.Grade <> '' THEN
                        StudUnitRec.Grade:='';
                        IF StudUnitRec.Remarks <> '' THEN
                        StudUnitRec.Remarks:='';
                    
                        StudUnitRec.MODIFY;
                    
                      UNTIL StudUnitRec.NEXT =0;
                      END;
                      */

                end;
            }
            dataitem("Grading System Setup"; "Grading System Setup")
            {
                DataItemLink = Category = FIELD(Programme);
                DataItemTableView = SORTING("Up to", Category, Grade)
                                    ORDER(Descending);
                column(Grading_System_Setup1_Description; Description)
                {
                }
                column(Grading_System_Setup1_Remarks; Remarks)
                {
                }
                column(Grading_System_Setup1__Grading_System_Setup1__Grade; "Grading System Setup".Grade)
                {
                }
                column(Grading_System_Setup1_RemarksCaption; FIELDCAPTION(Remarks))
                {
                }
                column(MarksCaption; MarksCaptionLbl)
                {
                }
                column(Key_to_Grading_System_Caption; Key_to_Grading_System_CaptionLbl)
                {
                }
                column(GradeCaption_Control1102760044; GradeCaption_Control1102760044Lbl)
                {
                }
                column(Date_________________________________________________________________________________________________Caption; Date_________________________________________________________________________________________________CaptionLbl)
                {
                }
                column(Date__________________________________________________________________________________________________________Caption; Date__________________________________________________________________________________________________________CaptionLbl)
                {
                }
                // column(DataItem1102760023; HOD______________________________________________________________________________________________________________________CaptLbl)
                // {
                // }//TODO
                column(Register_________________________________________________________________________________________________Caption; Register_________________________________________________________________________________________________CaptionLbl)
                {
                }
                column(Signed_Caption; Signed_CaptionLbl)
                {
                }
                column(Range_GradingSystem; "Grading System Setup".Range)
                {
                }
                column(Grading_System_Setup1_Up_to; "Up to")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET("Course Registration"."Student No.") THEN
                    RFound := TRUE;
                IF Prog.GET("Course Registration".Programme) THEN BEGIN
                    RFound := TRUE;
                    Faculty1 := Prog.Description;
                    Faculty2 := Prog.Faculty;
                END;

                Dimm.RESET;
                Dimm.SETRANGE(Dimm.Code, Faculty2);
                IF Dimm.FIND('-') THEN BEGIN
                    Faculty3 := Dimm.Name;
                    Faculty4 := Dimm.Name;
                END;

                IF Stages.GET("Course Registration".Programme, "Course Registration".Stage) THEN
                    RFound := TRUE;

                OUnits := 0;
                OScore := 0;
                MeanScore := 0;
                MeanGrade := '';
                FailedAny := FALSE;
                FailUnits := '';
                TotalUnits := 0;
                TotalMarks := 0;

                GradingDesc();
            end;

            trigger OnPreDataItem()
            begin
                //RepeatCheck.DELETEALL;
                "Course Registration".SETFILTER("Course Registration".Semester, "Course Registration".GETFILTER(
                "Course Registration"."Semester Filter"));

                ExamCat := 'GPA';
                ExamCategory := 'GPA';

                IF ExamCat = '' THEN
                    ERROR('Exam Category for ' + "Course Registration".GETFILTER("Course Registration".Programme) + ' has not been set!');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Report Filters")
                {
                    field("Include Failed Students"; IncludeFailed)
                    {
                    }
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

    trigger OnInitReport()
    begin
        IncludeFailed := TRUE;
    end;

    var
        Dimm: Record "Dimension Value";
        Cust: Record Customer;
        Prog: Record Programme;
        Stages: Record "Programme Stages";
        RFound: Boolean;
        UDesc: Text[200];
        Units: Record "Units/Subjects.";
        Result: Decimal;
        Grade: Text[150];
        Remarksx: Text[150];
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
        AdmNo: Code[150];
        Faculty1: Code[150];
        Faculty2: Code[150];
        Faculty3: Code[150];
        Faculty4: Code[150];
        Gradings2: Record "Grading System Setup";
        RepeatCheck: Record 51523109;
        TotalUnits: Integer;
        TotalMarks: Decimal;
        Gradings: Record "Grading System Setup";
        TotalGrade: Code[20];
        UnitsNo: Integer;
        FailUnits: Text[250];
        ExamCat: Code[20];
        FailedAny: Boolean;
        GCode: array[30] of Code[20];
        GRange: array[30] of Code[20];
        GDesc: array[30] of Text[50];
        i: Integer;
        Gradings3: Record "Grading System Setup";
        IncludeFailed: Boolean;
        Mode_of_StudyCaptionLbl: Label 'Mode of Study';
        ACADEMIC_RESULT_SLIPCaptionLbl: Label 'ACADEMIC RESULT SLIP';
        Units_CodeCaptionLbl: Label 'Units Code';
        LevelCaptionLbl: Label 'Level';
        ProgrammeCaptionLbl: Label 'Programme';
        Student_Name_CaptionLbl: Label 'Student Name:';
        DescriptionCaptionLbl: Label 'Description';
        ResultCaptionLbl: Label 'Result';
        GradeCaptionLbl: Label 'Grade';
        RemarkCaptionLbl: Label 'Remark';
        SemesterCaptionLbl: Label 'Semester';
        Mean_Grade_CaptionLbl: Label 'Mean Grade:';
        MarksCaptionLbl: Label 'Marks';
        Key_to_Grading_System_CaptionLbl: Label 'Key to Grading System:';
        GradeCaption_Control1102760044Lbl: Label 'Grade';
        Date_________________________________________________________________________________________________CaptionLbl: Label 'Date:  ..............................................................................................';
        Date__________________________________________________________________________________________________________CaptionLbl: Label 'Date:  .......................................................................................................';
        //TODO HOD______________________________________________________________________________________________________________________CaptLbl: Label 'HOD:  ...................................................................................................................';
        Register_________________________________________________________________________________________________CaptionLbl: Label 'Register:  ..............................................................................................';
        Signed_CaptionLbl: Label 'Signed:';
        ExamCategory: Code[30];
        GIntake: Record Intake;
        Incomplete: Boolean;
        StudUnitRec: Record "Student Units";
        RemarksDesc: Text;
        FailedAnyUnit: Boolean;
        IncAnyUnit: Boolean;
        "********************": Integer;
        CRHours: Decimal;
        Points: Decimal;
        UnitNo: Integer;
        PointsGPA: Decimal;
        TotalPoints: Decimal;
        AverageGPA: Decimal;
        Grading5: Record "Grading System Setup";
        GPALastScore: Decimal;
        AverageGradeGPA: Code[10];
        GPAExitDo: Boolean;
        GPALastGrade: Code[10];

    procedure GradingDesc()
    begin
        i := 0;
        Gradings2.RESET;
        Gradings2.SETCURRENTKEY(Category, "Up to");
        Gradings2.SETASCENDING("Up to", FALSE);
        //Gradings2.SETCURRENTKEY(Gradings2.Grade);
        Gradings2.SETRANGE(Gradings2.Category, ExamCategory);
        IF Gradings2.FIND('-') THEN BEGIN
            REPEAT
                i := i + 1;
                GRange[i] := Gradings2.Range;
                GCode[i] := Gradings2.Grade;
                GDesc[i] := Gradings2.Description;
            UNTIL Gradings2.NEXT = 0;
        END;
    end;
}

