

table 51523110 "Exemption Codes"
{

    fields
    {
        field(1;"Code";Code[20])
        {
        }
        field(2;Description;Text[30])
        {
        }
        field(3;Programme;Code[20])
        {
            TableRelation = Programme.Code;
        }
        field(4;Stage;Code[20])
        {
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(5;"Unit Code";Code[20])
        {
            TableRelation = "Units/Subjects."."Programme Code" WHERE ("Programme Code"=FIELD(Programme),
                                                                      "Stage Code"=FIELD(Stage));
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

