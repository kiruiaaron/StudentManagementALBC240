
page 51523107 "Exam Category"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Exam Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Block Results Entry"; Rec."Block Results Entry")
                {
                }
                field("Block Results Viewing"; Rec."Block Results Viewing")
                {
                }
            }
        }
    }

    actions
    {
    }
}

