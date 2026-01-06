table 51523412 "Unit Campus"
{

    fields
    {
        field(1;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
    }

    keys
    {
        key(Key1;"Unit Code","Campus Code")
        {
        }
    }

    fieldgroups
    {
    }
}

