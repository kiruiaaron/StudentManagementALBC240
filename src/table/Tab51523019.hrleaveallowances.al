

table 51523019 "hr leave allowances"
{

    fields
    {
        field(1;"Employee No.";Code[10])
        {
        }
        field(2;Amount;Decimal)
        {
        }
        field(3;"Year paid";Integer)
        {
        }
        field(4;status;Boolean)
        {
            Description = 'paid, rejected';
        }
        field(5;Comments;Text[250])
        {
        }
        field(6;"Leave No";Code[20])
        {
            //TableRelation = Table39003941.Field2;
        }
        field(7;"Leave Application Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Employee No.","Leave No")
        {
        }
    }

    fieldgroups
    {
    }
}

