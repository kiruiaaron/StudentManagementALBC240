
table 51523015 Category
{

    fields
    {
        field(1; "Code"; Code[10])
        {
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
        }
        field(3; "Leave days"; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "Code", Description)
        {
        }
    }

    fieldgroups
    {
    }
}

