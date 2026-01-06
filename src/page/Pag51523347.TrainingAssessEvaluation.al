page 51523347 "Training Assess Evaluation"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Training Ass Evaluation";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Line No"; Rec."Line No")
                {
                }
                field(Question; Rec.Question)
                {
                }
                field(Bold; Rec.Bold)
                {
                }
                field("Answer Type";Rec."Answer Type")
                {
                }
                field("Answer Option";Rec."Answer Option")
                {
                }
                field("Answer Description";Rec."Answer Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

