

page 51523266 "Petty Cash Details UP"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Imprest Details-User";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                }
                field("Account No:"; Rec."Account No:")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Imprest Holder"; Rec."Imprest Holder")
                {
                }
                field("Due Date"; Rec."Due Date")
                {
                }
                field("Date Issued"; Rec."Date Issued")
                {
                }
            }
        }
    }

    actions
    {
    }
}

