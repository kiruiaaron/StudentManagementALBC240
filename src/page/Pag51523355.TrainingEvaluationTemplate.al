page 51523355 "Training Evaluation Template"
{
    PageType = ListPart;
    SourceTable = "Training Evaluation Template";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Question; Rec.Question)
                {
                }
                field(Bold; Rec.Bold)
                {
                }
                field("Answer Type"; Rec."Answer Type")
                {
                }
            }
        }
    }

    actions
    {
    }
}

