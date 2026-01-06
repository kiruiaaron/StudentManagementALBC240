

table 51523195 "Course Classes"
{

    fields
    {
        field(1;Programme;Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2;Stage;Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(3;"Code";Code[20])
        {
        }
        field(4;Description;Text[150])
        {
            NotBlank = true;
        }
    }

    keys
    {
        key(Key1;Programme,Stage,"Code")
        {
        }
    }

    fieldgroups
    {
    }
}

