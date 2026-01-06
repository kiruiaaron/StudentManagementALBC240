
page 51523113 "Bank & Cash Transfer Reques UP"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "InterBank Transfers";
    SourceTableView = WHERE(Posted = CONST(false),
                            Status = FILTER(<> Cancelled));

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
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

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
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.TESTFIELD("Request Amt LCY");

                    //IF ApprovalMgt.SendInterbankapprovalRequest(Rec) THEN;
                end;
            }
            action("Cancel Approval Request")
            {
                Caption = 'Cancel Approval Request';
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    // IF ApprovalMgt.CancelInterbankApprovalRequest(Rec,TRUE,TRUE) THEN;
                end;
            }
            // separator()
            // {
            // }
            action(Post)
            {
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    TempBatch.RESET;
                    TempBatch.SETRANGE(TempBatch.UserID, USERID);
                    IF TempBatch.FIND('-') THEN BEGIN
                        Rec."Inter Bank Template Name" := TempBatch."Inter Bank Template Name";
                        Rec."Inter Bank Journal Batch" := TempBatch."Inter Bank Batch Name";
                    END;

                    Rec.TESTFIELD(Status, REC.Status::Approved);
                    Rec.TESTFIELD("Transfer Release Date");

                    //Check whether the two LCY amounts are same
                    IF Rec."Request Amt LCY" <> Rec."Pay Amt LCY" THEN
                        ERROR('The [Requested Amount in LCY: %1] should be same as the [Paid Amount in LCY: %2]', Rec."Request Amt LCY", Rec."Pay Amt LCY");

                    //get the source account balance from the database table
                    BankAcc.RESET;
                    BankAcc.SETRANGE(BankAcc."No.", Rec."Paying Account");
                    //BankAcc.SETRANGE(BankAcc.Test,BankAcc.Test::"1");
                    IF BankAcc.FINDFIRST THEN BEGIN
                        BankAcc.CALCFIELDS(BankAcc.Balance);
                        Rec."Current Source A/C Bal." := BankAcc.Balance;
                        IF (Rec."Current Source A/C Bal." - Rec.Amount) < 0 THEN BEGIN
                            ERROR('The transaction will result in a negative balance in a CASH ACCOUNT.');
                        END;
                    END;
                    IF Rec.Amount = 0 THEN BEGIN
                        ERROR('Please ensure Amount to Transfer is entered');
                    END;
                    /*Check if the user's batch has any records within it*/
                    GenJnlLine.RESET;
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", Rec."Inter Bank Template Name");
                    GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", Rec."Inter Bank Journal Batch");
                    GenJnlLine.DELETEALL;

                    LineNo := 1000;
                    /*Insert the new lines to be updated*/
                    GenJnlLine.INIT;
                    /*Insert the lines*/
                    GenJnlLine."Line No." := LineNo;
                    GenJnlLine."Source Code" := 'PAYMENTJNL';
                    GenJnlLine."Journal Template Name" := Rec."Inter Bank Template Name";
                    GenJnlLine."Journal Batch Name" := Rec."Inter Bank Journal Batch";
                    GenJnlLine."Posting Date" := Rec."Transfer Release Date";
                    GenJnlLine."Document No." := Rec.No;
                    IF Rec."Receiving Transfer Type" = Rec."Receiving Transfer Type"::"Intra-Company" THEN BEGIN
                        GenJnlLine."Account Type" := GenJnlLine."Account Type"::"Bank Account";
                    END
                    ELSE IF Rec."Receiving Transfer Type" = Rec."Receiving Transfer Type"::"Inter-Company" THEN BEGIN
                        GenJnlLine."Account Type" := GenJnlLine."Account Type"::"IC Partner";
                    END;
                    GenJnlLine."Account No." := Rec."Receiving Account";
                    GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                    GenJnlLine.Description := 'Inter-Bank Transfer Ref No:' + FORMAT(Rec.No);
                    GenJnlLine."Shortcut Dimension 1 Code" := Rec."Receiving Depot Code";
                    GenJnlLine."Shortcut Dimension 2 Code" := Rec."Receiving Department Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
                    GenJnlLine.ValidateShortcutDimCode(3, Rec."Shortcut Dimension 3 Code1");
                    GenJnlLine.ValidateShortcutDimCode(4, Rec."Shortcut Dimension 4 Code1");
                    GenJnlLine."External Document No." := Rec."External Doc No.";
                    GenJnlLine.Description := Rec.Remarks;
                    IF Rec.Remarks = '' THEN BEGIN GenJnlLine.Description := 'Inter-Bank Transfer Ref No:' + FORMAT(Rec.No); END;
                    GenJnlLine."Currency Code" := Rec."Currency Code Destination";
                    GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
                    IF Rec."Currency Code Destination" <> '' THEN BEGIN
                        GenJnlLine."Currency Factor" := Rec."Exch. Rate Destination";//"Reciprical 2";
                        GenJnlLine.VALIDATE(GenJnlLine."Currency Factor");
                    END;
                    GenJnlLine.Amount := REc."Amount 2";
                    GenJnlLine.VALIDATE(GenJnlLine.Amount);
                    GenJnlLine.INSERT;


                    GenJnlLine.INIT;
                    /*Insert the lines*/
                    GenJnlLine."Line No." := LineNo + 1;
                    GenJnlLine."Source Code" := 'PAYMENTJNL';
                    GenJnlLine."Journal Template Name" := Rec."Inter Bank Template Name";
                    GenJnlLine."Journal Batch Name" := Rec."Inter Bank Journal Batch";
                    GenJnlLine."Posting Date" := REC."Transfer Release Date";
                    GenJnlLine."Document No." := Rec.No;
                    IF Rec."Source Transfer Type" = Rec."Source Transfer Type"::"Intra-Company" THEN BEGIN
                        GenJnlLine."Account Type" := GenJnlLine."Account Type"::"Bank Account";
                    END
                    ELSE IF Rec."Source Transfer Type" = Rec."Source Transfer Type"::"Inter-Company" THEN BEGIN
                        GenJnlLine."Account Type" := GenJnlLine."Account Type"::"IC Partner";
                    END;


                    GenJnlLine."Account No." := Rec."Paying Account";
                    GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                    GenJnlLine."Shortcut Dimension 1 Code" := Rec."Source Depot Code";
                    GenJnlLine."Shortcut Dimension 2 Code" := Rec."Source Department Code";
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
                    GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
                    GenJnlLine.ValidateShortcutDimCode(3, Rec."Shortcut Dimension 3 Code");
                    GenJnlLine.ValidateShortcutDimCode(4, Rec."Shortcut Dimension 4 Code");
                    GenJnlLine."External Document No." := Rec."External Doc No.";
                    GenJnlLine.Description := Rec.Remarks;
                    IF Rec.Remarks = '' THEN BEGIN GenJnlLine.Description := 'Inter-Bank Transfer Ref No:' + FORMAT(Rec.No); END;
                    GenJnlLine."Currency Code" := Rec."Currency Code Source";
                    GenJnlLine.VALIDATE(GenJnlLine."Currency Code");
                    IF Rec."Currency Code Source" <> '' THEN BEGIN
                        GenJnlLine."Currency Factor" := REc."Exch. Rate Source";//"Reciprical 1";
                        GenJnlLine.VALIDATE(GenJnlLine."Currency Factor");
                    END;
                    GenJnlLine.Amount := -Rec.Amount;
                    GenJnlLine.VALIDATE(GenJnlLine.Amount);
                    GenJnlLine.INSERT;
                    Post := FALSE;
                    CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnlLine);
                    Post := JournalPostedSuccessfully.PostedSuccessfully();

                    IF Post THEN BEGIN
                        REC.Posted := TRUE;
                        REC."Date Posted" := TODAY;
                        REC."Time Posted" := TIME;
                        REC."Posted By" := USERID;
                        REC.MODIFY;
                        MESSAGE('The Journal Has Been Posted Successfully');
                    END;

                end;
            }
            action(Print)
            {
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    REC.RESET;
                    REC.SETRANGE(No, REC.No);
                    REPORT.RUN(39006009, TRUE, TRUE, Rec);
                    REC.RESET;
                end;
            }
            // separator()
            // {
            // }
            action("Cancel Document")
            {
                Caption = 'Cancel Document';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;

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

        //TODO  REC."Reciept Responsibility Center" := UserMgt.GetPurchasesFilter();
        Rec.VALIDATE("Reciept Responsibility Center");
        REC.Status := REC.Status::Pending;
        REC."Created By" := USERID;

        UpdateControl;
    end;

    trigger OnOpenPage()
    begin
        /* IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
            REC.FILTERGROUP(2);
            REC.SETRANGE("Reciept Responsibility Center", UserMgt.GetPurchasesFilter());
            REC.FILTERGROUP(0);
        END; *///TODO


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

