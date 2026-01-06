

table 51523084 "Time Table"
{

    fields
    {
        field(1; Programme; Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2; Stage; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(3; Unit; Code[20])
        {
            NotBlank = true;
            TableRelation = "Units/Subjects".Code WHERE("Programme Code" = FIELD(Programme),
                                                       "Stage Code" = FIELD(Stage));

            trigger OnValidate()
            begin
                /*
                  IF Period<>'' THEN BEGIN
                 IF "Time Table Type"<>"Time Table Type"::Teaching THEN BEGIN
                 StudUnits.RESET;
                 StudUnits.SETRANGE(StudUnits.Programme,Programme);
                 StudUnits.SETRANGE(StudUnits.Unit,Unit);
                 StudUnits.SETRANGE(StudUnits.Stage,Stage);
                 IF StudUnits.FIND('-') THEN BEGIN
                 REPEAT
                 IF TTBuff.GET(StudUnits."Student No.",StudUnits.Unit,Period) THEN BEGIN
                 ERROR('There is students conflict in unit '+Unit+' Period '+Period);
                 END ELSE BEGIN
                 TTBuff.INIT;
                 TTBuff.No:=StudUnits."Student No.";
                 TTBuff.Unit:=Unit;
                 TTBuff.Period:=Period;
                 TTBuff.INSERT;
                 END;
                 UNTIL StudUnits.NEXT=0;
                 END;
                 END;
                 END;
                 */
                Units2.RESET;
                Units2.SETRANGE(Units2."Programme Code", Programme);
                Units2.SETRANGE(Units2."Stage Code", Stage);
                Units2.SETRANGE(Units2.Code, Unit);
                IF Units2.FIND('-') THEN BEGIN
                    Units2."Time Table" := TRUE;
                    Units2.MODIFY;
                    "Unit Description" := Units2.Desription;
                END;

                LectUnits.RESET;
                LectUnits.SETRANGE(LectUnits.Programme, Programme);
                LectUnits.SETRANGE(LectUnits.Stage, Stage);
                LectUnits.SETRANGE(LectUnits.Semester, Semester);
                LectUnits.SETRANGE(LectUnits.Unit, Unit);
                IF LectUnits.FIND('-') THEN BEGIN
                    Lecturer := LectUnits.Lecturer;
                    IF Emp.GET(LectUnits.Lecturer) THEN
                        "Lecturer Name" := Emp."First Name";
                    MODIFY;
                END;

            end;
        }
        field(4; Semester; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD(Programme));
        }
        field(5; Period; Code[20])
        {
            NotBlank = true;
            TableRelation = Lessons.Code;

            trigger OnValidate()
            begin
                IF Period <> '' THEN BEGIN
                    IF "Time Table Type" <> "Time Table Type"::Teaching THEN BEGIN
                        StudUnits.RESET;
                        StudUnits.SETRANGE(StudUnits.Programme, Programme);
                        StudUnits.SETRANGE(StudUnits.Unit, Unit);
                        StudUnits.SETRANGE(StudUnits.Stage, Stage);
                        IF StudUnits.FIND('-') THEN BEGIN
                            REPEAT
                                TTBuff.RESET;
                                TTBuff.SETRANGE(TTBuff.No, StudUnits."Student No.");
                                TTBuff.SETRANGE(TTBuff.Unit, Unit);
                                TTBuff.SETRANGE(TTBuff.Period, Period);
                                IF TTBuff.FINDLAST THEN BEGIN

                                END ELSE BEGIN
                                    TTBuff.INIT;
                                    TTBuff.No := StudUnits."Student No.";
                                    TTBuff.Unit := Unit;
                                    TTBuff.Period := Period;
                                    TTBuff.INSERT;
                                END;
                            UNTIL StudUnits.NEXT = 0;
                        END;

                        TTBuff.RESET;
                        TTBuff.SETRANGE(TTBuff.No, StudUnits."Student No.");
                        // TTBuff.SETRANGE(TTBuff.Unit,Unit);
                        TTBuff.SETRANGE(TTBuff.Period, Period);
                        IF TTBuff.COUNT > 1 THEN
                            ERROR('There is students conflict in unit ' + Unit + ' Period ' + Period);

                    END;
                END;
            end;
        }
        field(6; "Day of Week"; Code[20])
        {
            TableRelation = "Day Of Week".Day;
        }
        field(7; "Day Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Lessons.Code;
        }
        field(8; "Lecture Room"; Code[10])
        {
            TableRelation = IF ("Room Type" = CONST(Room)) "Lecture Rooms".Code
            ELSE IF ("Room Type" = CONST(Labs)) "Lecture Rooms".Code;
        }
        field(9; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(10; Class; Code[20])
        {
            NotBlank = false;
            TableRelation = "Course Classes".Code WHERE(Programme = FIELD(Programme),
                                                         Stage = FIELD(Stage));
        }
        field(11; "No. Of Hours"; Decimal)
        {
        }
        field(12; Lecturer; Code[20])
        {
            NotBlank = true;
            TableRelation = "HR Employee"."No.";
        }
        field(13; "Unit Class"; Code[20])
        {
            NotBlank = false;
            TableRelation = "Units Classes".Code WHERE(Programme = FIELD(Programme),
                                                        Stage = FIELD(Stage),
                                                        Unit = FIELD(Unit));
        }
        field(14; Exam; Code[20])
        {
            TableRelation = Exams.Code WHERE("Programme Code" = FIELD(Programme),
                                              "Stage Code" = FIELD(Stage),
                                              Semester = FIELD(Semester));
        }
        field(15; "Exam Date"; Text[30])
        {
        }
        field(16; Released; Boolean)
        {
        }
        field(17; "Full Time/Part Time"; Option)
        {
            OptionCaption = 'Full Time,Part Time';
            OptionMembers = "Full Time","Part Time";
        }
        field(18; Department; Code[20])
        {
        }
        field(19; "Programme Option"; Code[20])
        {
        }
        field(20; "Room Type"; Option)
        {
            OptionCaption = 'Room,Labs';
            OptionMembers = Room,Labs;
        }
        field(21; "Time Table Type"; Option)
        {
            OptionCaption = ',Teaching,Exam,Special,Supplimentary';
            OptionMembers = " ",Teaching,Exam,Special,Supplimentary;
        }
        field(22; "Unit Description"; Text[100])
        {
        }
        field(23; "Lecturer Name"; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; Programme, Stage, Unit, Semester, Period, "Day of Week", "Lecture Room", Class, "Unit Class", Exam, Released)
        {
            SumIndexFields = "No. Of Hours";
        }
        key(Key2; "Day of Week")
        {
        }
        key(Key3; Period)
        {
        }
        key(Key4; "Day of Week", Period)
        {
        }
        key(Key5; Stage)
        {
        }
    }

    fieldgroups
    {
    }

    var
        TTBuff: Record 51523107;
        StudUnits: Record "Student Units";
        TAppear: Integer;
        Units2: Record "Units/Subjects.";
        LectUnits: Record "Lecturers Units";
        Emp: Record "HR Employee";
}

