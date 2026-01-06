

table 51523172 "Bracket Tables"
{
    DrillDownPageID = 51523233;
    LookupPageID = 51523233;

    fields
    {
        field(1;"Bracket Code";Code[10])
        {
            NotBlank = true;
        }
        field(2;"Bracket Description";Text[80])
        {
        }
        field(3;"Effective Starting Date";Date)
        {
        }
        field(4;"Effective End Date";Date)
        {
        }
        field(5;Annual;Boolean)
        {
        }
        field(6;"Tax Relief";Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Bracket Code")
        {
        }
    }

    fieldgroups
    {
    }
}

