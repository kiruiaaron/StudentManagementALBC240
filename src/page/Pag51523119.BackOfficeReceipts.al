

page 51523119 "Back Office Receipts"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Receipts;
    SourceTableView = WHERE(Posted = CONST(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    Editable = false;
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
            action(Post)
            {
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    IF Rec.Posted THEN
                        ERROR('The transaction has already been posted.');

                    Rec.TESTFIELD("Pay Mode");

                    IF Rec."Transaction Name" = '' THEN
                        ERROR('Please enter the transaction description under transaction name.');

                    IF Rec.Amount = 0 THEN
                        ERROR('Please enter amount.');

                    IF REC.Amount < 0 THEN
                        ERROR('Amount cannot be less than zero.');

                    /*
                    CashierLinks.RESET;
                    CashierLinks.SETRANGE(CashierLinks.UserID,USERID);
                    IF CashierLinks.FIND('-') THEN BEGIN
                    END
                    ELSE BEGIN
                    ERROR('Please link the user/cashier to a collection account before proceeding.');
                    END;
                    */

                    // DELETE ANY LINE ITEM THAT MAY BE PRESENT
                    GenJnlLine.RESET;
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", 'PURCHASES');
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", Rec.No);
                    GenJnlLine.DELETEALL;

                    IF DefaultBatch.GET('PURCHASES', Rec.No) THEN
                        DefaultBatch.DELETE;

                    DefaultBatch.RESET;
                    DefaultBatch."Journal Template Name" := 'PURCHASES';
                    DefaultBatch.Name := Rec.No;
                    DefaultBatch.INSERT;

                    GenJnlLine.INIT;
                    GenJnlLine."Journal Template Name" := 'PURCHASES';
                    GenJnlLine."Journal Batch Name" := Rec.No;
                    GenJnlLine."Line No." := 10000;
                    GenJnlLine."Account Type" := Rec."Account Type";
                    GenJnlLine."Account No." := Rec."Account No.";
                    GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                    GenJnlLine."Posting Date" := Rec.Date;
                    GenJnlLine."Document No." := Rec.No;
                    GenJnlLine."External Document No." := Rec."Cheque No";
                    GenJnlLine.Amount := -Rec.Amount;
                    GenJnlLine.VALIDATE(GenJnlLine.Amount);
                    GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"Bank Account";
                    //GenJnlLine."Bal. Account No.":=CashierLinks."Bank Account No";
                    IF Rec."Bank Code" = '' THEN
                        ERROR('Select the Bank Code');
                    GenJnlLine."Bal. Account No." := Rec."Bank Code";

                    GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
                    GenJnlLine.Description := Rec."Received From";
                    GenJnlLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
                    IF GenJnlLine.Amount <> 0 THEN
                        GenJnlLine.INSERT;

                    //BKK

                    GrnLine.RESET;
                    GrnLine.SETRANGE("Journal Template Name", 'General');
                    GrnLine.SETRANGE("Journal Batch Name", 'QUEU');
                    IF GrnLine.FIND('+') THEN
                        LineNo := GrnLine."Line No.";

                    GenJnlLine.RESET;
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", 'PURCHASES');
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", Rec.No);
                    IF GenJnlLine.FIND('-') THEN BEGIN
                        REPEAT
                            LineNo := LineNo + 1;
                            GrnLine.INIT;
                            GrnLine."Journal Template Name" := 'General';
                            GrnLine."Journal Batch Name" := 'QUEU';
                            GrnLine."Line No." := LineNo;
                            GrnLine."Account Type" := GenJnlLine."Account Type";
                            GrnLine."Account No." := GenJnlLine."Account No.";
                            GrnLine."Posting Date" := GenJnlLine."Posting Date";
                            GrnLine."Document Type" := GenJnlLine."Document Type";
                            GrnLine."Document No." := GenJnlLine."Document No.";
                            GrnLine.Description := GenJnlLine.Description;
                            GrnLine."VAT %" := GenJnlLine."VAT %";
                            GrnLine."Bal. Account No." := GenJnlLine."Bal. Account No.";
                            GrnLine."Currency Code" := GenJnlLine."Currency Code";
                            GrnLine.Amount := GenJnlLine.Amount;
                            GrnLine."Debit Amount" := GenJnlLine."Debit Amount";
                            GrnLine."Credit Amount" := GenJnlLine."Credit Amount";
                            GrnLine."Shortcut Dimension 1 Code" := GenJnlLine."Shortcut Dimension 1 Code";
                            GrnLine."Shortcut Dimension 2 Code" := GenJnlLine."Shortcut Dimension 2 Code";
                            GrnLine."Applies-to Doc. Type" := GenJnlLine."Applies-to Doc. Type";
                            GrnLine."Applies-to Doc. No." := GenJnlLine."Applies-to Doc. No.";
                            GrnLine."Bal. Account Type" := GenJnlLine."Bal. Account Type";
                            // GrnLine."Reg. ID" := GenJnlLine."Reg. ID";
                            // GrnLine."Payment Mode" := GenJnlLine."Payment Mode";
                            // GrnLine."Charge Code" := GenJnlLine."Charge Code";
                            // GrnLine."Recovery Priority" := GenJnlLine."Recovery Priority";
                            // GrnLine."Journal UserID" := GenJnlLine."Journal UserID";//TODO
                            GrnLine.INSERT(TRUE);
                            //Replication
                            TableNo := 81;
                        //TODO Custom_Log.Insert_Rec(TableNo, 'Journal Template Name=GENERAL,"Journal Batch Name"=QUEU,Line No.=' + FORMAT(LineNo), 'INS');

                        UNTIL GenJnlLine.NEXT = 0;
                    END;

                    GenJnlLine.RESET;
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", 'PURCHASES');
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", Rec.No);
                    CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnlLine);

                    GenJnlLine.RESET;
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", 'PURCHASES');
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", Rec.No);
                    IF GenJnlLine.FIND('-') THEN
                        EXIT;

                    Rec.RESET;
                    Receiptrec.SETRANGE(Receiptrec.No, Rec.No);
                    REPORT.RUN(51523000, TRUE, TRUE, Receiptrec);
                    //changed 50001 to 51523000 ken nganga
                    Rec.RESET;

                    Rec.Posted := TRUE;
                    Rec."Date Posted" := WORKDATE;
                    Rec."Time Posted" := TIME;
                    Rec."Posted By" := USERID;
                    Rec.MODIFY;

                end;
            }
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

                    IF Receipts.Posted = FALSE THEN
                        ERROR('Post the receipt before printing.');
                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts.No, Rec.No);
                    IF Receipts.FIND('-') THEN
                        REPORT.RUN(51523001, TRUE, TRUE, Receipts);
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
                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts.No, Rec.No);
                    IF Receipts.FIND('-') THEN
                        REPORT.RUN(51523000, TRUE, TRUE, Receipts);
                    Rec.RESET;
                end;
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin

        Rec."Reciept Type" := Rec."Reciept Type"::"Back Office";
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Reciept Type" := Rec."Reciept Type"::"Back Office";
    end;

    var
        Receipts: Record Receipts;
        GenJnlLine: Record "Gen. Journal Line";
        DefaultBatch: Record 232;
        RecPayTypes: Record "Receipts and Payment Types.";
        Receiptrec: Record Receipts;
        GrnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
}

