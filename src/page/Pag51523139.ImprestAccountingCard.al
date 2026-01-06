page 51523139 "Imprest Accounting Card"
{
    Caption = 'Imprest Accounting';
    PageType = Card;
    SourceTable = "Imprest Surrender Header";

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
                }
                field("Account Name";Rec."Account Name")
                {
                }
                field("Imprest Issue Doc. No";Rec."Imprest Issue Doc. No")
                {
                    Editable = "Imprest Issue Doc. NoEditable";

                    trigger OnValidate()
                    begin
                        ImpSurrCount:=0;
                        Rcpt.RESET;
                        Rcpt.SETRANGE(Rcpt."Imprest Issue Doc. No",Rec."Imprest Issue Doc. No");
                        ImpSurrCount:=Rcpt.COUNT;
                        IF ImpSurrCount > 1 THEN BEGIN
                          ERROR('Multiple Imprest Accounting detected.Kindly ensure only one surrender for each imprest awarded.')
                        //REPEAT
                         // IF (ImprestDetails."Cash Receipt Amount"+ImprestDetails."Actual Spent")<>ImprestDetails.Amount THEN
                            //  ERROR(Txt0001);

                        //UNTIL ImprestDetails.NEXT = 0;
                        END;
                    end;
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
                field("Shortcut Dimension 3 Code";Rec."Shortcut Dimension 3 Code")
                {
                    Editable = true;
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
                    Editable = false;
                }
            }
            part(ImprestLines;"Imprest Surrender Details UP")
            {
                Editable = ImprestLinesEditable;
                SubPageLink = "Surrender Doc No."=FIELD(No);
            }
        }
        area(factboxes)
        {
            systempart(Links;Links)
            {
                Visible = true;
            }
            part(Attachments;"Attachment Factbox")
            {
                Caption = 'Attachments';
                SubPageLink = "Document No."=FIELD(No);
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Image = Approvals;

                    trigger OnAction()
                    begin
                        DocumentType:=DocumentType::"Imprest Surrender";
                       //todo ApprovalEntries.Setfilters(DATABASE::"Imprest Surrender Header",DocumentType,Rec.No);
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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        Txt0001: Label 'Actual Spent and the Cash Receipt Amount should be equal to the amount Issued';
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                       Rec. TESTFIELD(Status,Rec.Status::Open);
                        //First Check whether all amount entered tally
                        //check actual spent
                        Rec.CALCFIELDS("Actual Spent");
                        IF Rec."Actual Spent"=0 THEN
                          ERROR('Kindly Input the Actual spent!');
                        ImprestDetails.RESET;
                        ImprestDetails.SETRANGE(ImprestDetails."Surrender Doc No.",Rec.No);
                        IF ImprestDetails.FIND('-') THEN BEGIN
                        REPEAT

                          IF (ROUND(ImprestDetails."Cash Receipt Amount",0.01)+ROUND(ImprestDetails."Actual Spent",0.01))<>ROUND(ImprestDetails.Amount,0.01) THEN
                              ERROR(Txt0001);

                        UNTIL ImprestDetails.NEXT = 0;
                        END;

                       //Todo IF ApprovalsMgmtCu.CheckImprestSurrenderApprovalsWorkflowEnabled(Rec) THEN
                       //todo  ApprovalsMgmtCu.OnSendImprestSurrenderForApproval(Rec);
                    end;
                }
                action(cancellsApproval)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;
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
                       Rec.TESTFIELD(Status,Rec.Status::"Pending Approval");
                      //todo  IF ApprovalsMgmtCu.CheckImprestSurrenderApprovalsWorkflowEnabled(Rec) THEN
                       //todo   ApprovalsMgmtCu.OnSendImprestSurrenderForApproval(Rec);
                    end;
                }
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
            action("File Attachment")
            {
                Caption = 'File Attachment';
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

    trigger OnDeleteRecord(): Boolean
    begin
        Rec.TESTFIELD(Status,Rec.Status::Open);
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
        Rec."User ID":=USERID;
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
        //TODO Rec."Responsibility Center" := UserMgt.GetPurchasesFilter();
    end;

    trigger OnOpenPage()
    begin

        //TODO IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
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
        
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition","Training Application","Training Evaluation","Recruitment Need",Tender,"Employee Requisition",Imprest,Payment,"Imprest Surrender";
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
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";
        ImpSurrCount: Integer;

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

