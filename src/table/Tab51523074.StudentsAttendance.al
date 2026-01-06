

table 51523074 "Students Attendance"
{

    fields
    {
        field(1;Programme;Code[20])
        {
        }
        field(2;Semester;Code[20])
        {
        }
        field(3;Unit;Code[20])
        {
        }
        field(4;Week;Integer)
        {
        }
        field(5;Day;Integer)
        {
        }
        field(6;"Student No.";Code[20])
        {
        }
        field(7;"Reg. Transaction ID";Code[20])
        {
        }
        field(8;Attendance;Decimal)
        {
        }
        field(9;Date;Date)
        {
        }
    }

    keys
    {
        key(Key1;Programme,Semester,Unit,Week,Day,"Student No.")
        {
        }
    }

    fieldgroups
    {
    }
}

