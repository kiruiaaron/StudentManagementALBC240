

table 51523120 "Cheque Types"
{
    DrillDownPageID = 51523317;
    LookupPageID = 51523317;

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;Description;Text[50])
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }
}

