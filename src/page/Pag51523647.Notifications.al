

page 51523647 Notifications
{
    CardPageID = "Notification Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Notification;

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
                field(Subject; Rec.Subject)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Lnks; Links)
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

