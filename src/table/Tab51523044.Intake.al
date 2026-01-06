
table 51523044 Intake
{
    DrillDownPageID = "Intake List";
    LookupPageID = "Intake List";

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(2; Description; Text[30])
        {
        }
        field(3; From; Date)
        {
        }
        field(4; "To"; Date)
        {
        }
        field(5; Registered; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD("Programme Filter"),
                                                             Posted = CONST(true),
                                                             Reversed = CONST(false),
                                                            "Semester Filter" = FIELD("Semester Filter"),
                                                             "Intake Code" = FIELD(Code)));
            FieldClass = FlowField;
        }
        field(6; "Programme Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(7; "Semester Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Semester.Code;
        }
        field(8; "PartTime Registered"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD("Programme Filter"),
                                                             "Semester Filter" = FIELD("Semester Filter"),
                                                             "Intake Code" = FIELD(Code),
                                                             Posted = CONST(true),
                                                             Reversed = CONST(false),
                                                             "Student Type" = CONST("Full Time"),
                                                             Stage = FIELD("Stage Filter")));
            FieldClass = FlowField;
        }
        field(9; "FullTime Registered"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD("Programme Filter"),
                                                            "Semester Filter" = FIELD("Semester Filter"),
                                                             "Intake Code" = FIELD(Code),
                                                             Posted = CONST(true),
                                                             Reversed = CONST(false),
                                                             "Student Type" = CONST(" "),
                                                             Stage = FIELD("Stage Filter")));
            FieldClass = FlowField;
        }
        field(10; "FullTime Paid"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE("Programme" = FIELD("Programme Filter"),
                                                             "Semester Filter" = FIELD("Semester Filter"),
                                                             "Intake Code" = FIELD(Code),
                                                             Posted = CONST(true),
                                                             Reversed = CONST(false),
                                                             "Student Type" = CONST(" "),
                                                             "Total Paid1" = FILTER(> 1000)));
            FieldClass = FlowField;
        }
        field(11; "PartTime Paid"; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD("Programme Filter"),
                                                             "Semester Filter" = FIELD("Semester Filter"),
                                                             "Intake Code" = FIELD(Code),
                                                             Posted = CONST(true),
                                                             Reversed = CONST(false),
                                                             "Student Type" = CONST("Full Time"),
                                                             "Total Paid1" = FILTER(> 1000)));
            FieldClass = FlowField;
        }
        field(12; Paid; Integer)
        {
            CalcFormula = Count("Course Registration" WHERE(Programme = FIELD("Programme Filter"),
                                                             "Semester Filter" = FIELD("Semester Filter"),
                                                             "Intake Code" = FIELD(Code),
                                                             Posted = CONST(true),
                                                             Reversed = CONST(false),
                                                             "Total Paid1" = FILTER(> 1000)));
            FieldClass = FlowField;
        }
        field(13; Current; Boolean)
        {
        }
        field(14; "Stage Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages"."Code" WHERE("Programme Code" = FIELD("Programme Filter"));
        }
        field(15; "Campus Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(16; "Academic Year"; Code[30])
        {
            TableRelation = "Academic Year";
        }
        field(17; "Use New Grading System"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }
}

