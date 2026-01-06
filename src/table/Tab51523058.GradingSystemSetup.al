

table 51523058 "Grading System Setup"
{

    fields
    {
        field(1; Category; Code[20])
        {
            NotBlank = true;
            TableRelation = "Exam Category".Code;
        }
        field(2; Grade; Code[20])
        {
            NotBlank = true;
        }
        field(3; Description; Text[150])
        {
        }
        field(4; "Up to"; Decimal)
        {
        }
        field(5; Remarks; Text[150])
        {
        }
        field(6; Failed; Boolean)
        {
        }
        field(7; Range; Text[150])
        {
        }
        field(50000; Award; Text[50])
        {
        }
        field(50001; "Up to (Award)"; Decimal)
        {
        }
        field(50002; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(50003; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(50004; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(50005; "Student Count"; Integer)
        {
            CalcFormula = Count("Student Units" WHERE(Grade = FIELD(Grade),
                                                       Programme = FIELD("Programme Filter"),
                                                       Stage = FIELD("Stage Filter"),
                                                       Semester = FIELD("Semester Filter"),
                                                       Unit = FIELD("Unit Filter")));
            FieldClass = FlowField;
        }
        field(50006; "Unit Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Units/Subjects".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(50007; From; Decimal)
        {
        }
        field(50008; "To"; Decimal)
        {
        }
        field(60000; "4.0 Scale Points"; Decimal)
        {
        }
    }

    keys
    {
        key(Key1; Category, "Up to")
        {
        }
        key(Key2; Grade)
        {
        }
    }

    fieldgroups
    {
    }
}

