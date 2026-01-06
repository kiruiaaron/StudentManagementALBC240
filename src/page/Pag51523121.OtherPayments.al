

page 51523121 "Other Payments"
{
    CardPageID = "Cash Payment Header";
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payments Header";
  /*   SourceTableView = WHERE(Posted = CONST(false),
                            "Payment Type" = CONST("Petty Cash"),
                            Status = FILTER(<> 5)); *///TODO

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field(Payee; Rec.Payee)
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field(Cashier; Rec.Cashier)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Total Payment Amount"; Rec."Total Payment Amount")
                {
                }
                field("Paying Bank Account"; Rec."Paying Bank Account")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Payment Type"; Rec."Payment Type")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

