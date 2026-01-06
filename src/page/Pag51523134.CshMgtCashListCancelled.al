
page 51523134 "CshMgt Cash List - Cancelled"
{
    CardPageID = "Cash Payment Header";
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payments Header";
  /*   SourceTableView = WHERE("Payment Type"=CONST("Petty Cash"),
                            Status=CONST(5));//todo
 */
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

