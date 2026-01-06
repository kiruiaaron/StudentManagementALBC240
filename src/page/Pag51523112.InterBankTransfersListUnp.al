

page 51523112 "InterBank Transfers List - Unp"
{
    CardPageID = "Bank & Cash Transfer Reques UP";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "InterBank Transfers";
    SourceTableView = WHERE(Posted = CONST(false),
                            Status = FILTER(<> Cancelled));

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

