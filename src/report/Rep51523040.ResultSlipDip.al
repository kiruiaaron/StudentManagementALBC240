
report 51523040 "Result Slip-Dip"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Result Slip-Dip.rdlc';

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
            column(Cust_Name; Cust.Name)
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
            column(Course_Reg_Faculty; Faculty1)
            {
            }
            column(SignedBy_; SignedBy)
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
                column(UDesc; UDesc)
                {
                }
                column(Student_Units__Student_Units___Total_Score_; "Student Units"."Total Score")
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Student_Units_Grade; Grade)
                {
                }
                column(Student_Units_Remarks; Remarks)
                {
                }
                column(MeanGrade; MeanGrade)
                {
                }
                column(Mean_Grade_Caption; Mean_Grade_CaptionLbl)
                {
                }
                column(Student_Units_Programme; Programme)
                {
                }
                column(Student_Units_Stage; Stage)
                {
                }
                column(Student_Units_Semester; Semester)
                {
                }
                column(Student_Units_Reg__Transacton_ID; "Reg. Transacton ID")
                {
                }
                column(Student_Units_Student_No_; "Student No.")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    Grade := '';
                    Remarks := '';

                    // Check Unit Repetition
                    IF RepeatCheck.GET("Student Units"."Student No.", "Student Units".Programme, "Student Units".Unit) THEN BEGIN
                        CurrReport.SKIP;
                    END ELSE BEGIN
                        RepeatCheck.INIT;
                        RepeatCheck.No := "Student Units"."Student No.";
                        RepeatCheck.Programme := "Student Units".Programme;
                        RepeatCheck.Unit := "Student Units".Unit;
                        RepeatCheck.INSERT;
                    END;



                    UDesc := '';
                    Units.RESET;
                    Units.SETRANGE(Units."Programme Code", "Student Units".Programme);
                    Units.SETRANGE(Units.Code, Unit);
                    IF Units.FIND('-') THEN BEGIN
                        UDesc := Units.Desription;
                        UnitsNo := 1;
                    END;
                    IF UnitsNo = 0 THEN UnitsNo := 1;

                    "Student Units".CALCFIELDS("Student Units"."Total Score");
                    IF "Student Units"."Total Score" > 0 THEN BEGIN
                        TotalMarks := TotalMarks + "Student Units"."Total Score";
                        TotalUnits := TotalUnits + UnitsNo;

                        Gradings2.RESET;
                        Gradings2.SETRANGE(Gradings2.Category, ExamCat);
                        LastGrade := '';
                        LastRemark := '';
                        LastScore := 0;
                        IF Gradings2.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF "Student Units"."Total Score" < LastScore THEN BEGIN
                                    IF ExitDo = FALSE THEN BEGIN
                                        Grade := LastGrade;
                                        Remarks := LastRemark;
                                        ExitDo := TRUE;

                                        Gradings3.RESET;
                                        Gradings3.SETRANGE(Gradings3.Category, ExamCat);
                                        Gradings3.SETRANGE(Gradings3.Grade, Grade);
                                        IF Gradings3.FIND('-') THEN
                                            IF Gradings3.Failed = TRUE THEN BEGIN
                                                Failed := TRUE;
                                                Grade := LastGrade;
                                                FailedAny := TRUE;
                                            END;

                                    END;
                                END;
                                LastGrade := Gradings2.Grade;
                                LastScore := Gradings2."Up to";
                                IF Gradings2.Failed = TRUE THEN
                                    //LastRemark:='Supplementary'
                                    IF STRLEN(FailUnits) < 240 THEN
                                        FailUnits := FailUnits + "Student Units".Unit + ','
                                    ELSE
                                        LastRemark := Gradings2.Remarks;

                            UNTIL Gradings2.NEXT = 0;

                            IF ExitDo = FALSE THEN BEGIN
                                Gradings2.RESET;
                                Gradings2.SETRANGE(Gradings2.Category, ExamCat);
                                IF Gradings2.FIND('+') THEN BEGIN
                                    Grade := Gradings2.Grade;
                                    IF Gradings2.Failed = TRUE THEN
                                        FailedAny := TRUE;

                                    //Remarks:=Gradings2.Remarks;
                                END;

                            END;
                        END;

                    END ELSE BEGIN
                        Grade := '';
                        //Remarks:='PASS';
                    END;

                    OUnits := OUnits + 1;
                    OScore := OScore + "Student Units"."Total Score";
                    IF Grade = 'E' THEN
                        FailedAny := TRUE;

                    IF FailedAny = TRUE THEN
                        IF IncludeFailed = FALSE THEN
                            CurrReport.SKIP;

                    "Student Units".CALCFIELDS("Student Units"."Programme Category");
                    "Student Units".CALCFIELDS("Project Unit");
                    IF "Student Units"."Programme Category" <> "Student Units"."Programme Category"::Postgraduate THEN BEGIN
                        IF "Student Units"."Project Unit" = FALSE THEN BEGIN
                            IF (COPYSTR("Student Units".Semester, 7, 2)) > '14' THEN BEGIN
                                "Student Units".CALCFIELDS("Student Units"."CAT Total Marks");
                                "Student Units".CALCFIELDS("Student Units"."Exam Marks");
                                IF ("Student Units"."CAT Total Marks" = 0) OR ("Student Units"."Exam Marks" = 0) THEN BEGIN
                                    "Student Units".Grade := 'INC';
                                    "Student Units".Remarks := 'INCOMPLETE';
                                END;
                            END;
                        END;
                    END;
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
                // column(DataItem1102760023; HOD_____________________________________________________________________________________________________________________zCaptLbl)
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
            }

            trigger OnAfterGetRecord()
            begin

                IF Cust.GET("Course Registration"."Student No.") THEN
                    RFound := TRUE;
                IF Prog.GET("Course Registration".Programme) THEN BEGIN
                    RFound := TRUE;
                    Faculty1 := Prog.Description;
                END;

                Dimm.RESET;
                Dimm.SETRANGE(Dimm.Code, Faculty);
                IF Dimm.FIND('-') THEN
                    Faculty1 := Dimm.Name;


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
            end;

            trigger OnPreDataItem()
            begin
                RepeatCheck.DELETEALL;
                "Course Registration".SETFILTER("Course Registration".Semester, "Course Registration".GETFILTER(
                "Course Registration"."Semester Filter"));

                // Get Exam Category
                IF Prog.GET("Course Registration".GETFILTER("Course Registration".Programme)) THEN
                    ExamCat := Prog."Exam Category";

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
                    field("Signed By"; SignedBy)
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

    trigger OnPreReport()
    begin

        // Checking Rights
        /*Memb.RESET;
        Memb.SETRANGE(Memb."User ID",USERID);
        Memb.SETRANGE(Memb."Role ID",'EXAM');
        IF Memb.COUNT=0 THEN ERROR('Please Note That You Dont Have Rights To Access This Section!');*/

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
        Remarks: Text[150];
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
        Faculty1: Code[100];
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
        GCode: array[5] of Code[20];
        GRange: array[5] of Code[20];
        GDesc: array[5] of Text[50];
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
        MASENO_UNIVERSITYCaptionLbl: Label 'MASENO UNIVERSITY';
        Mean_Grade_CaptionLbl: Label 'Mean Grade:';
        MarksCaptionLbl: Label 'Marks';
        Key_to_Grading_System_CaptionLbl: Label 'Key to Grading System:';
        GradeCaption_Control1102760044Lbl: Label 'Grade';
        Date_________________________________________________________________________________________________CaptionLbl: Label 'Date:  ..............................................................................................';
        Date__________________________________________________________________________________________________________CaptionLbl: Label 'Date:  .......................................................................................................';
        //TODO HOD______________________________________________________________________________________________________________________CaptLbl: Label 'HOD:  ...................................................................................................................';
        Register_________________________________________________________________________________________________CaptionLbl: Label 'Register:  ..............................................................................................';
        Signed_CaptionLbl: Label 'Signed:';
        SignedBy: Option Dean,Director;

    procedure GradingDesc()
    begin
        i := 0;
        Gradings2.RESET;
        Gradings2.SETRANGE(Gradings2.Category, ExamCat);
        Gradings2.SETCURRENTKEY(Gradings2.Grade);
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

