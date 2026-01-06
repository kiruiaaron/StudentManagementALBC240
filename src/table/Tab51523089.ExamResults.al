

table 51523089 "Exam Results"
{
    DrillDownPageID = 51523311;
    LookupPageID = 51523311;

    fields
    {
        field(1; Programme; Code[20])
        {
            Editable = false;
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2; Stage; Code[20])
        {
            Editable = false;
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(3; Unit; Code[20])
        {
            Editable = false;
            NotBlank = true;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme),
                                                          "Stage Code" = FIELD(Stage));
        }
        field(4; Semester; Code[20])
        {
            Editable = false;
            NotBlank = true;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD(Programme));
        }
        field(5; Score; Decimal)
        {
            Editable = false;
            NotBlank = true;

            trigger OnValidate()
            begin

                IF SExams.GET(Programme, Stage, Semester, Exam) THEN BEGIN
                    IF Score > SExams."Max.Score" THEN
                        ERROR('Score can not be greater than the maximum score.');
                    IF Score > 0 THEN BEGIN
                        Percentage := (Score / SExams."Max.Score") * 100;
                        Contribution := Percentage * (SExams."Contribution %" / 100);
                        Gradings.RESET;
                        Gradings.SETRANGE(Gradings."Programme Filter", Programme);
                        LastGrade := '';
                        LastScore := 0;
                        IF Gradings.FIND('-') THEN BEGIN
                            ExitDo := FALSE;
                            REPEAT
                                IF Percentage < LastScore THEN BEGIN
                                    IF ExitDo = FALSE THEN BEGIN
                                        ExitDo := TRUE;
                                        Grade := LastGrade;
                                    END;
                                END;
                                LastGrade := Gradings.Grade;
                                LastScore := Gradings."Up to";

                            UNTIL Gradings.NEXT = 0;

                            IF ExitDo = FALSE THEN BEGIN
                                Gradings2.RESET;
                                Gradings2.SETRANGE(Gradings2."Programme Filter", Programme);
                                IF Gradings2.FIND('+') THEN
                                    Grade := Gradings2.Grade

                            END;


                        END;

                    END ELSE BEGIN
                        Percentage := 0;
                        Contribution := 0;
                        Grade := '';
                    END;

                END;

                UserID := UserID;
                MODIFY;
            end;
        }
        field(6; Exam; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin

                Exams.RESET;
                IF ((Programme <> '') AND (Stage <> '')
                AND (Semester <> '') AND (Exam <> ''))
                THEN BEGIN
                    Exams.SETFILTER(Exams."Programme Filter", Programme);
                    Exams.SETFILTER(Exams."Stage Code", Stage);
                    Exams.SETFILTER(Exams.Semester, Semester);
                    Exams.SETFILTER(Exams.Code, Exam);
                    RCount := Exams.COUNT;
                    IF Exams.FIND('-') THEN BEGIN
                        Type := Exams.Type;
                        VALIDATE(ExamType, Type);
                        ExamType := Type;
                        MODIFY;
                    END;
                END;
            end;
        }
        field(7; "Reg. Transaction ID"; Code[20])
        {
        }
        field(8; "Student No."; Code[20])
        {
            Editable = false;
            NotBlank = true;
            TableRelation = Customer."No.";
        }
        field(9; Grade; Code[20])
        {
            TableRelation = "Grading System Setup".Grade WHERE("Programme Filter" = FIELD(Programme));
        }
        field(10; Percentage; Decimal)
        {
        }
        field(11; Contribution; Decimal)
        {
            Editable = false;
        }
        field(12; ExamType; Code[50])
        {
            Editable = false;
        }
        field(21; SN; Integer)
        {
        }
        field(22; Reported; Boolean)
        {
        }
        field(23; UserID; Code[20])
        {
            Editable = false;
        }
        field(24; "Lecturer Names"; Text[100])
        {
        }
        field(50000; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(50001; "Original Score"; Decimal)
        {
            Editable = false;
        }
        field(50002; "Last Edited By"; Code[20])
        {
            Editable = false;
        }
        field(50003; "Last Edited On"; Date)
        {
        }
        field(50004; Submitted; Boolean)
        {
        }
        field(50005; "Submitted On"; Date)
        {
        }
        field(50006; "Submitted By"; Code[20])
        {
        }
        field(50007; "Exam Period"; Code[20])
        {
            TableRelation = "Exam Periods".Code;
        }
        field(50008; "Project Unit"; Boolean)
        {
            CalcFormula = Lookup("Units/Subjects."."Project Unit" WHERE("Programme Code" = FIELD(Programme),
                                                                         Code = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50009; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(50010; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(50011; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Semester.Code;
        }
        field(50012; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(50013; "Reg Exist Counter"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE("Reg. Transacton ID" = FIELD("Reg. Transaction ID"),
                                                             "Student No." = FIELD("Student No.")));
            FieldClass = FlowField;
        }
        field(50014; "Unt Reg EXist Counter"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE("Reg. Transacton ID" = FIELD("Reg. Transaction ID"),
                                                       "Student No." = FIELD("Student No."),
                                                       Unit = FIELD(Unit)));
            FieldClass = FlowField;
        }
        field(50015; Cancelled; Boolean)
        {
        }
        field(50016; "Cancelled On"; Date)
        {
        }
        field(50017; "Cancelled By"; Code[20])
        {
        }
        field(50018; "Marks Count"; Integer)
        {
            CalcFormula = Count("Exam Results" WHERE(Programme = FIELD(Programme),
                                                      Stage = FIELD(Stage),
                                                      Unit = FIELD(Unit),
                                                      Semester = FIELD(Semester),
                                                      ExamType = FIELD(ExamType),
                                                      Cancelled = FIELD(Cancelled),
                                                      Score = FIELD(Score)));
            FieldClass = FlowField;
        }
        field(50019; Comments; Text[100])
        {
        }
        field(50020; "Corrected From New Portal"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Student No.", Programme, Stage, Unit, Semester, ExamType, "Line No")
        {
        }
        key(Key2; ExamType, "Student No.", Programme, Stage, Semester)
        {
            SumIndexFields = Score;
        }
        key(Key3; "Student No.", Programme, Unit, "Reg. Transaction ID")
        {
            SumIndexFields = Contribution;
        }
        key(Key4; "Student No.", Programme, Stage, Unit, Semester, ExamType, Exam, Cancelled)
        {
            SumIndexFields = Score, Contribution;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        ERROR('Deletion not Allowed');
    end;

    trigger OnModify()
    begin
        // ERROR('Modification not Allowed');
    end;

    var
        SExams: Record Exams;
        Gradings: Record 51523058;
        LastGrade: Code[20];
        LastScore: Decimal;
        ExitDo: Boolean;
        Gradings2: Record 51523058;
        Exams: Record Exams;
        RCount: Integer;
        Type: Text[150];
}

