

page 51523120 "Back Office Receipts-Posted"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Receipts;
    SourceTableView = WHERE(Posted = CONST(true));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(No; Rec.No)
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                }
                field(Grouping; Rec.Grouping)
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                }
                field("Received From"; Rec."Received From")
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Cheque Type"; Rec."Cheque Type")
                {
                }
                field("Cheque No"; Rec."Cheque No")
                {
                }
                field("Cheque Date"; Rec."Cheque Date")
                {
                }
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Branch Code"; Rec."Branch Code")
                {
                }
                field("Account Type"; Rec."Account Type")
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
                field("Document No."; Rec."Document No.")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Print)
            {
                Caption = 'Print';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    /*TESTFIELD(Reversed,FALSE);
                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts."Receipt No.","Receipt No.");
                    IF Receipts.FIND('-') THEN
                    //REPORT.RUN(39005949,TRUE,FALSE,Receipts);
                    REPORT.RUN(67004,TRUE,FALSE,Receipts);*/

                    IF Rec.Posted = FALSE THEN
                        ERROR('Post the receipt before printing.');
                    Rec.RESET;
                    Rec.SETFILTER(No, Rec.No);
                    REPORT.RUN(51523001, TRUE, TRUE, Rec);
                    Rec.RESET;

                end;
            }
            action("Direct Printing")
            {
                Caption = 'Direct Printing';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin

                    IF Rec.Posted = FALSE THEN
                        ERROR('Post the receipt before printing.');
                    Rec.RESET;
                    Rec.SETFILTER(No, Rec.No);
                    REPORT.RUN(51523000, FALSE, TRUE, Rec);
                    Rec.RESET;
                end;
            }
        }
    }
}

