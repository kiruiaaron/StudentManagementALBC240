

page 51523084 "Programme Entry Subjects1"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Programme Entry Subjects";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Subject; Rec.Subject)
                {
                }
                field("Minimum Grade"; Rec."Minimum Grade")
                {
                }
                field("Minimum Points"; Rec."Minimum Points")
                {
                }
            }
        }
    }

    actions
    {
    }
}

