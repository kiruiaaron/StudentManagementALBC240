page 51523409 "HR Training Cost"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HR Training Cost";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Training Id";Rec."Training Id")
                {
                }
                field("Training Cost Item";Rec."Training Cost Item")
                {
                }
                field(Cost;Rec.Cost)
                {
                }
            }
        }
    }

    actions
    {
    }
}

