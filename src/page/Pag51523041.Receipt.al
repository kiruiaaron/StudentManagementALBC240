page 51523041 Receipt
{
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Receipt;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                }
                field("Receipt No."; Rec."Receipt No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                }
                field("Bank Slip/Cheque No"; Rec."Bank Slip/Cheque No")
                {
                    Caption = 'Reference No.';
                }
                field("Amount Applied"; Rec."Amount Applied")
                {
                }
                field("Un Posted"; Rec."Un Posted")
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field(Reversed; Rec.Reversed)
                {
                }
                field("Auto Receipt"; Rec."Auto Receipt")
                {
                }
                field("Auto  Receipt Date"; Rec."Auto  Receipt Date")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Print Receipt")
                {
                    Image = ReceivableBill;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Receipts.RESET;
                        Receipts.SETRANGE(Receipts."Receipt No.", Rec."Receipt No.");
                        IF Receipts.FIND('-') THEN
                            REPORT.RUN(51523082, TRUE, FALSE, Receipts);
                    end;
                }
            }
            action(Print_Receipt2)
            {
                Caption = 'Print_Receipt2';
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
        Receipts: Record Receipt;
}

