
table 51523206 "Application Form Society"
{

    fields
    {
        field(1;"Application No.";Code[20])
        {
        }
        field(2;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(6;Society;Text[250])
        {
        }
        field(7;Award;Text[50])
        {
        }
        field(8;Course;Code[250])
        {
        }
    }

    keys
    {
        key(Key1;"Application No.","Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

