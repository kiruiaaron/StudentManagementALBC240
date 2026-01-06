

table 51523290 Advertising
{

    fields
    {
        field(1;"Need Code";Code[20])
        {
            NotBlank = true;
        //todo    TableRelation = "Recruitment Needs";
        }
        field(2;"Advertising Media";Code[20])
        {
            NotBlank = true;
            TableRelation = Vendor."No.";
        }
        field(3;Date;Date)
        {
        }
        field(4;Amount;Decimal)
        {
        }
        field(5;"Advertisement Description";Text[200])
        {
        }
        field(6;Attachment;Boolean)
        {
            Editable = false;
        }
        field(7;Posted;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Need Code")
        {
        }
    }

    fieldgroups
    {
    }
}

