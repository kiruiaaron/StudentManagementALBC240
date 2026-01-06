
table 51523126 "HR Drivers Licence"
{

    fields
    {
        field(1;"Code";Code[10])
        {
            NotBlank = true;
        }
        field(2;"Drivers Licence";Text[30])
        {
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

