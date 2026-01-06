

table 51523188 "HMS Cue"
{

    fields
    {
        field(1;"Primary Key";Code[10])
        {
        }
        field(2;Students;Integer)
        {
            FieldClass = Normal;
        }
        field(3;Employees;Integer)
        {
            FieldClass = FlowField;
        }
        field(4;Dependants;Integer)
        {
            FieldClass = FlowField;
        }
        field(5;"Other Patients";Integer)
        {
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

