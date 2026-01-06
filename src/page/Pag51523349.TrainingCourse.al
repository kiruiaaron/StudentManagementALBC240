page 51523349 "Training Course"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Training Challenges";

    layout
    {
        area(content)
        {
            field("Criteria Objective";Rec."Criteria Objective")
            {
                Caption = 'Have you attended any courses in the last 2 years';
            }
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
                field("Courses which can improve work";Rec."Courses which can improve work")
                {
                }
                field("Is there a criteria for select";Rec."Is there a criteria for select")
                {
                }
            }
            field("Suggest how to improve trainin";Rec."Suggest how to improve trainin")
            {
            }
            field("Criteria Suggestions";Rec."Criteria Suggestions")
            {
                MultiLine = true;
            }
        }
    }

    actions
    {
    }
}

