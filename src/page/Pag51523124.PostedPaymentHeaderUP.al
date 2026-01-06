

page 51523124 "Posted Payment Header UP"
{
    DeleteAllowed = false;
    Editable = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Payments Header";
    SourceTableView = WHERE(Posted = CONST(true),
                            "Payment Type" = CONST(Normal));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Function Name"; Rec."Function Name")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
                field("Budget Center Name"; Rec."Budget Center Name")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field(Dim3; Rec.Dim3)
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                }
                field(Dim4; Rec.Dim4)
                {
                }
                field("Invoice Currency Code"; Rec."Invoice Currency Code")
                {
                }
                field("Paying Bank Account"; Rec."Paying Bank Account")
                {
                }
                field("Bank Name"; Rec."Bank Name")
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
                field(Status; Rec.Status)
                {
                }
                field("Total Payment Amount"; Rec."Total Payment Amount")
                {
                }
                field("Total VAT Amount"; Rec."Total VAT Amount")
                {
                }
                field("Total Net Amount"; Rec."Total Payment Amount" - Rec."Total Witholding Tax Amount")
                {
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                }
                field("Payment Release Date"; Rec."Payment Release Date")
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
                field("Sent to Bank"; Rec."Sent to Bank")
                {
                }
            }
            part("Payment Lines UP"; "Payment Lines UP")
            {
                SubPageLink = No = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Print/Preview")
            {
                Caption = 'Print/Preview';

                trigger OnAction()
                begin
                    Rec.RESET;
                    REPORT.RUN(51523189, TRUE, TRUE, Rec);
                    Rec.RESET;
                end;
            }
            // separator()
            // {
            // }
            action("Generate EFT")
            {
                Caption = 'Generate EFT';

                trigger OnAction()
                begin

                    IF Rec."Pay Mode" <> Rec."Pay Mode"::EFT THEN ERROR('Please note that the Pay Mode must be EFT');
                    PayLine.RESET;
                    PayLine.SETRANGE(PayLine.No, Rec."No.");
                    IF PayLine.FIND('-') THEN BEGIN
                        REPEAT
                        /*IF PayLine."Account No."<>'' THEN BEGIN
                        BankPayment.SETRANGE(BankPayment."Doc No", Rec."No.");
                        IF BankPayment.FIND('-') THEN BankPayment.DELETE;
                        PayLine.TESTFIELD(PayLine."Vendor Bank Account");
                        BankPayment.INIT;
                        BankPayment."Doc No":=Rec."No.";
                        BankPayment.Payee:=PayLine."Account No.";
                        BankPayment.Amount:="Total Payment Amount"-("Total Witholding Tax Amount"+"Total Retention Amount"+"Total VAT Amount");
                        BankPayment."Bank A/C No":=PayLine."Vendor Bank Account";
                        VBank.RESET;
                        VBank.SETRANGE(VBank."Vendor No.",PayLine."Account No.");
                        VBank.SETRANGE(VBank.Code,PayLine."Vendor Bank Account");
                        IF VBank.FIND('-') THEN BEGIN
                        VBank.TESTFIELD(VBank."Bank Branch No.");
                        VBank.TESTFIELD(VBank."Bank Account No.");
                        BankPayment."Bank A/C No":=FORMAT(VBank."Bank Account No.");
                        BankPayment."Bank Branch No":=FORMAT(VBank."Bank Branch No.");
                        BankPayment."Bank Code":=FORMAT(VBank.Code);
                        BankPayment."Bank A/C Name":=VBank.Name
                        END;
                        BankPayment.Date:=TODAY;
                        BankPayment.INSERT;
                        END;*/
                        UNTIL PayLine.NEXT = 0;
                    END;

                    MESSAGE('EFT Record created successfully');

                end;
            }
        }
        area(navigation)
        {
            action("File Attachment")
            {
                Caption = 'File Attachment';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
                //todo RunPageLink = "Document No." = FIELD("No.");
            }
            action("Send to Bank")
            {
                Image = SendElectronicDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    DBType: Code[10];
                begin
                    IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\KISATO', 'CBSL\JNAKH']) THEN
                        ERROR('This is under Development');
                    PVHead := Rec;

                    IF PVHead."Sent to Bank" THEN
                        ERROR('The payment has already been sent to Bank');

                    IF CONFIRM(Text003) = TRUE THEN BEGIN
                        BankIntegrationSetup.GET(PVHead."Paying Bank Account");
                        BatchRefNo := NoSeriesMgt.GetNextNo(BankIntegrationSetup."Batch No. Series", TODAY, TRUE);
                        //todo BankIntegration.FnTransferPaymenttoH2H(PVHead, BatchRefNo);
                        EVALUATE(DBType, FORMAT(Rec."Debit Type"));
                        //todo BankIntegration.FnSendPaymentToBank(BatchRefNo, DBType);
                    END ELSE
                        EXIT;
                end;
            }
        }
    }

    var
        PayLine: Record "Payment Line";
        strFilter: Text[250];
        IntC: Integer;
        IntCount: Integer;
        Payments: Record "Payments Header";
        RecPayTypes: Record "Receipts and Payment Types";
        TarriffCodes: Record "Tariff Codes q";
        GenJnlLine: Record "Gen. Journal Line";
        DefaultBatch: Record 232;
        CashierLinks: Record "Cash Office User Template";
        LineNo: Integer;
        Temp: Record "Cash Office User Template";
        JTemplate: Code[10];
        JBatch: Code[10];
        PCheck: Codeunit "Posting Check FP";
        Post: Boolean;
        strText: Text[100];
        PVHead: Record "Payments Header";
        BankAcc: Record 270;
        CheckBudgetAvail: Codeunit "Budgetary Control";
        UserMgt: Codeunit "User Setup Management BR";
        JournlPosted: Codeunit "Journal Post Successful";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        VBank: Record 288;
        BankIntegration: Codeunit "Bank Integration";
        BatchRefNo: Code[20];
        NoSeriesMgt: Codeunit "No. Series";
        BankIntegrationSetup: Record "Bank Integration Setup";
        Text001: Label 'This Document no %1 has printed Cheque No %2 which will have to be voided first before reposting.';
        Text000: Label 'Do you want to Void Check No %1';
        Text002: Label 'You have selected post and generate a computer cheque ensure that your cheque printer is ready do you want to continue?';
        Text003: Label 'Send the payment details to the H2H Portal?';
}

