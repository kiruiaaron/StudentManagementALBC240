page 51523502 "Payment Voucher Card-Approved"
{
    // //Use if Cheque is to be Validated
    // Payments.RESET;
    // Payments.SETRANGE(Payments."No.","No.");
    // IF Payments.FINDFIRST THEN
    //   BEGIN
    //     IF Payments."Pay Mode"=Payments."Pay Mode"::Cheque THEN
    //       BEGIN
    //          IF STRLEN(Payments."Cheque No.")<>6 THEN
    //           BEGIN
    //             ERROR ('Invalid Cheque Number Inserted');
    //           END;
    //       END;
    //   END;
    // **************************************************************************************
    // //Use if Paying Bank Account should not be overdrawn
    // 
    // //get the source account balance from the database table
    // BankAcc.RESET;
    // BankAcc.SETRANGE(BankAcc."No.",Payment."Paying Bank Account");
    // BankAcc.SETRANGE(BankAcc."Bank Type",BankAcc."Bank Type"::Cash);
    // IF BankAcc.FINDFIRST THEN
    //   BEGIN
    //     Payments.TESTFIELD(Payments.Date,WorkDate);
    //     BankAcc.CALCFIELDS(BankAcc."Balance (LCY)");
    //     "Current Source A/C Bal.":=BankAcc."Balance (LCY)";
    //     IF ("Current Source A/C Bal."-Payment."Total Net Amount")<0 THEN
    //       BEGIN
    //         ERROR('The transaction will result in a negative balance in the BANK ACCOUNT.');
    //       END;
    //   END;

    Caption = 'Payment Voucher';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Category6_caption,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    RefreshOnActivate = true;
    SourceTable = "Payments Header";
    SourceTableView = WHERE(Status=CONST(Released));

    layout
    {
        area(content)
        {
            group(" ")
            {
                field("No.";Rec."No.")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field(Date;Rec.Date)
                {
                    Editable = DateEditable;
                    Importance = Promoted;
                }
                field("Apply to Document Type";Rec."Apply to Document Type")
                {
                    Editable = false;
                }
                field("Apply to Document No";Rec."Apply to Document No")
                {
                    Editable = false;
                }
                field("Shortcut Dimension 3 Code";Rec."Shortcut Dimension 3 Code")
                {
                    Editable = true;
                }
                field("Pay Mode";Rec."Pay Mode")
                {
                }
                field("Currency Code";Rec."Currency Code")
                {
                }
                field("Paying Bank Account";Rec."Paying Bank Account")
                {
                }
                field("Bank Name";Rec."Bank Name")
                {
                    Editable = false;
                }
                field(Payee;Rec.Payee)
                {
                }
                field("On Behalf Of";Rec."On Behalf Of")
                {
                }
                field("Payment Narration";Rec."Payment Narration")
                {
                }
                field(Cashier;Rec.Cashier)
                {
                }
                field(Status;Rec.Status)
                {
                    Editable = true;
                }
                field("Total Payment Amount";Rec."Total Payment Amount")
                {
                    Importance = Additional;
                }
                field("Total VAT Amount";Rec."Total VAT Amount")
                {
                    Importance = Additional;
                }
                field("Total Witholding Tax Amount";Rec."Total Witholding Tax Amount")
                {
                }
                field("Total Retention Amount";Rec."Total Retention Amount")
                {
                    Importance = Additional;
                }
                field("Total PAYE Amount";Rec."Total PAYE Amount")
                {
                    Editable = false;
                }
                field("Total Net Amount";Rec."Total Net Amount")
                {
                    Caption = 'Total Net Amount';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Total Payment Amount LCY";Rec."Total Payment Amount LCY")
                {
                    Caption = 'Total Net Amount LCY';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Cheque Type";Rec."Cheque Type")
                {

                    trigger OnValidate()
                    begin
                          /*IF "Cheque Type"="Cheque Type"::"1" THEN
                              "Cheque No.Editable" :=FALSE
                          ELSE
                              "Cheque No.Editable" :=TRUE;
                        */

                    end;
                }
                field("Cheque No.";Rec."Cheque No.")
                {
                    Caption = 'Batch No.';
                }
                field("Payment Release Date";Rec."Payment Release Date")
                {
                }
                field("Pending Paid Reason";Rec."Cancellation Remarks")
                {
                }
                field("<PV Printed>";Rec."Cheque Printed")
                {
                    Caption = 'PV PAID';
                }
                field("Responsibility Center";Rec."Responsibility Center")
                {
                }
                field("Bank Payment Type";Rec."Bank Payment Type")
                {
                }
                field("Charge Type";Rec."Charge Type")
                {
                }
                field("Debit Type";Rec."Debit Type")
                {
                }
            }
            part(PVLines;51523130)
            {
                SubPageLink = No=FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(Attachments;51523639)
            {
                Caption = 'Attachments';
                SubPageLink = "Document No."=FIELD("No.");
            }
            systempart(Links;Links)
            {
                Visible = true;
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
                action("File Attachment")
                {
                    Caption = 'File Attachment';
                    Image = Documents;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    RunObject = Page Attachments;
                   //todo RunPageLink = "Document No."=FIELD("No.");
                }
                action(postPv)
                {
                    Caption = 'Post Payment';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //Post PV Entries
                        CurrPage.SAVERECORD;
                        CheckPVRequiredItems;
                        PostPaymentVoucher;
                    end;
                }
                // separator()
                // {
                // }
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        Approvalentries: Page "Approval Entries";
                    begin
                        DocumentType:=DocumentType::"Payment Voucher";
                       //todo Approvalentries.Setfilters(DATABASE::"Payments Header",DocumentType,"No.");
                        Approvalentries.RUN;
                    end;
                }
                action(Print)
                {
                    Caption = 'Print/Preview';
                    Image = ConfirmAndPrint;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    Visible = true;

                    trigger OnAction()
                    begin
                        IF Rec.Status=Rec.Status::Open THEN
                           ERROR('You cannot Print until the document is released for approval');
                        Rec.RESET;
                        Rec.SETFILTER("No.",Rec."No.");
                        REPORT.RUN(51523189,TRUE,TRUE,Rec);
                        Rec.RESET;

                        CurrPage.UPDATE;
                        CurrPage.SAVERECORD;
                    end;
                }
                // separator()
                // {
                // }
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
                        IF NOT (USERID IN  ['KCAU\DEVELOPER','KCAU\KISATO','CBSL\JNAKH'])THEN
                          ERROR('This is under Development');
                        PVHead:=Rec;

                        IF PVHead."Sent to Bank" THEN
                          ERROR('The payment has already been sent to Bank');

                        IF CONFIRM(Text003)=TRUE THEN BEGIN
                        BankIntegrationSetup.GET(PVHead."Paying Bank Account");
                        BatchRefNo:=NoSeriesMgt.GetNextNo(BankIntegrationSetup."Batch No. Series",TODAY,TRUE);
                        BankIntegration.FnTransferPaymenttoH2H(PVHead,BatchRefNo);
                        EVALUATE(DBType,FORMAT(Rec."Debit Type"));
                        BankIntegration.FnSendPaymentToBank(BatchRefNo,DBType);
                        END ELSE EXIT;
                    end;
                }
                // separator()
                // {
                // }
                action(CanelDoc)
                {
                    Caption = 'Reopen';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;

                    trigger OnAction()
                    var
                        Text000: Label 'Are you sure you want to cancel this Document?';
                        Text001: Label 'You have selected not to Cancel the Document';
                    begin
                        Rec.TESTFIELD(Status,Rec.Status::Released);
                        IF CONFIRM(Text000,TRUE) THEN  BEGIN
                        //Post Reversal Entries for Commitments
                        Doc_Type:=Doc_Type::"Payment Voucher";
                        CheckBudgetAvail.ReverseEntries(Doc_Type,Rec."No.");
                        Rec.Status:=Rec.Status::Open;
                        Rec.MODIFY;
                        END ELSE
                          ERROR(Text001);
                    end;
                }
                action("Mark As Paid")
                {

                    trigger OnAction()
                    begin
                        Rec.TESTFIELD("Cheque No.");
                        IF CONFIRM('Are you sure you want to Mark this PV as Paid?') THEN
                          BEGIN
                            Rec."Cheque Printed":=TRUE;
                            Rec.MODIFY;
                              MESSAGE('Successfully Marked As Paid');
                            CurrPage.CLOSE;
                        END;
                    end;
                }
            }
        }
        area(reporting)
        {
            action("Memo Report")
            {
                Caption = 'Memo Report';
                Image = Reminder;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    MemoHeaderRec: Record "Memo Header";
                    MemoReport: Report "Memo Report";
                begin
                    MemoHeaderRec.RESET;
                    MemoHeaderRec.SETRANGE("No.",Rec."Memo No.");
                    IF MemoHeaderRec.FINDFIRST THEN BEGIN
                      MemoReport.SETTABLEVIEW(MemoHeaderRec);
                      MemoReport.RUN;

                      END;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //OnAfterGetCurrRecord;
    end;

    trigger OnClosePage()
    begin
        IF NOT Rec.Posted THEN
        Rec.TESTFIELD("Cheque No.");
    end;

    trigger OnInit()
    begin
        
        /*PVLinesEditable := TRUE;
        DateEditable := TRUE;
        PayeeEditable := TRUE;
        ShortcutDimension2CodeEditable := TRUE;
        "Payment NarrationEditable" := TRUE;
        GlobalDimension1CodeEditable := TRUE;
        //"Currency CodeEditable" := FALSE;
        "Invoice Currency CodeEditable" := TRUE;
        "Cheque TypeEditable" := TRUE;
        "Payment Release DateEditable" := TRUE;
        "Cheque No.Editable" := TRUE;
         PaymodeEditable:=TRUE;
         */

    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        /*
        "Payment Type":="Payment Type"::"0";
        
          rcpt.RESET;
          rcpt.SETRANGE(rcpt.Posted,FALSE);
          rcpt.SETRANGE(rcpt.Cashier,USERID);
          IF rcpt.COUNT >0 THEN
            BEGIN
              IF CONFIRM('There are still some unposted payments. Continue?',FALSE)=FALSE THEN
                BEGIN
                  ERROR('There are still some unposted payments. Please utilise them first');
                END;
            END;
        */

    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF NOT (USERID IN ['KCAU\KYENGO','KCAU\KDENNIS','KCAU\DNGALA']) THEN
          ERROR('You are not allowed to modify this page');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        
          //todo Rec."Responsibility Center" := UserMgt.GetPurchasesFilter();
         //Add dimensions if set by default here
        /* "Global Dimension 1 Code":=UserMgt.GetSetDimensions(USERID,1);
         VALIDATE("Global Dimension 1 Code");
         "Shortcut Dimension 2 Code":=UserMgt.GetSetDimensions(USERID,2);
         VALIDATE("Shortcut Dimension 2 Code");
         "Shortcut Dimension 3 Code":=UserMgt.GetSetDimensions(USERID,3);
         VALIDATE("Shortcut Dimension 3 Code");
         "Shortcut Dimension 4 Code":=UserMgt.GetSetDimensions(USERID,4);
         VALIDATE("Shortcut Dimension 4 Code");
         "Responsibility Center":='MAIN';*/
        //OnAfterGetCurrRecord;

    end;

    trigger OnOpenPage()
    begin

        //todo IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
        //   Rec.FILTERGROUP(2);
        //   Rec.SETRANGE("Responsibility Center" ,UserMgt.GetPurchasesFilter());
        //   Rec.FILTERGROUP(0);
        // END;


        UpdateControls;
    end;

    var
        Text001: Label 'This Document no %1 has printed Cheque No %2 which will have to be voided first before reposting.';
        Text000: Label 'Do you want to Void Check No %1';
        Text002: Label 'You have selected post and generate a computer cheque ensure that your cheque printer is ready do you want to continue?';
        PayLine: Record "Payment Line";
        strFilter: Text[250];
        IntC: Integer;
        IntCount: Integer;
        Payments: Record "Payments Header";
        RecPayTypes: Record "Receipts and Payment Types";
        TarriffCodes: Record "Tariff Codes q";
        GenJnlLine: Record "Gen. Journal Line";
        DefaultBatch: Record "Gen. Journal Batch";
        CashierLinks: Record "Cash Office User Template";
        LineNo: Integer;
        Temp: Record "Cash Office User Template";
        JTemplate: Code[10];
        JBatch: Code[10];
        PCheck: Codeunit "Posting Check FP";
        Post: Boolean;
        strText: Text[100];
        PVHead: Record "Payments Header";
        BankAcc: Record "Bank Account";
        CheckBudgetAvail: Codeunit "Budgetary Control";
        UserMgt: Codeunit "User Setup Management BR";
        JournlPosted: Codeunit "Journal Post Successful";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        ApprovalEntries: Page "Approval Entries";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition;
        DocPrint: Codeunit "Document-Print"
;
        CheckLedger: Record "Check Ledger Entry";
        CheckManagement: Codeunit CheckManagement;
        HasLines: Boolean;
        AllKeyFieldsEntered: Boolean;
        AdjustGenJnl: Codeunit "Adjust Gen. Journal Balance";
        VBank: Record "Vendor Bank Account";
        ImprestHeader: Record "Imprest Header";
        
        DateEditable: Boolean;
        
        PVLinesEditable: Boolean;
        PayingBankAccountEditable: Boolean;
        PaymodeEditable: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        PurchInvHeader: Record "Purch. Inv. Header";
        BankIntegration: Codeunit "Bank Integration";
        Text003: Label 'Send the payment details to the H2H Portal?';
        BatchRefNo: Code[20];
        NoSeriesMgt: Codeunit NoSeriesManagement;
        BankIntegrationSetup: Record "Bank Integration Setup";

    procedure PostPaymentVoucher()
    begin

         // DELETE ANY LINE ITEM THAT MAY BE PRESENT
         GenJnlLine.RESET;
         GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",JTemplate);
         GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",JBatch);
         IF GenJnlLine.FIND('+') THEN
           BEGIN
             LineNo:=GenJnlLine."Line No."+1000;
           END
         ELSE
           BEGIN
             LineNo:=1000;
           END;
         GenJnlLine.DELETEALL;
         GenJnlLine.RESET;

        Payments.RESET;
        Payments.SETRANGE(Payments."No.",Rec."No.");
        IF Payments.FIND('-') THEN BEGIN
          PayLine.RESET;
          PayLine.SETRANGE(PayLine.No,Payments."No.");
          IF PayLine.FIND('-') THEN
            BEGIN
              REPEAT
                PostHeader(Payments);
              UNTIL PayLine.NEXT=0;
            END;
        END;
    end;

    procedure PostHeader(var Payment: Record "Payments Header")
    begin

        IF (Payments."Pay Mode"=Payments."Pay Mode"::Cheque) AND (Rec."Cheque Type"=Rec."Cheque Type"::" ") THEN
           ERROR('Cheque type has to be specified');

        IF Payments."Pay Mode"=Payments."Pay Mode"::Cheque THEN BEGIN
            IF (Payments."Cheque No."='') AND (Rec."Cheque Type"=Rec."Cheque Type"::"Manual Check") THEN
              BEGIN
                ERROR('Please ensure that the cheque number is inserted');
              END;
        END;

        IF Payments."Pay Mode"=Payments."Pay Mode"::EFT THEN
          BEGIN
            IF Payments."Cheque No."='' THEN
              BEGIN
               // ERROR ('Please ensure that the EFT number is inserted');
              END;
          END;

        IF Payments."Pay Mode"=Payments."Pay Mode"::"Letter of Credit" THEN
          BEGIN
            IF Payments."Cheque No."='' THEN
              BEGIN
                ERROR('Please ensure that the Letter of Credit ref no. is entered.');
              END;
          END;
        GenJnlLine.RESET;
        GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",JTemplate);
        GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",JBatch);

          IF GenJnlLine.FIND('+') THEN
            BEGIN
              LineNo:=GenJnlLine."Line No."+1000;
            END
          ELSE
            BEGIN
              LineNo:=1000;
            END;


        LineNo:=LineNo+1000;
        GenJnlLine.INIT;
        GenJnlLine."Journal Template Name":=JTemplate;
        GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
        GenJnlLine."Journal Batch Name":=JBatch;
        GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
        GenJnlLine."Line No.":=LineNo;
        GenJnlLine."Source Code":='PAYMENTJNL';
        GenJnlLine."Posting Date":=Payment."Payment Release Date";
        IF CustomerPayLinesExist THEN
         GenJnlLine."Document Type":=GenJnlLine."Document Type"::" "
        ELSE
          GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
        GenJnlLine."Document No.":=Payments."No.";
        GenJnlLine."External Document No.":=Payments."Cheque No.";

        GenJnlLine."Account Type":=GenJnlLine."Account Type"::"Bank Account";
        GenJnlLine."Account No.":=Payments."Paying Bank Account";
        GenJnlLine.VALIDATE(GenJnlLine."Account No.");

        GenJnlLine."Currency Code":=Payments."Currency Code";
        GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
        Payments.CALCFIELDS(Payments."Total Net Amount",Payments."Total VAT Amount");
        GenJnlLine.Amount:=-(Payments."Total Net Amount" );
        GenJnlLine.VALIDATE(GenJnlLine.Amount);
        GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::"G/L Account";
        GenJnlLine."Bal. Account No.":='';

        GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
        GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
        GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
        GenJnlLine.ValidateShortcutDimCode(3,Rec."Shortcut Dimension 3 Code");
        GenJnlLine.ValidateShortcutDimCode(4,Rec."Shortcut Dimension 4 Code");

        GenJnlLine.Description:=COPYSTR('Pay To:' + Payments.Payee,1,50);
        GenJnlLine.VALIDATE(GenJnlLine.Description);

        IF REC."Pay Mode"<>Rec."Pay Mode"::Cheque THEN  BEGIN
        GenJnlLine."Bank Payment Type":=GenJnlLine."Bank Payment Type"::" "
        END ELSE BEGIN
        IF Rec."Cheque Type"=Rec."Cheque Type"::"Computer Check" THEN
         GenJnlLine."Bank Payment Type":=GenJnlLine."Bank Payment Type"::"Computer Check"
        ELSE
           GenJnlLine."Bank Payment Type":=GenJnlLine."Bank Payment Type"::" "

        END;
        IF GenJnlLine.Amount<>0 THEN
        GenJnlLine.INSERT;

        //Post Other Payment Journal Entries
        PostPV(Payments);
    end;

    procedure GetAppliedEntries(var LineNo: Integer) InvText: Text[100]
    begin
        
        InvText:='';
        /*Appl.RESET;
        Appl.SETRANGE(Appl."Document Type",Appl."Document Type"::PV);
        Appl.SETRANGE(Appl."Document No.","No.");
        Appl.SETRANGE(Appl."Line No.",LineNo);
        IF Appl.FINDFIRST THEN
          BEGIN
            REPEAT
              InvText:=COPYSTR(InvText + ',' + Appl."Appl. Doc. No",1,50);
            UNTIL Appl.NEXT=0;
          END;
          */

    end;

    procedure InsertApproval()
    var
        LineNo: Integer;
    begin
        LineNo:=0;
        /*Appl.RESET;
        IF Appl.FINDLAST THEN
          BEGIN
            LineNo:=Appl."Line No.";
          END;
          */
        LineNo:=LineNo +1;
        
        /*Appl.RESET;
        Appl.INIT;
          Appl."Line No.":=LineNo;
          Appl."Document Type":=Appl."Document Type"::PV;
          Appl."Document No.":="No.";
          Appl."Document Date":=Date;
          Appl."Process Date":=WorkDate;
          Appl."Process Time":=TIME;
          Appl."Process User ID":=USERID;
          Appl."Process Name":="Current Status";
          Appl."Process Machine":=ENVIRON('COMPUTERNAME');
        Appl.INSERT;
        */

    end;

    procedure LinesCommitmentStatus() Exists: Boolean
    var
        BCSetup: Record "Budgetary Control Setup";
    begin
         IF BCSetup.GET() THEN  BEGIN
            IF NOT BCSetup.Mandatory THEN  BEGIN
               Exists:=FALSE;
               EXIT;
            END;
         END ELSE BEGIN
               Exists:=FALSE;
               EXIT;
         END;
         Exists:=FALSE;
         PayLine.RESET;
         PayLine.SETRANGE(PayLine.No,Rec."No.");
         PayLine.SETRANGE(PayLine.Committed,FALSE);
         PayLine.SETRANGE(PayLine."Budgetary Control A/C",TRUE);
          IF PayLine.FIND('-') THEN
             Exists:=TRUE;
    end;

    procedure CheckPVRequiredItems()
    begin
        IF Rec.Posted THEN  BEGIN
            ERROR('The Document has already been posted');
        END;
        
        Rec.TESTFIELD(Status,Rec.Status::Released);
        Rec.TESTFIELD("Paying Bank Account");
        Rec.TESTFIELD("Pay Mode");
        Rec.TESTFIELD("Payment Release Date");
        //Confirm whether Bank Has the Cash
        IF Rec."Pay Mode"=Rec."Pay Mode"::Cash THEN
         CheckBudgetAvail.CheckFundsAvailability(Rec);
        
        /*Check if the user has selected all the relevant fields*/
        Temp.GET(USERID);
        
        JTemplate:=Temp."Payment Journal Template";JBatch:=Temp."Payment Journal Batch";
        
        IF JTemplate='' THEN
          BEGIN
            ERROR('Ensure the PV Template is set up in Cash Office Setup');
          END;
        IF JBatch='' THEN
          BEGIN
            ERROR('Ensure the PV Batch is set up in the Cash Office Setup')
          END;
        
        IF (Rec."Pay Mode"=Rec."Pay Mode"::Cheque) AND (Rec."Cheque Type"=Rec."Cheque Type"::"Computer Check") THEN BEGIN
           IF NOT CONFIRM(Text002,FALSE) THEN
              ERROR('You have selected to Abort PV Posting');
        END;
        //Check whether there is any printed cheques and lines not posted
        CheckLedger.RESET;
        CheckLedger.SETRANGE(CheckLedger."Document No.",Rec."No.");
        CheckLedger.SETRANGE(CheckLedger."Entry Status",CheckLedger."Entry Status"::Printed);
        IF CheckLedger.FIND('-') THEN BEGIN
        //Ask whether to void the printed cheque
        GenJnlLine.RESET;
        GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",JTemplate);
        GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",JBatch);
        GenJnlLine.FINDFIRST;
        IF CONFIRM(Text000,FALSE,CheckLedger."Check No.") THEN
          CheckManagement.VoidCheck(GenJnlLine)
          ELSE
           ERROR(Text001,Rec."No.",CheckLedger."Check No.");
        END;

    end;

    procedure PostPV(var Payment: Record "Payments Header")
    var
        GLEntryRec: Record "G/L Entry";
    begin
        
        PayLine.RESET;
        PayLine.SETRANGE(PayLine.No,Payments."No.");
        IF PayLine.FIND('-') THEN BEGIN
        
        REPEAT
            strText:=GetAppliedEntries(PayLine."Line No.");
            Payment.TESTFIELD(Payment.Payee);
            PayLine.TESTFIELD(PayLine.Amount);
           // PayLine.TESTFIELD(PayLine."Global Dimension 1 Code");
        
            //BANK
            IF PayLine."Pay Mode"=PayLine."Pay Mode"::Cash THEN BEGIN
              CashierLinks.RESET;
              CashierLinks.SETRANGE(CashierLinks.UserID,USERID);
            END;
        
            //CHEQUE
            LineNo:=LineNo+1000;
            GenJnlLine.INIT;
            GenJnlLine."Journal Template Name":=JTemplate;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
            GenJnlLine."Journal Batch Name":=JBatch;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
            GenJnlLine."Source Code":='PAYMENTJNL';
            GenJnlLine."Line No.":=LineNo;
            GenJnlLine."Posting Date":=Payment."Payment Release Date";
            GenJnlLine."Document No.":=PayLine.No;
            IF PayLine."Account Type"=PayLine."Account Type"::Customer THEN
            GenJnlLine."Document Type":=GenJnlLine."Document Type"::" "
            ELSE
              GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
        
            GenJnlLine."Account Type":=PayLine."Account Type";
            GenJnlLine."Account No.":=PayLine."Account No.";
            GenJnlLine.VALIDATE(GenJnlLine."Account No.");
            GenJnlLine."External Document No.":=Payments."Cheque No.";
            GenJnlLine.Description:=COPYSTR(PayLine."Transaction Name" + ':' + Payment.Payee,1,50);
            GenJnlLine."Currency Code":=Payments."Currency Code";
            GenJnlLine.VALIDATE("Currency Code");
            GenJnlLine."Currency Factor":=Payments."Currency Factor";
            GenJnlLine.VALIDATE("Currency Factor");
            IF PayLine."VAT Code"='' THEN
              BEGIN
                GenJnlLine.Amount:=PayLine."Net Amount" ;
              END
            ELSE
              BEGIN
                GenJnlLine.Amount:=PayLine."Net Amount";
              END;
            GenJnlLine.VALIDATE(GenJnlLine.Amount);
            GenJnlLine."VAT Prod. Posting Group":=PayLine."VAT Prod. Posting Group";
            GenJnlLine.VALIDATE(GenJnlLine."VAT Prod. Posting Group");
            //GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
            GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
            GenJnlLine."Shortcut Dimension 2 Code":=PayLine."Shortcut Dimension 2 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
            GenJnlLine.ValidateShortcutDimCode(3,PayLine."Shortcut Dimension 3 Code");
            GenJnlLine.ValidateShortcutDimCode(4,PayLine."Shortcut Dimension 4 Code");
            GenJnlLine."Applies-to Doc. Type":=GenJnlLine."Applies-to Doc. Type"::Invoice;
            GenJnlLine."Applies-to Doc. No.":=PayLine."Applies-to Doc. No.1";
            GenJnlLine.VALIDATE(GenJnlLine."Applies-to Doc. No.");
            GenJnlLine."Applies-to ID":=PayLine."Applies-to ID1";
        
            IF GenJnlLine.Amount<>0 THEN GenJnlLine.INSERT;
        
            //Post VAT to GL[VAT GL]
            TarriffCodes.RESET;
            TarriffCodes.SETRANGE(TarriffCodes.Code,PayLine."VAT Code");
            IF TarriffCodes.FIND('-') THEN BEGIN
            TarriffCodes.TESTFIELD(TarriffCodes."G/L Account");
            LineNo:=LineNo+1000;
            GenJnlLine.INIT;
            GenJnlLine."Journal Template Name":=JTemplate;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
            GenJnlLine."Journal Batch Name":=JBatch;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
            GenJnlLine."Source Code":='PAYMENTJNL';
            GenJnlLine."Line No.":=LineNo;
            GenJnlLine."Posting Date":=Payment."Payment Release Date";
            GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
            GenJnlLine."Document No.":=PayLine.No;
            GenJnlLine."External Document No.":=Payments."Cheque No.";
            GenJnlLine."Account Type":=GenJnlLine."Account Type"::"G/L Account";
            GenJnlLine."Account No.":=TarriffCodes."G/L Account";
            GenJnlLine.VALIDATE(GenJnlLine."Account No.");
            GenJnlLine."Currency Code":=Payments."Currency Code";
            GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
            GenJnlLine."Gen. Posting Type":=GenJnlLine."Gen. Posting Type"::" ";
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Posting Type");
            GenJnlLine."Gen. Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Bus. Posting Group");
            GenJnlLine."Gen. Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Prod. Posting Group");
            GenJnlLine."VAT Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Bus. Posting Group");
            GenJnlLine."VAT Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Prod. Posting Group");
            GenJnlLine.Amount:=-PayLine."VAT Amount";
            GenJnlLine.VALIDATE(GenJnlLine.Amount);
            GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::"G/L Account";
            GenJnlLine."Bal. Account No.":='';
            GenJnlLine.Description:=COPYSTR('VAT:' + FORMAT(PayLine."Account Type") + '::' + FORMAT(PayLine."Account Name"),1,50);
            GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
            GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
            GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
            GenJnlLine.ValidateShortcutDimCode(3,PayLine."Shortcut Dimension 3 Code");
            GenJnlLine.ValidateShortcutDimCode(4,PayLine."Shortcut Dimension 4 Code");
        
            IF GenJnlLine.Amount<>0 THEN GenJnlLine.INSERT;
            END;
        
            //POST W/TAX to Respective W/TAX GL Account
            TarriffCodes.RESET;
            TarriffCodes.SETRANGE(TarriffCodes.Code,PayLine."Withholding Tax Code");
            IF TarriffCodes.FIND('-') THEN BEGIN
            TarriffCodes.TESTFIELD(TarriffCodes."G/L Account");
            LineNo:=LineNo+1000;
            GenJnlLine.INIT;
            GenJnlLine."Journal Template Name":=JTemplate;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
            GenJnlLine."Journal Batch Name":=JBatch;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
            GenJnlLine."Source Code":='PAYMENTJNL';
            GenJnlLine."Line No.":=LineNo;
            GenJnlLine."Posting Date":=Payment."Payment Release Date";
            GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
            GenJnlLine."Document No.":=PayLine.No;
            GenJnlLine."External Document No.":=Payments."Cheque No.";
            GenJnlLine."Account Type":=GenJnlLine."Account Type"::"G/L Account";
            GenJnlLine."Account No.":=TarriffCodes."G/L Account";
            GenJnlLine.VALIDATE(GenJnlLine."Account No.");
            GenJnlLine."Currency Code":=Payments."Currency Code";
            GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
            GenJnlLine."Gen. Posting Type":=GenJnlLine."Gen. Posting Type"::" ";
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Posting Type");
            GenJnlLine."Gen. Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Bus. Posting Group");
            GenJnlLine."Gen. Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Prod. Posting Group");
            GenJnlLine."VAT Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Bus. Posting Group");
            GenJnlLine."VAT Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Prod. Posting Group");
            GenJnlLine.Amount:=-PayLine."Withholding Tax Amount";
            GenJnlLine.VALIDATE(GenJnlLine.Amount);
            GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::"G/L Account";
            GenJnlLine."Bal. Account No.":='';
            GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
            GenJnlLine.Description:=COPYSTR('W/Tax:' + FORMAT(PayLine."Account Name") +'::' + strText,1,50);
            GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
            GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
            GenJnlLine.ValidateShortcutDimCode(3,PayLine."Shortcut Dimension 3 Code");
            GenJnlLine.ValidateShortcutDimCode(4,PayLine."Shortcut Dimension 4 Code");
        
            IF GenJnlLine.Amount<>0 THEN
            GenJnlLine.INSERT;
            END;
        //Retention
             IF PayLine."Retention Code"<>'' THEN BEGIN
        
            TarriffCodes.RESET;
            TarriffCodes.SETRANGE(TarriffCodes.Code,PayLine."Retention Code");
            IF TarriffCodes.FIND('-') THEN BEGIN
            TarriffCodes.TESTFIELD(TarriffCodes."G/L Account");
            LineNo:=LineNo+1000;
            GenJnlLine.INIT;
            GenJnlLine."Journal Template Name":=JTemplate;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
            GenJnlLine."Journal Batch Name":=JBatch;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
            GenJnlLine."Source Code":='PAYMENTJNL';
            GenJnlLine."Line No.":=LineNo;
            GenJnlLine."Posting Date":=Payment."Payment Release Date";
            GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
            GenJnlLine."Document No.":=PayLine.No;
            GenJnlLine."External Document No.":=Payments."Cheque No.";
            GenJnlLine."Account Type":=GenJnlLine."Account Type"::"G/L Account";
            GenJnlLine."Account No.":=TarriffCodes."G/L Account";
            GenJnlLine.VALIDATE(GenJnlLine."Account No.");
            GenJnlLine."Currency Code":=Payments."Currency Code";
            GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
            GenJnlLine."Gen. Posting Type":=GenJnlLine."Gen. Posting Type"::" ";
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Posting Type");
            GenJnlLine."Gen. Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Bus. Posting Group");
            GenJnlLine."Gen. Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Prod. Posting Group");
            GenJnlLine."VAT Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Bus. Posting Group");
            GenJnlLine."VAT Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Prod. Posting Group");
            GenJnlLine.Amount:=-PayLine."Retention  Amount";
            GenJnlLine.VALIDATE(GenJnlLine.Amount);
            GenJnlLine."Bal. Account Type":=PayLine."Account Type";//GenJnlLine."Bal. Account Type"::Vendor; //JKN Changed on 2nd June 2022
            GenJnlLine."Bal. Account No.":=PayLine."Account No.";
            GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
            GenJnlLine.Description:=COPYSTR('Retention-:' + FORMAT(PayLine."Account Name") +'::' + strText,1,50);
            GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
            GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
            GenJnlLine.ValidateShortcutDimCode(3,PayLine."Shortcut Dimension 3 Code");
            GenJnlLine.ValidateShortcutDimCode(4,PayLine."Shortcut Dimension 4 Code");
        
            IF GenJnlLine.Amount<>0 THEN
            GenJnlLine.INSERT;
            END;
        
            END;
        
            //Post VAT Balancing Entry Goes to Vendor
            LineNo:=LineNo+1000;
            GenJnlLine.INIT;
            GenJnlLine."Journal Template Name":=JTemplate;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
            GenJnlLine."Journal Batch Name":=JBatch;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
            GenJnlLine."Source Code":='PAYMENTJNL';
            GenJnlLine."Line No.":=LineNo;
            GenJnlLine."Posting Date":=Payment."Payment Release Date";
            GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
            GenJnlLine."Document No.":=PayLine.No;
            GenJnlLine."External Document No.":=Payments."Cheque No.";
            GenJnlLine."Account Type":=PayLine."Account Type";
            GenJnlLine."Account No.":=PayLine."Account No.";
            GenJnlLine.VALIDATE(GenJnlLine."Account No.");
            GenJnlLine."Currency Code":=Payments."Currency Code";
            GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
            IF PayLine."VAT Code"='' THEN
              BEGIN
                GenJnlLine.Amount:=0;
              END
            ELSE
              BEGIN
                GenJnlLine.Amount:=PayLine."VAT Amount";
              END;
            GenJnlLine.VALIDATE(GenJnlLine.Amount);
            GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::"G/L Account";
            GenJnlLine."Bal. Account No.":='';
            GenJnlLine.Description:=COPYSTR('VAT:' + FORMAT(PayLine."Account Type") + '::' + FORMAT(PayLine."Account Name"),1,50) ;
            GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
            GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
            GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
            GenJnlLine.ValidateShortcutDimCode(3,PayLine."Shortcut Dimension 3 Code");
            GenJnlLine.ValidateShortcutDimCode(4,PayLine."Shortcut Dimension 4 Code");
            GenJnlLine."Applies-to Doc. Type":=GenJnlLine."Applies-to Doc. Type"::Invoice;
            GenJnlLine."Applies-to Doc. No.":=PayLine."Apply to";
            GenJnlLine.VALIDATE(GenJnlLine."Applies-to Doc. No.");
            GenJnlLine."Applies-to ID":=PayLine."Apply to ID";
            IF GenJnlLine.Amount<>0 THEN
            GenJnlLine.INSERT;
        
            //Post W/TAX Balancing Entry Goes to Vendor
            LineNo:=LineNo+1000;
            GenJnlLine.INIT;
            GenJnlLine."Journal Template Name":=JTemplate;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Template Name");
            GenJnlLine."Journal Batch Name":=JBatch;
            GenJnlLine.VALIDATE(GenJnlLine."Journal Batch Name");
            GenJnlLine."Source Code":='PAYMENTJNL';
            GenJnlLine."Line No.":=LineNo;
            GenJnlLine."Posting Date":=Payment."Payment Release Date";
            GenJnlLine."Document Type":=GenJnlLine."Document Type"::Payment;
            GenJnlLine."Document No.":=PayLine.No;
            GenJnlLine."External Document No.":=Payments."Cheque No.";
            GenJnlLine."Account Type":=PayLine."Account Type";
            GenJnlLine."Account No.":=PayLine."Account No.";
            GenJnlLine.VALIDATE(GenJnlLine."Account No.");
            GenJnlLine."Currency Code":=Payments."Currency Code";
            GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
            GenJnlLine."Gen. Posting Type":=GenJnlLine."Gen. Posting Type"::" ";
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Posting Type");
            GenJnlLine."Gen. Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Bus. Posting Group");
            GenJnlLine."Gen. Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."Gen. Prod. Posting Group");
            GenJnlLine."VAT Bus. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Bus. Posting Group");
            GenJnlLine."VAT Prod. Posting Group":='';
            GenJnlLine.VALIDATE(GenJnlLine."VAT Prod. Posting Group");
            GenJnlLine.Amount:=PayLine."Withholding Tax Amount";
            GenJnlLine.VALIDATE(GenJnlLine.Amount);
            GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::"G/L Account";
            GenJnlLine."Bal. Account No.":='';
            GenJnlLine.Description:=COPYSTR('W/Tax:' + strText ,1,50);
            GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
            GenJnlLine."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
            GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
            GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
            GenJnlLine.ValidateShortcutDimCode(3,PayLine."Shortcut Dimension 3 Code");
            GenJnlLine.ValidateShortcutDimCode(4,PayLine."Shortcut Dimension 4 Code");
            GenJnlLine."Applies-to Doc. Type":=GenJnlLine."Applies-to Doc. Type"::Invoice;
            GenJnlLine."Applies-to Doc. No.":=PayLine."Apply to";
            GenJnlLine.VALIDATE(GenJnlLine."Applies-to Doc. No.");
            GenJnlLine."Applies-to ID":=PayLine."Apply to ID";
            IF GenJnlLine.Amount<>0 THEN
            GenJnlLine.INSERT;
        
            //EFT
            IF Payments."Pay Mode"=Payments."Pay Mode"::EFT THEN BEGIN
            IF PayLine."Account No."<>'' THEN BEGIN
            /*//BankPayment.SETRANGE(BankPayment."Doc No","No.");
            //IF BankPayment.FIND('-') THEN BankPayment.DELETE;
        
            PayLine.TESTFIELD(PayLine."EFT Bank Account No");
            PayLine.TESTFIELD(PayLine."EFT Branch No.");
            PayLine.TESTFIELD(PayLine."EFT Bank Code");
            PayLine.TESTFIELD(PayLine."EFT Account Name");
        
            BankPayment.INIT;
            BankPayment."Doc No":=Rec."No.";
            BankPayment.Payee:=PayLine."Account No.";
            BankPayment.Amount:="Total Payment Amount"-("Total Witholding Tax Amount"+"Total Retention Amount"+"Total VAT Amount");
            BankPayment."Bank A/C No":=PayLine."Vendor Bank Account";
           // VBank.RESET;
           // VBank.SETRANGE(VBank."Vendor No.",PayLine."Account No.");
          //  VBank.SETRANGE(VBank.Code,PayLine."Vendor Bank Account");
          //  IF VBank.FIND('-') THEN BEGIN
          //  VBank.TESTFIELD(VBank."Bank Branch No.");
          //  VBank.TESTFIELD(VBank."Bank Account No.");
            BankPayment."Bank A/C No":=PayLine."EFT Bank Account No";
            BankPayment."Bank Branch No":=PayLine."EFT Branch No.";
            BankPayment."Bank Code":=PayLine."EFT Bank Code";
            BankPayment."Bank A/C Name":=PayLine."EFT Account Name";
           // END;
            BankPayment.Date:=WorkDate;
            BankPayment.INSERT;*/
            END;
            END;
        
        UNTIL PayLine.NEXT=0;
        
        COMMIT;
        //Post the Journal Lines
        GenJnlLine.RESET;
        GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",JTemplate);
        GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",JBatch);
        //Adjust Gen Jnl Exchange Rate Rounding Balances
           AdjustGenJnl.RUN(GenJnlLine);
        //End Adjust Gen Jnl Exchange Rate Rounding Balances
        
        
        //Before posting if paymode is cheque print the cheque
        IF (Rec."Pay Mode"=Rec."Pay Mode"::Cheque) AND (REC."Cheque Type"=rEC."Cheque Type"::"Computer Check") THEN BEGIN
        DocPrint.PrintCheck(GenJnlLine);
        CODEUNIT.RUN(CODEUNIT::"Adjust Gen. Journal Balance",GenJnlLine);
        //Confirm Cheque printed //Not necessary.
        END;
        
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnlLine);
        
        END;
        GLEntryRec.RESET;
        GLEntryRec.SETRANGE("Document No.",Payments."No.");
        IF GLEntryRec.FINDSET THEN
        BEGIN
        //update header
          Payments.Posted:=TRUE;
          Payments."Date Posted":=WORKDATE;
          Payments."Time Posted":=TIME;
          Payments."Posted By":=USERID;
          Payments.MODIFY;
          IF (Payments."Apply to Document Type"=Payments."Apply to Document Type"::Imprest) OR
           (Payments."Apply to Document Type"=Payments."Apply to Document Type"::"Petty Cash") THEN
          BEGIN
              ImprestHeader.RESET;
              ImprestHeader.SETRANGE(ImprestHeader."No.",Payments."Apply to Document No");
              IF ImprestHeader.FIND('-') THEN BEGIN
              ImprestHeader."Payment Voucher No":=PayLine.No;
              ImprestHeader.Posted:=TRUE;
              ImprestHeader."Date Posted":=WORKDATE;
              ImprestHeader."Time Posted":=TIME;
              ImprestHeader."Posted By":=USERID;
              ImprestHeader.MODIFY;
          END;
        END;
        
          END;

    end;

    procedure UpdateControls()
    begin
            /* IF Status<>Status::Approved THEN BEGIN
             //"Payment Release DateEditable" :=FALSE;
             //PayingBankAccountEditable:=FALSE;
             //CurrForm."Paying Bank Account".EDITABLE:=FALSE;
             //CurrForm."Pay Mode".EDITABLE:=FALSE;
             //CurrForm."Currency Code".EDITABLE:=FALSE;
             "Currency CodeEditable":=FALSE;
             "Cheque No.Editable" :=FALSE;
             "Cheque TypeEditable" :=FALSE;
              PaymodeEditable:=FALSE;
             "Invoice Currency CodeEditable" :=TRUE;
             END ELSE BEGIN
             "Payment Release DateEditable" :=TRUE;
              PaymodeEditable:=TRUE;
             PayingBankAccountEditable:=TRUE;
             //CurrForm."Paying Bank Account".EDITABLE:=TRUE;
             //CurrForm."Pay Mode".EDITABLE:=TRUE;
             IF "Pay Mode"="Pay Mode"::Cheque THEN
               "Cheque TypeEditable" :=TRUE;
             //CurrForm."Currency Code".EDITABLE:=FALSE;
             IF "Cheque Type"<>"Cheque Type"::"Computer Check" THEN
                 "Cheque No.Editable" :=TRUE;
             "Invoice Currency CodeEditable" :=FALSE;
        
        
             END;
        
        
             IF Status=Status::Pending THEN BEGIN
             "Currency CodeEditable" :=FALSE;
             GlobalDimension1CodeEditable :=TRUE;
             "Payment NarrationEditable" :=TRUE;
             ShortcutDimension2CodeEditable :=TRUE;
             PayeeEditable :=TRUE;
             ShortcutDimension3CodeEditable :=TRUE;
             ShortcutDimension4CodeEditable :=TRUE;
             DateEditable :=TRUE;
             PVLinesEditable :=TRUE;
        
        
             END ELSE BEGIN
             "Currency CodeEditable" :=FALSE;
             GlobalDimension1CodeEditable :=FALSE;
             "Payment NarrationEditable" :=FALSE;
             ShortcutDimension2CodeEditable :=FALSE;
             PayeeEditable :=FALSE;
             ShortcutDimension3CodeEditable :=FALSE;
             ShortcutDimension4CodeEditable :=FALSE;
             DateEditable :=FALSE;
             PVLinesEditable :=FALSE;
        
        
        
             END*/

    end;

    procedure LinesExists(): Boolean
    var
        PayLines: Record "Payment Line";
    begin
         HasLines:=FALSE;
         PayLines.RESET;
         PayLines.SETRANGE(PayLines.No,Rec."No.");
          IF PayLines.FIND('-') THEN BEGIN
             HasLines:=TRUE;
             EXIT(HasLines);
          END;
    end;

    procedure AllFieldsEntered(): Boolean
    var
        PayLines: Record "Payment Line";
    begin
        AllKeyFieldsEntered:=TRUE;
         PayLines.RESET;
         PayLines.SETRANGE(PayLines.No,Rec."No.");
          IF PayLines.FIND('-') THEN BEGIN
            REPEAT
             IF (PayLines."Account No."='') OR (PayLines.Amount<=0) THEN
             AllKeyFieldsEntered:=FALSE;
            UNTIL PayLines.NEXT=0;
             EXIT(AllKeyFieldsEntered);
          END;
    end;

    procedure CustomerPayLinesExist(): Boolean
    var
        PayLine: Record "Payment Line";
    begin
        PayLine.RESET;
        PayLine.SETRANGE(PayLine.No,Rec."No.");
        PayLine.SETRANGE(PayLine."Account Type",PayLine."Account Type"::Customer);
        EXIT(PayLine.FINDFIRST);
    end;
}

