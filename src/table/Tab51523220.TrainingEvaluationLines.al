

table 51523220 "Training Evaluation Lines"
{

    fields
    {
        field(1;"Evaluation No";Code[20])
        {
            TableRelation = "Training Evaluation";
        }
        field(2;"Line No";Integer)
        {
        }
        field(3;Question;Text[250])
        {
        }
        field(4;Selection;Option)
        {
            OptionCaption = ' ,Strongly Agree,Agree,Neutral,Disagree,Strongly Disagree';
            OptionMembers = " ","Strongly Agree",Agree,Neutral,Disagree,"Strongly Disagree";
        }
        field(5;Bold;Boolean)
        {
        }
        field(6;"Answer Type";Option)
        {
            OptionMembers = " ",Selection,Narrative;
        }
        field(7;Narrative;Text[250])
        {
        }
        field(8;"Effectivness Rating";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Evaluation No","Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

