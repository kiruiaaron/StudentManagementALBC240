
page 51523646 "SMS Setups"
{
    CardPageID = "SMS Setup";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "SMS Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Primary; Rec.Primary)
                {
                }
                field("Phone Parameter"; Rec."Phone Parameter")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

