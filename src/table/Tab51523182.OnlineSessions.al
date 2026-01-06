

table 51523182 "Online Sessions"
{

    fields
    {
        field(1;"Student No";Code[100])
        {
            Editable = false;
            TableRelation = Customer."No.";
        }
        field(2;"Session ID";Text[140])
        {
            Editable = false;
        }
        field(3;"Login Time";DateTime)
        {
            Editable = false;
        }
        field(4;"Logout Time";DateTime)
        {
            Editable = false;
        }
        field(50000;"Logged Out";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Session ID")
        {
        }
        key(Key2;"Student No")
        {
        }
        key(Key3;"Login Time")
        {
        }
    }

    fieldgroups
    {
    }
}

