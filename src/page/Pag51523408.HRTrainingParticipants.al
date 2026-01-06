
page 51523408 "HR Training Participants"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HR Training Participants";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Training Code";Rec."Training Code")
                {
                }
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field(Objectives; Rec.Objectives)
                {
                }
            }
        }
    }

    actions
    {
    }
}

