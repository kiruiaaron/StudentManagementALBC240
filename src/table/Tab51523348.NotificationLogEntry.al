table 51523348 "Notification Log Entry"
{

    fields
    {
        field(1; ID; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Code"; Code[20])
        {
        }
        field(3; "Message Type"; Option)
        {
            OptionCaption = ' ,Student,Staff,External';
            OptionMembers = " ",Student,Staff,External;
        }
        field(4; Type; Option)
        {
            OptionCaption = ' ,SMS,EMAIL';
            OptionMembers = " ",SMS,EMAIL;
        }
        field(5; "Message Body"; Text[250])
        {
        }
        field(6; Subject; Text[50])
        {
        }
        field(7; Status; Option)
        {
            OptionCaption = ' ,Send,Failed,Pending';
            OptionMembers = " ",Send,Failed,Pending;
        }
        field(8; "Account No."; Code[50])
        {
        }
        field(9; "Phone Number"; Code[100])
        {
        }
        field(10; "Date Send"; Date)
        {
        }
        field(11; "Time Send"; Time)
        {
        }
    }

    keys
    {
        key(Key1; ID)
        {
        }
    }

    fieldgroups
    {
    }
}

