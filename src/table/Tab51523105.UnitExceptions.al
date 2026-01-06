

table 51523105 "Unit Exceptions"
{

    fields
    {
        field(1;Programme;Code[20])
        {
            TableRelation = Programme.Code;
        }
        field(2;Stage;Code[20])
        {
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(3;Unit;Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(4;Description;Text[50])
        {
        }
        field(5;"Excemption Group";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;Programme)
        {
        }
    }

    fieldgroups
    {
    }
}

