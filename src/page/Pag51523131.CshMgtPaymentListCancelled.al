

page 51523131 "CshMgt Payment List- Cancelled"
{
    CardPageID = "Cancelled Payment Vouchers";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payments Header";
    /* SourceTableView = WHERE("Payment Type"=CONST(Normal),
                            Status=FILTER(5)); *///todo

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Cashier; Rec.Cashier)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Payee; Rec.Payee)
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Total Payment Amount"; Rec."Total Payment Amount")
                {
                }
                field("Current Status"; Rec."Current Status")
                {
                }
            }
        }
    }

    actions
    {
    }
}

