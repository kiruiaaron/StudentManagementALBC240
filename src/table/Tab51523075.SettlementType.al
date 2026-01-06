

table 51523075 "Settlement Type"
{
    DrillDownPageID = 51523241;
    LookupPageID = 51523241;

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;Description;Text[150])
        {
        }
        field(3;Remarks;Text[150])
        {
        }
        field(4;Installments;Boolean)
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

