page 51523350 "Training Challenges"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Training Challenges";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Type of Problem";Rec."Type of Problem")
                {
                }
                field("Course of Problem";Rec."Course of Problem")
                {
                }
                field("Proposed Solution";Rec."Proposed Solution")
                {
                }
            }
            field("Courses which can improve work";Rec."Courses which can improve work")
            {
            }
            field("Is there a criteria for select";Rec."Is there a criteria for select")
            {
            }
            field("Criteria Objective";Rec."Criteria Objective")
            {
            }
            field("Criteria Suggestions";Rec."Criteria Suggestions")
            {
            }
            field("Suggest how to improve trainin";Rec."Suggest how to improve trainin")
            {
            }
        }
    }

    actions
    {
    }
}

