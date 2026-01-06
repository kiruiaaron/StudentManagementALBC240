

table 51523070 Building
{

    fields
    {
        field(1;"Building Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;Description;Text[150])
        {
        }
        field(3;"Lecture Room";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Building Code")
        {
        }
    }

    fieldgroups
    {
    }
}

