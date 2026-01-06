
page 51523014 "Posted App Receipt Header"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Application Receipt";
    SourceTableView = WHERE(Posted = CONST(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Receipt No."; Rec."Receipt No.")
                {
                    Editable = false;
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    Editable = false;
                }
                field(Application; Rec.Application)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                }
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                }
                field("Payment Document No."; Rec."Payment Document No.")
                {
                }
                field("Payment Document Date"; Rec."Payment Document Date")
                {
                }
                field("Converted to Application"; Rec."Converted to Application")
                {
                }
                field(Posted; Rec.Posted)
                {
                    Editable = false;
                }
                field("Total Charges"; Rec."Total Charges")
                {
                    Editable = false;
                }
                field("Campus Code"; Rec."Campus Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Exist in GL"; Rec."Exist in GL")
                {
                    Editable = false;
                }
                field("Posted By"; Rec."Posted By")
                {
                    Editable = false;
                }
                field("GL User"; Rec."GL User")
                {
                    Editable = false;
                }
            }
            part("Application Receipt Lines"; "Application Receipt Lines1")
            {
                Caption = 'Application Receipt Lines';
                SubPageLink = "No." = FIELD("Receipt No.");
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
                action(ProcessApp)
                {
                    Caption = 'Post Receipt';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                        ReceiptNo := Rec."Receipt No.";
                        IF Rec.Posted = TRUE THEN
                            ERROR('The document %1 has already been posted', Rec.Application);
                        "Test Mandator Fields";
                        "Delete Journal Lines";
                        "Create GL Entries"();
                        //   "Create Bank Entry"
                        // ELSE
                        //  ERROR('This Receipt can not be posted');
                        "Delete Journal Lines";
                        "Update Application Form"();
                    end;
                }
                action("&Print Receipt")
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
                            REPORT.RUN(50090, TRUE, FALSE, Receipts);
                    end;
                }
            }
        }
    }

    var
        App: Text[50];
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        Receipts: Record "Application Receipt";
        AppRecs: Record "Application Receipt";
        "Total Amount": Decimal;
        Successful: Boolean;
        Successful2: Boolean;
        GenJnl: Record "Gen. Journal Line";
        Line: Integer;
        Charges: Record Charge;
        GenJnlPost: Record "Gen. Journal Line";
        //GLPosting: Codeunit 12;
        AHeader: Record "Application Receipt";
        ALines: Record "Application Receipt Lines";
        GLInserted: Boolean;
        GLPosted: Boolean;
        NoSeries: Record 309;
        LastRecpt: Code[20];
        "App Rec": Record "Application Form Header";
        ReceiptNo: Code[20];
        LastEntry: Integer;
        BankLedger: Record "Bank Account Ledger Entry";
        GrnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;

    procedure "Test Mandator Fields"()
    begin
        //TEST MANDATORY FIELDS
        IF CONFIRM('Are you sure you want to post this application receipt, Proceed?', FALSE) = TRUE THEN BEGIN
            AHeader.RESET;
            AHeader.SETRANGE(AHeader."Receipt No.", Rec."Receipt No.");

            AHeader.SETRANGE(AHeader.Posted, FALSE);
            IF AHeader.FIND('-') THEN BEGIN
                AHeader.TESTFIELD(AHeader."Journal Template Name");
                AHeader.TESTFIELD(AHeader."Jounal Batch Name");
                AHeader.TESTFIELD(AHeader."Receipt Date");
                AHeader.TESTFIELD(AHeader.Application);
                AHeader.TESTFIELD(AHeader.Campus);
                AHeader.TESTFIELD(AHeader."Payment Mode");
                AHeader.TESTFIELD(AHeader."Bank Code");
                AHeader.TESTFIELD(AHeader."Applicant Name");
                AHeader.TESTFIELD(AHeader."Payment Document Date");
                AHeader.TESTFIELD(AHeader."Department Code");
                AHeader.TESTFIELD(AHeader."Campus Code");

            END;

            ALines.RESET;
            ALines.SETRANGE(ALines."No.", Rec."Receipt No.");
            ALines.SETRANGE(ALines.Apply, TRUE);
            ALines.SETRANGE(ALines.Posted, FALSE);
            IF ALines.FIND('-') THEN BEGIN
                REPEAT
                    IF ALines.Amount = 0 THEN ERROR('The charge item %1 can not have a value of zero', ALines."Charge ID");
                    // ALines.TESTFIELD(ALines.Application);
                    ALines.TESTFIELD(ALines."Charge ID");
                    ALines.TESTFIELD(ALines.Description);
                UNTIL ALines.NEXT = 0;
                //EXIT(TRUE);
            END
            ELSE
                ERROR('Please choose which charges are being receipted');
            //EXIT(FALSE);
            //END TEST MANDATORY
        END;
    end;

    procedure "Create GL Entries"()
    begin
        Line := Line + 1000;
        AHeader.RESET;
        AHeader.SETRANGE(AHeader."Receipt No.", Rec."Receipt No.");
        AHeader.SETRANGE(AHeader.Posted, FALSE);
        IF AHeader.FIND('-') THEN BEGIN
            ALines.RESET;
            ALines.SETRANGE(ALines."No.", Rec."Receipt No.");
            ALines.SETRANGE(ALines.Apply, TRUE);
            ALines.SETRANGE(ALines.Posted, FALSE);
            IF ALines.FIND('-') THEN BEGIN
                REPEAT
                    IF Line <> 0 THEN BEGIN
                        GenJnl."Journal Template Name" := AHeader."Journal Template Name";
                        GenJnl.VALIDATE(GenJnl."Journal Template Name");
                        GenJnl."Journal Batch Name" := AHeader."Jounal Batch Name";
                        GenJnl.VALIDATE(GenJnl."Journal Batch Name");
                        GenJnl."Line No." := Line;
                        GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                        Charges.RESET;
                        IF Charges.GET(ALines."Charge ID") THEN BEGIN
                            GenJnl."Account No." := Charges."G/L Account";
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.Amount := 0;
                            GenJnl.Amount := ABS(ALines.Amount);
                            GenJnl.Amount := -GenJnl.Amount;
                            GenJnl.VALIDATE(GenJnl.Amount);
                        END ELSE
                            ERROR('The Charge %1 does not have a G/L Account code', Charges.Code);
                        GenJnl.VALIDATE(GenJnl."Account No.");
                        GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"Bank Account";
                        GenJnl."Bal. Account No." := AHeader."Bank Code";
                        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                        GenJnl."Posting Date" := TODAY;
                        GenJnl."Document No." := Rec."Receipt No.";
                        GenJnl.VALIDATE(GenJnl."Document No.");
                        GenJnl.Description := Charges.Description + ' - ' + AHeader.Application;
                        GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                        GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                        GenJnl."External Document No." := AHeader."Payment Document No.";
                        GenJnl."Document Date" := AHeader."Payment Document Date";
                        //TODOGenJnl."Payment Mode" := AHeader."Payment Mode";
                        GenJnl."Shortcut Dimension 1 Code" := AHeader."Campus Code";
                        //TODOGenJnl."Department Code" := AHeader."Department Code";
                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                        //TODOGenJnl.VALIDATE(GenJnl."Department Code");
                        GenJnl.INSERT();
                        IF GenJnl.INSERT THEN
                            GLInserted := TRUE
                        ELSE
                            GLInserted := FALSE;
                        Line := Line + 1000;
                    END;
                UNTIL ALines.NEXT = 0;
            END;
        END;
        "Post Journal Lines"();
    end;

    procedure "Create Bank Entry"(): Boolean
    begin
        /*
        IF Line <> 0 THEN BEGIN
         Line := Line + 1000;
         GenJnl.INIT;
         GenJnl."Journal Template Name" := AHeader."Journal Template Name";
         GenJnl.VALIDATE(GenJnl."Journal Template Name");
         GenJnl."Journal Batch Name" := AHeader."Jounal Batch Name";
         GenJnl.VALIDATE(GenJnl."Journal Batch Name");
         GenJnl."Line No." := Line;
         GenJnl."Account Type" := GenJnl."Account Type"::"Bank Account";
         GenJnl."Account No." := AHeader."Bank Code";
         GenJnl.VALIDATE(GenJnl."Account No.");
         GenJnl."Posting Date" := TODAY;
         GenJnl."Document No." := AHeader.Application;
         GenJnl.VALIDATE(GenJnl."Document No.");
         GenJnl.Description := 'Receipt for Application - ' + AHeader.Application;
         AHeader.CALCFIELDS(AHeader."Total Charges");
         GenJnl.Amount := ABS(AHeader."Total Charges");
         GenJnl.VALIDATE(GenJnl.Amount);
         GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
         GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
         GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
         GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
         GenJnl."External Document No." := AHeader."Payment Document No.";
         GenJnl."Document Date" := AHeader."Payment Document Date";
         GenJnl."Payment Mode" := AHeader."Payment Mode";
         GenJnl.INSERT;
         //end bank to balance
         "Post Journal Lines"
        END;
         */

    end;

    procedure "Create Receipt"()
    begin
        Successful := FALSE;
        //CREATE RECEIPT HEADER
        AHeader.RESET;
        AHeader.SETRANGE(AHeader."Receipt No.", Rec."Receipt No.");
        //rono-15/07/09
        IF AHeader.FIND('-') THEN BEGIN
            AHeader.CALCFIELDS(AHeader."Total Charges");
            Receipt.INIT;
            Receipt."Receipt No." := Rec."Receipt No."; //changed from taking table no series
                                                        //Receipt.VALIDATE(Receipt."Receipt No.");
            Receipt."Student No." := AHeader.Application;
            Receipt."Student Name" := AHeader."Applicant Name";
            Receipt.Date := TODAY;
            Receipt."Payment Mode" := AHeader."Payment Mode";
            Receipt.Amount := AHeader."Total Charges";
            Receipt."Transaction Date" := Rec."Receipt Date";
            Receipt."Transaction Time" := TIME;
            Receipt."User ID" := USERID;
            Receipt."Campus Code" := AHeader.Campus;
            Receipt."Bank Code" := AHeader."Bank Code";//rono -24/07/09
                                                       // := Programme;
            Receipt."Bank Slip Date" := AHeader."Payment Document Date";
            //Receipt."Bank Code 2":= AHeader."Bank Code";
            Receipt.Posted := TRUE;
            Receipt.INSERT;

            IF Receipt.INSERT THEN
                Successful := TRUE
            ELSE
                Successful := FALSE;
        END;
        //END CREATE R.HEADER

        //CREATE RECEIPT LINES
        ALines.RESET;
        ALines.SETRANGE(ALines."No.", Rec."Receipt No.");
        ALines.SETRANGE(ALines.Apply, TRUE);
        ALines.SETRANGE(ALines.Posted, FALSE);
        IF ALines.FIND('-') THEN BEGIN
            REPEAT
                ReceiptItems.INIT;
                //ReceiptItems."Receipt No" := Receipt."Receipt No.";
                ReceiptItems."Receipt No" := AHeader."Receipt No.";
                ReceiptItems."Transaction ID" := ALines.Application;
                ReceiptItems.Code := ALines."Charge ID";
                ReceiptItems."Reg. No" := ALines.Application;
                ReceiptItems."Student No." := ALines.Application;
                ReceiptItems.Description := ALines.Description;
                ReceiptItems.Amount := ALines.Amount;
                ReceiptItems.Programme := AHeader.Programme;
                ReceiptItems.Balance := 0;
                ReceiptItems.Campus := AHeader.Campus;
                IF ReceiptItems.INSERT THEN
                    Successful2 := TRUE
                ELSE
                    Successful2 := FALSE;

            UNTIL ALines.NEXT = 0;
        END;
        /*
        IF (Successful = TRUE) AND (Successful2 = TRUE) THEN
         EXIT(TRUE)
        ELSE
         EXIT(FALSE);
        */

    end;

    procedure "Delete Journal Lines"()
    begin
        GenJnl.RESET;
        GenJnl.SETRANGE(GenJnl."Journal Template Name", Rec."Journal Template Name");
        GenJnl.SETRANGE(GenJnl."Journal Batch Name", Rec."Jounal Batch Name");
        IF GenJnl.FIND('-') THEN
            GenJnl.DELETEALL;
        //EXIT(TRUE);
    end;

    procedure "Post Journal Lines"(): Boolean
    begin
        BankLedger.RESET;
        IF BankLedger.FINDLAST() THEN
            LastEntry := BankLedger."Entry No.";

        //BKK

        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name", 'General');
        GenJnl.SETRANGE("Journal Batch Name", 'QUEU');
        IF GenJnl.FIND('+') THEN
            LineNo := GenJnl."Line No.";


        GenJnlPost.RESET;
        GenJnlPost.SETRANGE(GenJnlPost."Journal Template Name", AHeader."Journal Template Name");
        GenJnlPost.SETRANGE(GenJnlPost."Journal Batch Name", AHeader."Jounal Batch Name");
        IF GenJnlPost.FIND('-') THEN BEGIN
            REPEAT
                LineNo := LineNo + 1;
                GrnLine.INIT;
                GrnLine."Journal Template Name" := 'General';
                GrnLine."Journal Batch Name" := 'QUEU';
                GrnLine."Line No." := LineNo;
                GrnLine."Account Type" := GenJnlPost."Account Type";
                GrnLine."Account No." := GenJnlPost."Account No.";
                GrnLine."Posting Date" := GenJnlPost."Posting Date";
                GrnLine."Document Type" := GenJnlPost."Document Type";
                GrnLine."Document No." := GenJnlPost."Document No.";
                GrnLine.Description := GenJnlPost.Description;
                GrnLine."VAT %" := GenJnlPost."VAT %";
                GrnLine."Bal. Account No." := GenJnlPost."Bal. Account No.";
                GrnLine."Currency Code" := GenJnlPost."Currency Code";
                GrnLine.Amount := GenJnlPost.Amount;
                GrnLine."Debit Amount" := GenJnlPost."Debit Amount";
                GrnLine."Credit Amount" := GenJnlPost."Credit Amount";
                GrnLine."Shortcut Dimension 1 Code" := GenJnlPost."Shortcut Dimension 1 Code";
                GrnLine."Shortcut Dimension 2 Code" := GenJnlPost."Shortcut Dimension 2 Code";
                GrnLine."Applies-to Doc. Type" := GenJnlPost."Applies-to Doc. Type";
                GrnLine."Applies-to Doc. No." := GenJnlPost."Applies-to Doc. No.";
                GrnLine."Bal. Account Type" := GenJnlPost."Bal. Account Type";
                //TODOGrnLine."Reg. ID" := GenJnlPost."Reg. ID";
                //TODOGrnLine."Payment Mode" := GenJnlPost."Payment Mode";
                //TODOGrnLine."Charge Code" := GenJnlPost."Charge Code";
                //TODOGrnLine."Recovery Priority" := GenJnlPost."Recovery Priority";
                //TODO GrnLine."Journal UserID" := GenJnlPost."Journal UserID";
                //TODO GrnLine.INSERT(TRUE);
                //Replication
                TableNo := 81;
            //TODO Custom_Log.Insert_Rec(TableNo, 'Journal Template Name=GENERAL,"Journal Batch Name"=QUEU,Line No.=' + FORMAT(LineNo), 'INS');

            UNTIL GenJnlPost.NEXT = 0;
        END;

        GenJnlPost.RESET;
        GenJnlPost.SETRANGE(GenJnlPost."Journal Template Name", AHeader."Journal Template Name");
        GenJnlPost.SETRANGE(GenJnlPost."Journal Batch Name", AHeader."Jounal Batch Name");
        IF GenJnlPost.FIND('-') THEN BEGIN
            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnlPost);
        END;

        Rec.CALCFIELDS("Exist in GL");
        IF Rec."Exist in GL" > 0 THEN BEGIN
            "Create Receipt";
            "Print Receipt";
            "Update Records";
            GenJnlPost.DELETEALL;
        END;
    end;

    procedure "Update Records"()
    begin

        ALines.RESET;
        ALines.SETRANGE(ALines.Application, Rec.Application);
        ALines.SETRANGE(ALines.Apply, TRUE);
        IF ALines.FIND('-') THEN BEGIN
            REPEAT
                ALines.Posted := TRUE;
                ALines.MODIFY;
            UNTIL ALines.NEXT = 0;
        END;

        //AHeader."Receipt No." := Receipt."Receipt No.";
        AHeader."Receipt Date" := TODAY;
        AHeader.Status := AHeader.Status::Posted;
        AHeader.Posted := TRUE;
        AHeader."Posted By" := USERID;
        AHeader.MODIFY;
        //EXIT(TRUE);
    end;

    procedure "Print Receipt"(): Boolean
    begin
        IF COMPANYNAME <> 'Kenya College of Accountancy 2' THEN BEGIN
            Receipts.RESET;
            Receipts.SETRANGE(Receipts."Receipt No.", ReceiptNo);
            IF Receipts.FIND('-') THEN
                REPORT.RUN(66668, TRUE, FALSE, Receipts);
        END;
    end;

    procedure "Update Application Form"()
    begin
        IF "App Rec".GET(Rec.Application) THEN BEGIN
            "App Rec"."Receipt Slip No." := Rec."Receipt No.";
            "App Rec".MODIFY;
        END;
    end;
}

