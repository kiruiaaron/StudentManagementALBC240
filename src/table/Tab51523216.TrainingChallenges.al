

table 51523216 "Training Challenges"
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
        field(3;"Type of Problem";Text[100])
        {
        }
        field(4;"Course of Problem";Text[100])
        {
        }
        field(5;"Proposed Solution";Text[150])
        {
        }
        field(6;"Courses which can improve work";Text[150])
        {
        }
        field(7;"Is there a criteria for select";Boolean)
        {
        }
        field(8;"Criteria Objective";Boolean)
        {
        }
        field(9;"Criteria Suggestions";Text[150])
        {
        }
        field(10;"Suggest how to improve trainin";Text[150])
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

