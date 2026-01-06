
    
table 51523028 "Hr Cue"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
        }
        field(2; "Employee-Active"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE(Status = FILTER(Normal)));
            FieldClass = FlowField;
        }
        field(3; "Employee-Male"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE(Gender = FILTER(Male),
                                                     Status = FILTER(Normal)));
            FieldClass = FlowField;
        }
        field(4; "Employee-Female"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE(Gender = FILTER(Female),
                                                     Status = FILTER(Normal)));
            FieldClass = FlowField;
        }
        field(5; "Employee-InActive"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE(Status = FILTER(<> Normal)));
            FieldClass = FlowField;
        }
        field(19; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

