

table 51523047 Semester
{
    DrillDownPageID = 51523085;
    LookupPageID = 51523085;

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(2; Description; Text[150])
        {
        }
        field(3; From; Date)
        {
        }
        field(4; "To"; Date)
        {
        }
        field(5; Remarks; Text[150])
        {
        }
        field(20000; "Semester Select"; Boolean)
        {
            FieldClass = FlowFilter;
        }
        field(20001; Campus; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(20002; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(20003; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(20004; "Intake Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Intake.Code;
        }
        field(20005; "Campus Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(20006; "Programme Category"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Categories".Code;
        }
        field(50000; "Academic Year"; Code[20])
        {
            TableRelation = "Academic Year".Code;
        }
        field(50001; "Current Semester"; Boolean)
        {
        }
        field(50002; "Semester Numbering"; Integer)
        {
        }
        field(50003; "Covid Grading System"; Boolean)
        {
        }
        field(50004; "Sign Nominal From"; Date)
        {
        }
        field(50005; "Sign Nominal To"; Date)
        {
        }
        field(50006; Closed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Code", Campus)
        {
        }
    }

    fieldgroups
    {
    }
}

