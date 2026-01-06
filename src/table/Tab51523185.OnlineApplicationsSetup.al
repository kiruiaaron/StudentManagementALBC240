

table 51523185 "Online Applications Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Editable = false;
        }
        field(2; "Server Windows Path"; Text[250])
        {
            Editable = false;
        }
        field(3; "Last Application Number"; Integer)
        {
            Editable = false;
        }
        field(4; "Application Number Prefix"; Code[10])
        {
            Editable = false;
        }
        field(5; "Application Number Separator"; Code[1])
        {
            Editable = false;
        }
        field(6; "Application Number Figures"; Integer)
        {
            Editable = false;
        }
        field(7; "Last Student Number"; Integer)
        {
            Editable = false;
        }
        field(8; Advert1; Text[250])
        {
        }
        field(9; Advert2; Text[250])
        {
        }
        field(10; Advert3; Text[250])
        {
        }
        field(11; "Transcript Disclaimer"; Text[250])
        {
        }
        field(12; "Lock Exam Results"; Boolean)
        {
        }
        field(13; "Lock Assigning Of Results"; Boolean)
        {
        }
        field(14; "Lock Assigning Of Attendance"; Boolean)
        {
        }
        field(15; "Attendance Results Below 2/3"; Text[30])
        {
        }
        field(16; "Attendance Results Above 2/3"; Text[30])
        {
        }
        field(17; "Project Lecturer"; Boolean)
        {
            TableRelation = "HR Employee"."No." WHERE(Lecturer = CONST(true));
        }
        field(50000; "Last leave number"; Integer)
        {
        }
        field(50001; "Lock Assigning Of Class List"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

