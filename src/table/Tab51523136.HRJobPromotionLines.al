

table 51523136 "HR Job Promotion Lines"
{

    fields
    {
        field(1;"Employee No.";Code[20])
        {
            NotBlank = true;
        }
        field(2;Postion;Text[150])
        {
            NotBlank = true;
        }
        field(3;Date;Date)
        {
        }
        field(4;Remarks;Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"Employee No.",Postion,Date)
        {
        }
    }

    fieldgroups
    {
    }
}

