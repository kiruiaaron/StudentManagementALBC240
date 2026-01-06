

page 51523141 "Posted imprest list"
{
    CardPageID = "Posted Imprest Requisitions UP";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Imprest Header";
    SourceTableView = WHERE(Posted = CONST(true));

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
                field("Date Posted"; Rec."Date Posted")
                {
                }
                field("Time Posted"; Rec."Time Posted")
                {
                }
                field("Posted By"; Rec."Posted By")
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
                field("Function Name"; Rec."Function Name")
                {
                }
                field("Budget Center Name"; Rec."Budget Center Name")
                {
                }
                field("Bank Name"; Rec."Bank Name")
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field(Select; Rec.Select)
                {
                }
                field("Total VAT Amount"; Rec."Total VAT Amount")
                {
                }
                field("Total Witholding Tax Amount"; Rec."Total Witholding Tax Amount")
                {
                }
                field("Total Net Amount"; Rec."Total Net Amount")
                {
                }
                field("Current Status"; Rec."Current Status")
                {
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                }
                field("Payment Release Date"; Rec."Payment Release Date")
                {
                }
                field("No. Printed"; Rec."No. Printed")
                {
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                }
                field("Exchange Rate"; Rec."Exchange Rate")
                {
                }
                field("Currency Reciprical"; Rec."Currency Reciprical")
                {
                }
                field("Current Source A/C Bal."; Rec."Current Source A/C Bal.")
                {
                }
                field("Cancellation Remarks"; Rec."Cancellation Remarks")
                {
                }
                field("Register Number"; Rec."Register Number")
                {
                }
                field("From Entry No."; Rec."From Entry No.")
                {
                }
                field("To Entry No."; Rec."To Entry No.")
                {
                }
                field("Invoice Currency Code"; Rec."Invoice Currency Code")
                {
                }
                field("Total Net Amount LCY"; Rec."Total Net Amount LCY")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field(Dim4; Rec.Dim4)
                {
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                }
                field("Account Type"; Rec."Account Type")
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field("Surrender Status"; Rec."Surrender Status")
                {
                }
                field(Purpose; Rec.Purpose)
                {
                }
                field("Payment Voucher No"; Rec."Payment Voucher No")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Print Accounting Request")
                {
                    Image = PrintAttachment;

                    trigger OnAction()
                    begin

                        Rec.RESET;
                        Rec.SETFILTER("No.", Rec."No.");
                        REPORT.RUN(39005673, TRUE, TRUE, Rec);
                        Rec.RESET;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        //todo SETRANGE("No of Approvals",USERID);
    end;
}

