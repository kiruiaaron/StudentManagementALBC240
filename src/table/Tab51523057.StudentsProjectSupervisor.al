

table 51523057 "Students Project Supervisor"
{

    fields
    {
        field(1; "Student No"; Code[20])
        {
        }
        field(2; Name; Text[100])
        {
        }
        field(3; "Unit Code"; Code[20])
        {
        }
        field(4; "Supervisor No"; Code[20])
        {
            TableRelation = "HR Employee"."No.";
        }
        field(5; "Supervisor Name"; Text[100])
        {
        }
        field(6; Programme; Code[20])
        {
        }
        field(7; Stage; Code[20])
        {
        }
        field(8; Semester; Code[20])
        {
        }
        field(9; RegID; Code[20])
        {
        }
        field(10; "Date Registered"; Date)
        {
        }
    }

    keys
    {
        key(Key1; "Student No", "Unit Code", "Supervisor No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HR: Record "HR Employee";
        Names: Text;
}

