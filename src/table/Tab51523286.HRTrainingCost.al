

table 51523286 "HR Training Cost"
{

    fields
    {
        field(1;"Training Id";Code[50])
        {
            NotBlank = true;
            TableRelation = "HR Training Applications"."Application No";
        }
        field(2;"Training Cost Item";Code[30])
        {
        }
        field(3;Cost;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Training Id","Training Cost Item")
        {
        }
    }

    fieldgroups
    {
    }
}

