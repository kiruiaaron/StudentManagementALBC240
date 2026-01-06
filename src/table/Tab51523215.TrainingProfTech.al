

table 51523215 "Training Prof_Tech"
{

    fields
    {
        field(1;"Code";Code[30])
        {
            TableRelation = "Training Assessment Needs";
        }
        field(2;"Line No";Integer)
        {
        }
        field(3;Qualification;Text[250])
        {
        }
        field(4;Instiution;Text[150])
        {
        }
        field(5;"Start Date";Date)
        {
        }
        field(6;"End Date";Date)
        {
        }
        field(7;"Are you properly deployed";Boolean)
        {
        }
        field(8;Explain;Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"Code","Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

