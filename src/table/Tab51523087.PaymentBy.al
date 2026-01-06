

table 51523087 "Payment By"
{
    DrillDownPageID = 51523087;
    LookupPageID = 51523087;

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;Description;Text[200])
        {
        }
        field(3;"Government Sponsor";Boolean)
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

