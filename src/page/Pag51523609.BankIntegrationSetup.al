

page 51523609 "Bank Integration Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Bank Integration Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(BankCode; Rec.BankCode)
                {
                }
                field("Bank Name"; Rec."Bank Name")
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Created By"; Rec."Created By")
                {
                }
                field("Created Date"; Rec."Created Date")
                {
                }
                field(ConnectionID; Rec.ConnectionID)
                {
                }
                field(ConnectionPassword; Rec.ConnectionPassword)
                {
                }
            }
        }
    }

    actions
    {
    }
}

