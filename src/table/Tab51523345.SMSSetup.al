
table 51523345 "SMS Setup"
{

    fields
    {
        field(1; Primary; Code[10])
        {
        }
        field(2; Name; Code[20])
        {
            NotBlank = false;
        }
        field(3; URL; Text[250])
        {
        }
        field(4; "Message Parameter"; Text[100])
        {
            NotBlank = true;
        }
        field(5; "Phone Parameter"; Text[100])
        {
            NotBlank = true;
        }
        field(6; Status; Option)
        {
            OptionMembers = " ",Active,Inactive;
        }
        field(7; "Phone Prefix"; Text[10])
        {
        }
        field(8; "Client ID"; Integer)
        {
        }
        field(9; Username; Text[30])
        {
        }
        field(10; Password; Text[30])
        {
        }
        field(11; "Short Code"; Integer)
        {
        }
    }

    keys
    {
        key(Key1; Primary)
        {
        }
    }

    fieldgroups
    {
    }
}

