page 51523506 "Imprest Accounting Card-Approv"
{
    Caption = 'Imprest Accounting Approved';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Imprest Surrender Header";
    SourceTableView = WHERE(Status=CONST(Released));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(No;Rec.No)
                {
                    Editable = true;
                }
                field("Surrender Date";Rec."Surrender Date")
                {
                    Editable = "Surrender DateEditable";
                }
                field("Account No.";Rec."Account No.")
                {
                    Editable = "Account No.Editable";
                }
                field("Account Name";Rec."Account Name")
                {
                }
                field("Imprest Issue Doc. No";Rec."Imprest Issue Doc. No")
                {
                    Editable = "Imprest Issue Doc. NoEditable";
                }
                field(Amount;Rec.Amount)
                {
                    Editable = false;
                }
                field("Imprest Issue Date";Rec."Imprest Issue Date")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code";Rec."Global Dimension 1 Code")
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        DimName1:=GetDimensionName(Rec."Global Dimension 1 Code",1);
                    end;
                }
                field("Shortcut Dimension 2 Code";Rec."Shortcut Dimension 2 Code")
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        DimName2:=GetDimensionName(Rec."Shortcut Dimension 2 Code",2);
                    end;
                }
                field("Shortcut Dimension 3 Code";Rec."Shortcut Dimension 3 Code")
                {
                    Editable = false;
                }
                field("Received From";Rec."Received From")
                {
                }
                field(Posted;Rec.Posted)
                {
                    Editable = false;
                }
                field("Date Posted";Rec."Date Posted")
                {
                    Editable = false;
                }
                field(Status;Rec.Status)
                {
                    Editable = false;
                }
                field(Cashier;Rec.Cashier)
                {
                    Editable = false;
                }
                field("User ID";Rec."User ID")
                {
                    Editable = false;
                }
                field("Responsibility Center";Rec."Responsibility Center")
                {
                    Editable = "Responsibility CenterEditable";
                }
                field("Currency Code";Rec."Currency Code")
                {
                    Editable = false;
                }
                field("Actual Spent";Rec."Actual Spent")
                {
                }
            }
            part(ImprestLines;51523140)
            {
                Editable = ImprestLinesEditable;
                SubPageLink = "Surrender Doc No."=FIELD(No);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Approve)
            {
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    IF Rec.Status<>Rec.Status::Open THEN
                    ERROR('The document has already been processed.');

                    IF Rec.Amount<0 THEN
                    ERROR('Amount cannot be less than zero.');

                    IF Rec.Amount=0 THEN
                    ERROR('Please enter amount.');

                    IF CONFIRM('Are you sure you would like to approve the payment?',FALSE)=TRUE THEN BEGIN
                    Rec.Status:=Rec.Status::Released;
                    Rec.MODIFY;
                    MESSAGE('Document approved successfully.');
                    END;
                end;
            }
            group(Functions)
            {
                Caption = 'Functions';
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Image = Approvals;

                    trigger OnAction()
                    begin
                        DocumentType:=DocumentType::ImprestSurrender;
                      //todo  ApprovalEntries.Setfilters(DATABASE::Table39005987,DocumentType,No);
                        ApprovalEntries.RUN;
                    end;
                }
                // separator()
                // {
                // }
                action("Send Approval Request")
                {
                    Caption = 'Send Approval Request';
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    var
                        Txt0001: Label 'Actual Spent and the Cash Receipt Amount should be equal to the amount Issued';
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin

                        //First Check whether all amount entered tally
                        ImprestDetails.RESET;
                        ImprestDetails.SETRANGE(ImprestDetails."Surrender Doc No.",Rec.No);
                        IF ImprestDetails.FIND('-') THEN BEGIN
                        REPEAT
                          IF (ImprestDetails."Cash Receipt Amount"+ImprestDetails."Actual Spent")<>ImprestDetails.Amount THEN
                              ERROR(Txt0001);

                        UNTIL ImprestDetails.NEXT = 0;
                        END;

                        //Release the ImprestSurrender for Approval
                        // IF ApprovalMgt.SendImprestSURRApprovalRequest(Rec) THEN;


                          State:=State::Open;
                         IF Rec.Status<>Rec.Status::Open THEN State:=State::"Pending Approval";
                         DocType:=DocType::ImprestSurrender;
                         CLEAR(tableNo);
                        //todo tableNo:=DATABASE::39005987;
                         //ApprovalMgt.SendApproval(tableNo,Rec.No,DocType,State,'',"Responsibility Center");
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&Open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                        Rec.TESTFIELD(Status,Rec.Status::Released);
                        IF CONFIRM('Are you sure you want to Reopen this document?') THEN
                          BEGIN
                            Rec.Status:=Rec.Status::Open;
                            Rec.MODIFY;

                            END;
                    end;
                }
            }
            action(Post)
            {
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = true;

                trigger OnAction()
                var
                    Txt0001: Label 'Actual Spent and the Cash Receipt Amount should be equal to the amount Issued';
                begin
                    Rec.TESTFIELD(Status,Rec.Status::Released);
                    
                    IF Rec.Posted THEN
                    ERROR('The transaction has already been posted.');
                    
                    //HOW ABOUT WHERE ONE RETURNS ALL THE AMOUNT??
                    //THERE SHOULD BE NO GENJNL ENTRIES BUT REVERSE THE COMMITTMENTS
                    /*CALCFIELDS("Actual Spent");
                    IF "Actual Spent"=0 THEN
                        IF CONFIRM(Text000,TRUE) THEN
                          UpdateforNoActualSpent
                        ELSE
                           ERROR(Text001);
                     */
                      // DELETE ANY LINE ITEM THAT MAY BE PRESENT
                    IF GenledSetup.GET THEN BEGIN
                        GenJnlLine.RESET;
                        GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",GenledSetup."Surrender Template");
                        GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",GenledSetup."Surrender  Batch");
                        GenJnlLine.DELETEALL;
                    END;
                    
                    IF DefaultBatch.GET(GenledSetup."Surrender Template",GenledSetup."Surrender  Batch") THEN BEGIN
                         DefaultBatch.DELETE;
                    END;
                    
                    DefaultBatch.RESET;
                    DefaultBatch."Journal Template Name":=GenledSetup."Surrender Template";
                    DefaultBatch.Name:=GenledSetup."Surrender  Batch";
                    DefaultBatch.INSERT;
                    LineNo:=0;
                    
                    ImprestDetails.RESET;
                    ImprestDetails.SETRANGE(ImprestDetails."Surrender Doc No.",Rec.No);
                    IF ImprestDetails.FIND('-') THEN BEGIN
                    REPEAT
                    //Post Surrender Journal
                    //Compare the amount issued =amount on cash reciecied.
                    //Created new field for zero spent
                    //
                    
                    //ImprestDetails.TESTFIELD("Actual Spent");
                    //ImprestDetails.TESTFIELD("Actual Spent");
                    IF (ImprestDetails."Cash Receipt Amount"+ImprestDetails."Actual Spent")<>ImprestDetails.Amount THEN
                       ERROR(Txt0001);
                    
                    Rec.TESTFIELD("Global Dimension 1 Code");
                    
                    LineNo:=LineNo+1000;
                    GenJnlLine.INIT;
                    GenJnlLine."Journal Template Name":=GenledSetup."Surrender Template";
                    GenJnlLine."Journal Batch Name":=GenledSetup."Surrender  Batch";
                    GenJnlLine."Line No.":=LineNo;
                    GenJnlLine."Source Code":='PAYMENTJNL';
                    GenJnlLine."Account Type":=GenJnlLine."Account Type"::"G/L Account";
                    GenJnlLine."Account No.":=ImprestDetails."Account No:";
                    GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                    //Set these fields to blanks
                    GenJnlLine."Posting Date":=Rec."Surrender Date";
                    GenJnlLine."Gen. Posting Type":=GenJnlLine."Gen. Posting Type"::" ";
                    GenJnlLine.VALIDATE("Gen. Posting Type");
                    GenJnlLine."Gen. Bus. Posting Group":='';
                    GenJnlLine.VALIDATE("Gen. Bus. Posting Group");
                    GenJnlLine."Gen. Prod. Posting Group":='';
                    GenJnlLine.VALIDATE("Gen. Prod. Posting Group");
                    GenJnlLine."VAT Bus. Posting Group":='';
                    GenJnlLine.VALIDATE("VAT Bus. Posting Group");
                    GenJnlLine."VAT Prod. Posting Group":='';
                    GenJnlLine.VALIDATE("VAT Prod. Posting Group");
                    GenJnlLine."Document No.":=Rec.No;
                    
                    ImprestReq.RESET;
                    ImprestReq.SETRANGE("No.",Rec."Imprest Issue Doc. No");
                    ImprestReq.SETRANGE(Posted,TRUE);
                    IF ImprestReq.FIND('-') THEN
                    GenJnlLine."External Document No.":=ImprestReq."Payment Voucher No";
                    
                    GenJnlLine.Amount:=ImprestDetails."Actual Spent";
                    GenJnlLine.VALIDATE(GenJnlLine.Amount);
                    GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::Customer;
                    GenJnlLine."Bal. Account No.":=ImprestDetails."Imprest Holder";
                    //CALCFIELDS("Imp Purpose");
                    //GenJnlLine.Description:=COPYSTR("Imp Purpose",1,30);
                    GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
                    GenJnlLine."Currency Code":=Rec."Currency Code";
                    GenJnlLine.VALIDATE("Currency Code");
                    //Take care of Currency Factor
                      GenJnlLine."Currency Factor":=Rec."Currency Factor";
                      GenJnlLine.VALIDATE("Currency Factor");
                    
                    GenJnlLine."Shortcut Dimension 1 Code":=Rec."Global Dimension 1 Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
                    GenJnlLine."Shortcut Dimension 2 Code":=Rec."Shortcut Dimension 2 Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
                    GenJnlLine.ValidateShortcutDimCode(3,Rec."Shortcut Dimension 3 Code");
                    GenJnlLine.ValidateShortcutDimCode(4,Rec."Shortcut Dimension 4 Code");
                    
                    //Application of Surrender entries
                    IF GenJnlLine."Bal. Account Type"=GenJnlLine."Bal. Account Type"::Customer THEN BEGIN
                    //GenJnlLine."Applies-to Doc. Type":=GenJnlLine."Applies-to Doc. Type"::Invoice;
                    //GenJnlLine."Applies-to Doc. No.":="Actual Spent";
                    GenJnlLine.VALIDATE(GenJnlLine."Applies-to Doc. No.");
                    GenJnlLine."Applies-to ID":=Rec."Apply to ID";
                    
                    END;
                    
                    IF GenJnlLine.Amount<>0 THEN
                    GenJnlLine.INSERT;
                    /*
                    //Post Cash Surrender
                    IF ImprestDetails."Cash Receipt Amount">0 THEN BEGIN
                     IF ImprestDetails."Bank/Petty Cash"='' THEN
                       ERROR('Select a Bank Code where the Cash Surrender will be posted');
                    LineNo:=LineNo+1000;
                    GenJnlLine.INIT;
                    GenJnlLine."Journal Template Name":=GenledSetup."Surrender Template";
                    GenJnlLine."Journal Batch Name":=GenledSetup."Surrender  Batch";
                    GenJnlLine."Line No.":=LineNo;
                    GenJnlLine."Account Type":=GenJnlLine."Account Type"::Customer;
                    GenJnlLine."Account No.":=ImprestDetails."Imprest Holder";
                    GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                    //Set these fields to blanks
                    GenJnlLine."Gen. Posting Type":=GenJnlLine."Gen. Posting Type"::" ";
                    GenJnlLine.VALIDATE("Gen. Posting Type");
                    GenJnlLine."Gen. Bus. Posting Group":='';
                    GenJnlLine.VALIDATE("Gen. Bus. Posting Group");
                    GenJnlLine."Gen. Prod. Posting Group":='';
                    GenJnlLine.VALIDATE("Gen. Prod. Posting Group");
                    GenJnlLine."VAT Bus. Posting Group":='';
                    GenJnlLine.VALIDATE("VAT Bus. Posting Group");
                    GenJnlLine."VAT Prod. Posting Group":='';
                    GenJnlLine.VALIDATE("VAT Prod. Posting Group");
                    GenJnlLine."Posting Date":="Surrender Date";
                    GenJnlLine."Document No.":=No;
                    GenJnlLine.Amount:=-ImprestDetails."Cash Receipt Amount";
                    GenJnlLine.VALIDATE(GenJnlLine.Amount);
                    GenJnlLine."Currency Code":="Currency Code";
                    GenJnlLine.VALIDATE("Currency Code");
                    //Take care of Currency Factor
                      GenJnlLine."Currency Factor":="Currency Factor";
                      GenJnlLine.VALIDATE("Currency Factor");
                    
                    GenJnlLine."Bal. Account Type":=GenJnlLine."Bal. Account Type"::"Bank Account";
                    GenJnlLine."Bal. Account No.":=ImprestDetails."Bank/Petty Cash";
                    GenJnlLine.Description:='Imprest Surrender by staff';
                    GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
                    GenJnlLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
                    GenJnlLine."Shortcut Dimension 2 Code":="Shortcut Dimension 2 Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
                    //GenJnlLine.ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
                    //GenJnlLine.ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
                    GenJnlLine."Applies-to ID":=ImprestDetails."Imprest Holder";
                    
                    //Application of Surrender entries
                    IF GenJnlLine."Account Type"=GenJnlLine."Account Type"::Customer THEN BEGIN
                    //GenJnlLine."Applies-to Doc. Type":=GenJnlLine."Applies-to Doc. Type"::Invoice;
                    GenJnlLine."Applies-to Doc. No.":="PV No";
                    GenJnlLine.VALIDATE(GenJnlLine."Applies-to Doc. No.");
                    GenJnlLine."Applies-to ID":="Apply to ID";
                    
                    IF GenJnlLine.Amount<>0 THEN
                    GenJnlLine.INSERT;
                    
                    END;
                    END;
                    //End Post Surrender Journal
                     */
                    UNTIL ImprestDetails.NEXT=0;
                    //Post Entries
                      GenJnlLine.RESET;
                      GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",GenledSetup."Surrender Template");
                      GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",GenledSetup."Surrender  Batch");
                    //Adjust Gen Jnl Exchange Rate Rounding Balances
                       AdjustGenJnl.RUN(GenJnlLine);
                    //End Adjust Gen Jnl Exchange Rate Rounding Balances
                    
                    //GenerateReceipt();
                    
                      CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnlLine);
                    END;
                    
                    //IF JournalPostSuccessful.PostedSuccessfully THEN BEGIN
                        Rec.Posted:=TRUE;
                        Rec.Posted:=TRUE;
                        Rec."Date Posted":=WORKDATE;
                        Rec."Time Posted":=TIME;
                        Rec."Posted By":=USERID;
                        Rec.MODIFY;
                    //Tag the Source Imprest Requisition as Surrendered
                       ImprestReq.RESET;
                       ImprestReq.SETRANGE(ImprestReq."No.",Rec."Imprest Issue Doc. No");
                       IF ImprestReq.FIND('-') THEN BEGIN
                         ImprestReq."Surrender Status":=ImprestReq."Surrender Status"::Full;
                         ImprestReq.MODIFY;
                       END;
                    
                    //End Tag
                     //Post Committment Reversals
                    Doc_Type:=Doc_Type::Imprest;
                    BudgetControl.ReverseEntries(Doc_Type,Rec."Imprest Issue Doc. No");
                    //END;

                end;
            }
            action(Print)
            {
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETFILTER(No,Rec.No);
                    REPORT.RUN(39005480,TRUE,TRUE,Rec);
                    Rec.RESET;
                end;
            }
            action("Print Accounting")
            {
                Caption = 'Print Accounting';
                Image = Print;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
            }
            action(Attachments)
            {
                Caption = 'Attachments';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
               //todo RunPageLink = "Document No."=FIELD(No);
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        
        DimName1:=GetDimensionName(Rec."Global Dimension 1 Code",1);
        DimName2:=GetDimensionName(Rec."Shortcut Dimension 2 Code",2);
        AccountName:=GetCustName(Rec."Account No.");
        /*
        IF Status<>Status::Pending THEN
           CurrForm.EDITABLE:=FALSE
        ELSE
           CurrForm.EDITABLE:=TRUE;
        */

    end;

    trigger OnInit()
    begin
        ImprestLinesEditable := TRUE;
        "Responsibility CenterEditable" := TRUE;
        "Imprest Issue Doc. NoEditable" := TRUE;
        "Account No.Editable" := TRUE;
        "Surrender DateEditable" := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
          Rec. "User ID":=USERID;
          Rcpt.RESET;
          Rcpt.SETRANGE(Rcpt.Posted,FALSE);
          Rcpt.SETRANGE(Rcpt.Cashier,USERID);
          IF Rcpt.COUNT >0 THEN
            BEGIN
              IF CONFIRM('There are still some unposted imprest Surrenders. Continue?',FALSE)=FALSE THEN
                BEGIN
                  ERROR('There are still some unposted imprest Surrenders. Please utilise them first');
                END;
            END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
         //todoRec."Responsibility Center" := UserMgt.GetPurchasesFilter();
    end;

    trigger OnOpenPage()
    begin

        //Todo IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
        //   Rec.FILTERGROUP(2);
        //   Rec.SETRANGE("Responsibility Center" ,UserMgt.GetPurchasesFilter());
        //   Rec.FILTERGROUP(0);
        // END;
        AccountName:=GetCustName(Rec."Account No.");
    end;

    var
        Rcpt: Record "Imprest Surrender Header";
        ApprovalEntries: Page "Approval Entries";
        RecPayTypes: Record "Receipts and Payment Types";
        TarriffCodes: Record "Tariff Codes q";
        GenJnlLine: Record "Gen. Journal Line";
        DefaultBatch: Record "Gen. Journal Batch";
        CashierLinks: Record "Cash Office User Template";
        LineNo: Integer;
        NextEntryNo: Integer;
        CommitNo: Integer;
        ImprestDetails: Record "Imprest Surrender Details";
        EntryNo: Integer;
        GLAccount: Record "G/L Account";
        IsImprest: Boolean;
        ImprestRequestDet: Record "Payments-Users";
        GenledSetup: Record "Cash Office Setup";
        ImprestAmt: Decimal;
        DimName1: Text[80];
        DimName2: Text[80];
        CashPaymentLine: Record "Cash Payment Line q";
        PaymentLine: Record "Payment Line";
        CurrSurrDocNo: Code[20];
        JournalPostSuccessful: Codeunit "Journal Post Successful";
        Commitments: Record "Budgetary Control Setup";
        BCSetup: Record "Budgetary Control Setup";
        BudgetControl: Codeunit "Budgetary Control";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        ImprestReq: Record "Imprest Header";
        UserMgt: Codeunit "User Setup Management BR";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender;
        HasLines: Boolean;
        AllKeyFieldsEntered: Boolean;
        AccountName: Text[100];
        Text000: Label 'You have not specified the Actual Amount Spent. This document will only reverse the committment and you will have to receipt the total amount returned.';
        Text001: Label 'Document Not Posted';
        AdjustGenJnl: Codeunit "Adjust Gen. Journal Balance";
        ImprestSurrHeader: Record "Imprest Surrender Header";
        LastNo: Code[20];
        GenSetUp: Record "Cash Office Setup";
        "No. Series Line": Record 309;
        BankRec: Record "Bank Account";
        
        "Surrender DateEditable": Boolean;
        
        "Account No.Editable": Boolean;
        
        "Imprest Issue Doc. NoEditable": Boolean;
        
        "Responsibility CenterEditable": Boolean;
        
        ImprestLinesEditable: Boolean;
        Text19053222: Label 'Enter Advance Accounting Details below';

    procedure GetDimensionName(var "Code": Code[20];DimNo: Integer) Name: Text[60]
    var
        GLSetup: Record "General Ledger Setup";
        DimVal: Record "Dimension Value";
    begin
        /*Get the global dimension 1 and 2 from the database*/
        Name:='';
        
        GLSetup.RESET;
        GLSetup.GET();
        
        DimVal.RESET;
        DimVal.SETRANGE(DimVal.Code,Code);
        
        IF DimNo=1 THEN
          BEGIN
            DimVal.SETRANGE(DimVal."Dimension Code",GLSetup."Global Dimension 1 Code"  );
          END
        ELSE IF DimNo=2 THEN
          BEGIN
            DimVal.SETRANGE(DimVal."Dimension Code",GLSetup."Global Dimension 2 Code");
          END;
        IF DimVal.FIND('-') THEN
          BEGIN
            Name:=DimVal.Name;
          END;

    end;

    procedure UpdateControl()
    begin
          IF Rec.Status<>Rec.Status::Open THEN BEGIN
           "Surrender DateEditable" :=FALSE;
           "Account No.Editable" :=FALSE;
           "Imprest Issue Doc. NoEditable" :=FALSE;
           "Responsibility CenterEditable" :=FALSE;
           ImprestLinesEditable :=FALSE;
          END ELSE BEGIN
           "Surrender DateEditable" :=TRUE;
           "Account No.Editable" :=TRUE;
           "Imprest Issue Doc. NoEditable" :=TRUE;
           "Responsibility CenterEditable" :=TRUE;
           ImprestLinesEditable :=TRUE;

          END;
    end;

    procedure GetCustName(No: Code[20]) Name: Text[100]
    var
        Cust: Record Customer;
    begin
        Name:='';
        IF Cust.GET(No) THEN
           Name:=Cust.Name;
           EXIT(Name);
    end;

    procedure UpdateforNoActualSpent()
    begin
          Rec.Posted:=TRUE;
        //todo  Rec.Status:=Rec.Status::"4";
          Rec."Date Posted":=WORKDATE;
          Rec."Time Posted":=TIME;
          Rec."Posted By":=USERID;
          Rec.MODIFY;
        //Tag the Source Imprest Requisition as Surrendered
           ImprestReq.RESET;
           ImprestReq.SETRANGE(ImprestReq."No.",Rec."Imprest Issue Doc. No");
           IF ImprestReq.FIND('-') THEN BEGIN
             ImprestReq."Surrender Status":=ImprestReq."Surrender Status"::Full;
             ImprestReq.MODIFY;
           END;
        //End Tag
        //Post Committment Reversals
        Doc_Type:=Doc_Type::Imprest;
        BudgetControl.ReverseEntries(Doc_Type,Rec."Imprest Issue Doc. No");
    end;

    procedure CompareAllAmounts()
    begin
    end;
}

