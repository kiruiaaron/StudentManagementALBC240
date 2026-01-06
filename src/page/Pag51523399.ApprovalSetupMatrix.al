page 51523399 "Approval Setup Matrix"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Approval Setup Matrix";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Department Code"; Rec."Department Code")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field(Email; Rec.Email)
                {
                }
            }
        }
    }

    actions
    {
    }
}

