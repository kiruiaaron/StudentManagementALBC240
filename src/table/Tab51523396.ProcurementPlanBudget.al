table 51523396 "Procurement Plan Budget"
{

    fields
    {
        field(1;"Department Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(2;"Plan Period";Code[20])
        {
            DataClassification = ToBeClassified;
           //todo TableRelation = "Procurement Plan Period" WHERE (Active=FILTER(true));
        }
        field(3;"Budgeted Amount";Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Department Code","Plan Period")
        {
        }
    }

    fieldgroups
    {
    }
}

