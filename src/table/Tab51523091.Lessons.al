
table 51523091 Lessons
{

    fields
    {
        field(1;"No.";Integer)
        {
        }
        field(2;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(3;Descrition;Text[30])
        {
        }
        field(4;"Start Time";Time)
        {
        }
        field(5;"End Time";Time)
        {
        }
        field(6;"No Of Hours";Decimal)
        {
        }
        field(7;"Full Time/Part Time";Option)
        {
            OptionCaption = 'Full Time,Part Time';
            OptionMembers = "Full Time","Part Time";
        }
    }

    keys
    {
        key(Key1;"No.","Code")
        {
        }
    }

    fieldgroups
    {
    }
}

