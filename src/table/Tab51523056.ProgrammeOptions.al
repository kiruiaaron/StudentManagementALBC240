

table 51523056 "Programme Options"
{

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2;"Stage Code";Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD("Programme Code"));
        }
        field(3;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(4;Desription;Text[150])
        {
        }
    }

    keys
    {
        key(Key1;"Programme Code","Code")
        {
        }
    }

    fieldgroups
    {
    }
}

