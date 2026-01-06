

page 51523116 "InterBank Transfers List - Can"
{
    CardPageID = "Cancelled Interbank Transfers";
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "InterBank Transfers";
    SourceTableView = WHERE(Status = CONST(Cancelled));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Source Transfer Type"; Rec."Source Transfer Type")
                {
                }
                field("Paying  Bank Account Name"; Rec."Paying  Bank Account Name")
                {
                }
                field("Receiving Transfer Type"; Rec."Receiving Transfer Type")
                {
                }
                field("Receiving Bank Account Name"; Rec."Receiving Bank Account Name")
                {
                }
                field("Currency Code Destination"; Rec."Currency Code Destination")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Cancelled By"; Rec."Cancelled By")
                {
                }
                field("Time Cancelled"; Rec."Time Cancelled")
                {
                }
                field("Date Cancelled"; Rec."Date Cancelled")
                {
                }
            }
        }
    }

    actions
    {
    }
}

