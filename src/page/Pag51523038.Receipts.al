page 51523038 Receipts
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Worksheet;
    SourceTable = Receipt;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = true;
                field("Receipt No."; Rec."Receipt No.")
                {
                    Editable = false;
                }
                field("Bank Slip/Cheque No"; Rec."Bank Slip/Cheque No")
                {
                }
                field(Reversed; Rec.Reversed)
                {
                    Editable = true;
                }
                field(Date; Rec.Date)
                {
                    Editable = false;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Editable = false;
                }
                field("Payment By"; Rec."Payment By")
                {
                    Editable = false;
                }
                field("Reg ID"; Rec."Reg ID")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Preview)
            {
                Caption = 'Preview';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.TESTFIELD(Reversed, FALSE);
                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts."Receipt No.", Rec."Receipt No.");
                    IF Receipts.FIND('-') THEN
                        //REPORT.RUN(39005949,TRUE,FALSE,Receipts);
                        REPORT.RUN(51523082, TRUE, FALSE, Receipts);
                end;
            }
            action(Preview_Receipt2)
            {
                Caption = 'Preview_Receipt2';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.TESTFIELD(Reversed, FALSE);
                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts."Receipt No.", Rec."Receipt No.");
                    IF Receipts.FIND('-') THEN
                        REPORT.RUN(51523083, TRUE, FALSE, Receipts);
                end;
            }
        }
    }

    var
        Receip: Record Receipt;
        Receipts: Record Receipt;
}

