page 51523356 "Training Template"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Training Evaluation Template";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
            }
        }
    }

    actions
    {
    }
}

