

table 51523059 "External Units/Subjects"
{

    fields
    {
        field(1; "Programme Code"; Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106343.Field1;
        }
        field(2; "Stage Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Code"));
        }
        field(3; "Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Units/Subjects".Code WHERE("Programme Code" = FIELD(Programme),
                                                       "Stage Code" = FIELD(Stage));

            trigger OnValidate()
            begin
                Units.RESET;
                Units.SETRANGE(Units."Programme Code", Programme);
                Units.SETRANGE(Units."Stage Code", Stage);
                Units.SETRANGE(Units.Code, Code);
                IF Units.FIND('-') THEN BEGIN
                    Desription := Units.Desription;
                    "No. Units" := Units."No. Units";
                    "Unit Type" := "Unit Type"::Elective;

                END;
            end;
        }
        field(4; Desription; Text[150])
        {
        }
        field(5; "Credit Hours"; Decimal)
        {
        }
        field(6; Amount; Decimal)
        {
        }
        field(7; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(8; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('COURSE'));
        }
        field(9; Remarks; Text[150])
        {
        }
        field(10; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            //TableRelation = Table39106343.Field1;
        }
        field(11; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(12; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects".Code WHERE("Programme Code" = FIELD("Programme Filter"),
                                                       "Stage Code" = FIELD("Stage Filter"));
        }
        field(13; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(14; "Lecture Room Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            // TableRelation = Table39106352.Field2;
        }
        field(15; "Total Income"; Decimal)
        {
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE(Programme = FIELD("Programme Code"),
                                                                     Stage = FIELD("Stage Code"),
                                                                     Unit = FIELD(Code),
                                                                     Semester = FIELD("Semester Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Students Registered"; Integer)
        {
            Editable = false;
        }
        field(17; "Unit Type"; Option)
        {
            OptionCaption = 'Core,Elective,Required';
            OptionMembers = Core,Elective,Required;
        }
        field(18; "Class Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            // TableRelation = Table39106383.Field3 WHERE(Field1 = FIELD("Programme Filter"),          Field2 = FIELD("Stage Filter"));       
        }
        field(19; "Student Type"; Option)
        {
            OptionCaption = ' ,Full Time,Part Time,Distance Learning';
            OptionMembers = " ","Full Time","Part Time","Distance Learning";
        }
        field(20; "Day Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            //TableRelation = Table39106346.Field1;
        }
        field(21; "Unit Class Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units Classes".Code WHERE(Programme = FIELD("Programme Code"),
                                                        Stage = FIELD("Stage Code"));
        }
        field(22; Allocation; Decimal)
        {
        }
        field(23; "Exam Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            //TableRelation = Table39106358.Field4 WHERE(Field1 = FIELD("Programme Filter"),                  Field2 = FIELD("Stage Filter"),                                                       Field3 = FIELD("Semester Filter"));
        }
        field(24; "Exam Date"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(25; Tested; Boolean)
        {
        }
        field(50; Prerequisite; Code[20])
        {
            TableRelation = "Units/Subjects".Code WHERE("Programme Code" = FIELD("Programme Code"));
        }
        field(51; "Lesson Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            // TableRelation = Table39106374.Field2;
        }
        field(52; "Common Unit"; Boolean)
        {
        }
        field(53; "No. Units"; Decimal)
        {
        }
        field(54; Programme; Code[20])
        {
            //TableRelation = Table39106343.Field1;
        }
        field(55; Stage; Code[20])
        {
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
    }

    keys
    {
        key(Key1; Programme, Stage, "Programme Code", "Stage Code", "Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Units: Record  "Units/Subjects";
}

