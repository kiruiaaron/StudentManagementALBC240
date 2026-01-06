

table 51523072 "Online Audit Trail"
{

    fields
    {
        field(1;"User Name";Code[20])
        {
            Editable = false;
        }
        field(2;"Session ID";Text[250])
        {
            Editable = false;
        }
        field(3;Transaction;Text[250])
        {
            Editable = false;
        }
        field(4;"Time of Transaction";DateTime)
        {
            Editable = false;
        }
        field(5;"Entry No";Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"User Name")
        {
        }
    }

    fieldgroups
    {
    }
}

