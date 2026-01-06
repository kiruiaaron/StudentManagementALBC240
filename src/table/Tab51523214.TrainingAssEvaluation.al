

table 51523214 "Training Ass Evaluation"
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
        field(3;Question;Text[250])
        {
        }
        field(4;Bold;Boolean)
        {
        }
        field(5;"Answer Type";Option)
        {
            OptionMembers = " ",Selection,Narrative;
        }
        field(6;"Answer Option";Option)
        {
            OptionCaption = ' ,true,No';
            OptionMembers = " ",Yes,No;
        }
        field(7;"Answer Description";Text[250])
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

