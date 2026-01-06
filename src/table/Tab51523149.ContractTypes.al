

table 51523149 "Contract Types"
{
    DrillDownPageID = 51523201;
    LookupPageID = 51523201;

    fields
    {
        field(1;Contract;Code[20])
        {
            NotBlank = true;
        }
        field(2;Remarks;Text[200])
        {
        }
        field(3;"Pays Provident";Boolean)
        {
        }
        field(4;"Pays Pension";Boolean)
        {
        }
        field(5;"Entitled Leave Days Per Month";Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;Contract)
        {
        }
    }

    fieldgroups
    {
    }
}

