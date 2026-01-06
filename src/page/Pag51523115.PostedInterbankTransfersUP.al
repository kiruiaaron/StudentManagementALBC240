

page 51523115 "Posted Interbank Transfers UP"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "InterBank Transfers";
    SourceTableView = WHERE(Posted = CONST(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                }
                field(Date; Rec.Date)
                {
                    Editable = DateEdit;
                }
                field(Status; Rec.Status)
                {
                }
            }
            group("Requesting Details")
            {
                field("Receiving Transfer Type"; Rec."Receiving Transfer Type")
                {
                    Editable = ReceivingTransferTypeEdit;
                }
                field("Reciept Responsibility Center"; Rec."Reciept Responsibility Center")
                {
                    Editable = RecieptResponsibilityCenterEdit;
                }
                field("Receipt Resp Centre"; Rec."Receipt Resp Centre")
                {
                }
                field("Receiving Account"; Rec."Receiving Account")
                {
                    Editable = ReceivingAccountEdit;
                }
                field("Receiving Bank Account Name"; Rec."Receiving Bank Account Name")
                {
                }
                field("Currency Code Destination"; Rec."Currency Code Destination")
                {
                }
                field("Amount 2"; Rec."Amount 2")
                {
                    Editable = Amount2Edit;
                }
                field("Request Amt LCY"; Rec."Request Amt LCY")
                {
                }
                field("Exch. Rate Destination"; Rec."Exch. Rate Destination")
                {
                    Editable = ExchRateDestinationEdit;
                    Visible = ExchRateDestinationVisible;
                }
                field(Remarks; Rec.Remarks)
                {
                    Editable = RemarksEdit;
                }
            }
            group("Source Details")
            {
                field("Source Transfer Type"; Rec."Source Transfer Type")
                {
                    Editable = SourceTransferTypeEdit;
                }
                field("Sending Responsibility Center"; Rec."Sending Responsibility Center")
                {
                    Editable = SendingResponsibilityCenterEdit;
                }
                field("Sending Resp Centre"; Rec."Sending Resp Centre")
                {
                }
                field("Paying Account"; Rec."Paying Account")
                {
                    Editable = PayingAccountEdit;
                }
                field("Paying  Bank Account Name"; Rec."Paying  Bank Account Name")
                {
                }
                field("Currency Code Source"; Rec."Currency Code Source")
                {
                }
                field(Amount; Rec.Amount)
                {
                    Editable = AmountEdit;
                }
                field("Exch. Rate Source"; Rec."Exch. Rate Source")
                {
                    Editable = ExchRateSourceEdit;
                    Visible = ExchRateSourceVisible;
                }
                field("Pay Amt LCY"; Rec."Pay Amt LCY")
                {
                }
                field("External Doc No."; Rec."External Doc No.")
                {
                    Editable = ExternalDocNoEdit;
                }
                field("Transfer Release Date"; Rec."Transfer Release Date")
                {
                    Editable = TransferReleaseDateEdit;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Approvals)
            {
                Caption = 'Approvals';

                trigger OnAction()
                var
                    DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank;
                begin
                    DocumentType := DocumentType::Interbank;
                    //TODO  ApprovalEntries.Setfilters(DATABASE::Table39005983, DocumentType, REC.No);
                    ApprovalEntries.RUN;
                end;
            }
            // separator()
            // {
            // }
            action("Send Approval Request")
            {
                Caption = 'Send Approval Request';
            }
            action("Cancel Approval Request")
            {
                Caption = 'Cancel Approval Request';
            }
            // separator()
            // {
            // }
            action(Print)
            {
                Caption = 'Print';
            }
            // separator()
            // {
            // }
            action("Cancel Document")
            {
                Caption = 'Cancel Document';

                trigger OnAction()
                var
                    Text000: Label 'Are you sure you want to Cancel this Document?';
                    Text001: Label 'You have selected not to Cancel this Document';
                begin

                    REC.TESTFIELD(Status, REC.Status::Approved);
                    IF CONFIRM(Text000, TRUE) THEN BEGIN
                        REC.Status := REC.Status::Cancelled;
                        REC."Cancelled By" := USERID;
                        REC."Date Cancelled" := TODAY;
                        REC."Time Cancelled" := TIME;
                        REC.MODIFY;
                    END ELSE
                        ERROR(Text001);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        IF REC."Currency Code Source" <> '' THEN BEGIN
            ExchRateSourceVisible := TRUE;
        END
        ELSE BEGIN
            ExchRateSourceVisible := FALSE;
        END;

        IF REC."Currency Code Destination" <> '' THEN BEGIN
            ExchRateDestinationVisible := TRUE;
        END
        ELSE BEGIN
            ExchRateDestinationVisible := FALSE;
        END;

        UpdateControl;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        REC.Date := TODAY;
        REC."Inter Bank Template Name" := JTemplate;
        REC."Inter Bank Journal Batch" := JBatch;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        //TODO REC."Reciept Responsibility Center" := UserMgt.GetPurchasesFilter();
        Rec.VALIDATE("Reciept Responsibility Center");
        REC.Status := REC.Status::Pending;
        REC."Created By" := USERID;

        UpdateControl;
    end;

    trigger OnOpenPage()
    begin

        /*  IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
             REC.FILTERGROUP(2);
             REC.SETRANGE("Reciept Responsibility Center", UserMgt.GetPurchasesFilter());
             REC.FILTERGROUP(0);
         END; */ //TODO


        TempBatch.RESET;

        TempBatch.SETRANGE(TempBatch.UserID, USERID);
        IF TempBatch.FIND('-') THEN BEGIN
            JTemplate := TempBatch."Inter Bank Template Name";
            JBatch := TempBatch."Inter Bank Batch Name";
        END;

        /*Check if the user has the batches selected*/
        IF (JTemplate = '') OR (JBatch = '') THEN BEGIN
            ERROR('Please ensure you are setup as an interbank transfer user');
        END;

        /*
       IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
      Rec.FILTERGROUP(2);
         SETRANGE("Reciept Responsibility Center" ,UserMgt.GetPurchasesFilter());
    Rec.FILTERGROUP(0);
       END;
          //Reciept Responsibility Center
          */

    end;

    var
        GenJnlLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TempBatch: Record "Cash Office User Template";
        JTemplate: Code[20];
        JBatch: Code[20];
        PCheck: Codeunit "Posting Check FP";
        Post: Boolean;
        BankAcc: Record 270;
        RegNo: Integer;
        FromNo: Integer;
        ToNo: Integer;
        RegMgt: Codeunit "Register Management";
        JournalPostedSuccessfully: Codeunit "Journal Post Successful";
        RespCenter: Record "Responsibility Center BR";
        UserMgt: Codeunit "User Setup Management BR";
        ApprovalEntries: Page "Approval Entries";
        DateEdit: Boolean;
        ReceivingTransferTypeEdit: Boolean;
        RecieptResponsibilityCenterEdit: Boolean;
        ReceivingAccountEdit: Boolean;
        Amount2Edit: Boolean;
        RemarksEdit: Boolean;
        ExchRateDestinationEdit: Boolean;
        SourceTransferTypeEdit: Boolean;
        SendingResponsibilityCenterEdit: Boolean;
        PayingAccountEdit: Boolean;
        AmountEdit: Boolean;
        ExchRateSourceEdit: Boolean;
        ExternalDocNoEdit: Boolean;
        TransferReleaseDateEdit: Boolean;
        ExchRateSourceVisible: Boolean;
        ExchRateDestinationVisible: Boolean;

    procedure GetDimensionName(var "Code": Code[20]; DimNo: Integer) Name: Text[60]
    var
        GLSetup: Record 98;
        DimVal: Record "Dimension Value";
        Text000: Label 'Are you sure you want to Cancel this Document?';
        Text001: Label 'You have selected not to Cancel this Document';
    begin
        /*Get the global dimension 1 and 2 from the database*/
        Name := '';

        GLSetup.RESET;
        GLSetup.GET();

        DimVal.RESET;
        DimVal.SETRANGE(DimVal.Code, Code);

        IF DimNo = 1 THEN BEGIN
            DimVal.SETRANGE(DimVal."Dimension Code", GLSetup."Global Dimension 1 Code");
        END
        ELSE IF DimNo = 2 THEN BEGIN
            DimVal.SETRANGE(DimVal."Dimension Code", GLSetup."Global Dimension 2 Code");
        END;
        IF DimVal.FIND('-') THEN BEGIN
            Name := DimVal.Name;
        END;

    end;

    procedure UpdateControl()
    begin
        IF REC.Status <> REC.Status::Pending THEN BEGIN
            DateEdit := FALSE;
            ReceivingTransferTypeEdit := FALSE;
            RecieptResponsibilityCenterEdit := FALSE;
            ReceivingAccountEdit := FALSE;
            Amount2Edit := FALSE;
            RemarksEdit := FALSE;
            ExchRateDestinationEdit := FALSE;

        END ELSE BEGIN
            DateEdit := TRUE;
            ReceivingTransferTypeEdit := TRUE;
            RecieptResponsibilityCenterEdit := TRUE;
            ReceivingAccountEdit := TRUE;
            Amount2Edit := TRUE;
            RemarksEdit := TRUE;
            ExchRateDestinationEdit := TRUE;


        END;

        IF Rec.Status = Rec.Status::Approved THEN BEGIN
            SourceTransferTypeEdit := TRUE;
            SendingResponsibilityCenterEdit := TRUE;
            PayingAccountEdit := TRUE;
            AmountEdit := TRUE;
            ExchRateSourceEdit := TRUE;
            ExternalDocNoEdit := TRUE;
            TransferReleaseDateEdit := TRUE;
        END ELSE BEGIN
            SourceTransferTypeEdit := FALSE;
            SendingResponsibilityCenterEdit := FALSE;
            PayingAccountEdit := FALSE;
            AmountEdit := FALSE;
            ExchRateSourceEdit := FALSE;
            ExternalDocNoEdit := FALSE;
            TransferReleaseDateEdit := FALSE;
        END;
    end;
}

