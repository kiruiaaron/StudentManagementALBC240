

page 51523136 "Imprest Request Card"
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Imprest Header";
  

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    Editable = DateEditable;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Function Name"; Rec."Function Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {

                    trigger OnValidate()
                    begin
                        IF Rec."Shortcut Dimension 3 Code" = 'GRADUATION' THEN BEGIN
                            MemoEditable := FALSE;
                            GradMemoEditable := TRUE;
                            Rec."Memo No." := '';
                        END ELSE BEGIN
                            MemoEditable := TRUE;
                            GradMemoEditable := FALSE;
                            Rec."Graduation Memo No." := '';
                        END;
                    end;
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field("Account Type"; Rec."Account Type")
                {
                    Editable = false;
                }
                field("Account No."; Rec."Account No.")
                {
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                }
                field(Payee; Rec.Payee)
                {
                    Editable = true;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Editable = "Currency CodeEditable";
                    Enabled = false;
                    Visible = false;
                }
                field("Paying Bank Account"; Rec."Paying Bank Account")
                {
                    Editable = "Paying Bank AccountEditable";
                    Visible = false;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Purpose; Rec.Purpose)
                {
                }
                field("Memo No."; Rec."Memo No.")
                {
                    Editable = MemoEditable;
                }
                field("Graduation Memo No."; Rec."Graduation Memo No.")
                {
                    Editable = GradMemoEditable;
                }
                field("Is Travel"; Rec."Is Travel")
                {

                    trigger OnValidate()
                    begin
                        IF Rec."Is Travel" THEN
                            IsTravelGroupVisible := TRUE
                        ELSE
                            IsTravelGroupVisible := FALSE;
                    end;
                }
                group("Payment Details")
                {
                    Caption = 'Payment Details';
                    field("Mode of Payment"; Rec."Mode of Payment")
                    {

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            CurrPage.UPDATE;
                        end;

                        trigger OnValidate()
                        begin
                            CurrPage.UPDATE;
                        end;
                    }
                    field("Paying Mobile Phone No."; Rec."Paying Mobile Phone No.")
                    {
                        Enabled = MobileEditable;
                    }
                    field("Customer Bank Account No."; Rec."Customer Bank Account No.")
                    {
                        Caption = 'Bank Account No.';
                        Editable = BankAccEditable;
                    }
                }
                group("Travel Details")
                {
                    Caption = 'Travel Details';
                    Visible = IsTravelGroupVisible;
                    field("Location Type"; Rec."Location Type")
                    {
                    }
                    field(Grade; Rec.Grade)
                    {
                    }
                    field(Designation; Rec.Designation)
                    {
                    }
                    field("Nature of Business"; Rec."Nature of Business")
                    {
                    }
                    field("Date Commenced"; Rec."Date Commenced")
                    {
                    }
                    field("Date Resumed Duty"; Rec."Date Resumed Duty")
                    {
                    }
                    field("Contact Person Code"; Rec."Contact Person Code")
                    {
                        Visible = false;
                    }
                    field("Contact Person Name"; Rec."Contact Person Name")
                    {
                    }
                    field("Contact Person Designation"; Rec."Contact Person Designation")
                    {
                    }
                    field("Contact Person Telephone"; Rec."Contact Person Telephone")
                    {
                    }
                }
                field("Pending  Approvals"; Rec."Pending  Approvals")
                {
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Pv Created"; Rec."Pv Created")
                {
                }
                field("Total Net Amount"; Rec."Total Net Amount")
                {
                }
                field("Total Net Amount LCY"; Rec."Total Net Amount LCY")
                {
                }
                field("Payment Release Date"; Rec."Payment Release Date")
                {
                    Caption = 'Payment Release Date';
                    Editable = "Payment Release DateEditable";
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                    Editable = "Pay ModeEditable";
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    Visible = false;
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                    Caption = 'Cheque/EFT No.';
                    Editable = "Cheque No.Editable";
                }
                field("No of Approvals"; Rec."No of Approvals")
                {
                }
                field("Payment Voucher No"; Rec."Payment Voucher No")
                {
                    Editable = false;
                }
            }
            part(PVLines; "Imprest Request Lines")
            {
                SubPageLink = No = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                Visible = true;
            }
            part(Attachments; "Attachment Factbox")
            {
                Caption = 'Attachments';
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Approval)
            {
                Caption = 'Approval';
                action("File Attachment")
                {
                    Caption = 'File Attachment';
                    Image = Documents;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Attachments;
                   //todo RunPageLink = "Document No." = FIELD("No.");
                }
                action(Approve)
                {
                    ApplicationArea = Suite;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = Suite;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = Suite;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = Suite;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                        //ApprovalsMgmt.CheckSalaryAdvanceApprovalsWorkflowEnabled(Rec);
                        /*
                         CLEAR(ApprovalCommentsPg);
                        ApprovalCommentLine.RESET;
                        ApprovalCommentLine.SETRANGE("Record ID to Approve",Rec.RECORDID);
                        IF ApprovalCommentLine.FINDSET THEN BEGIN
                          ApprovalCommentsPg.SETTABLEVIEW(ApprovalCommentLine);
                        ApprovalCommentsPg.RUNMODAL;
                        END;
                        */

                    end;
                }
            }
            group("&Functions")
            {
                Caption = '&Functions';
                action(sendApproval)
                {
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                        IF NOT LinesExists THEN
                            ERROR('There are no Lines created for this Document');

                        IF NOT AllFieldsEntered THEN
                            ERROR('Some of the Key Fields on the Lines:[ACCOUNT NO.,AMOUNT] Have not been Entered please RECHECK your entries');

                        //Ensure No Items That should be committed that are not
                        IF LinesCommitmentStatus THEN
                            ERROR('There are some lines that have not been committed');

                        //Release the Imprest for Approval

                        //check mandatory fields
                        IF Rec."Is Travel" THEN BEGIN
                            Rec.TESTFIELD("Nature of Business");
                            Rec.TESTFIELD("Date Commenced");
                            Rec.TESTFIELD("Contact Person Name");
                            REC.TESTFIELD("Date Resumed Duty");
                            Rec.TESTFIELD("Contact Person Telephone");
                            REc.TESTFIELD(Purpose);
                        END;

                        Rec.TESTFIELD(Purpose);
                        /*IF "Mode of Payment"="Mode of Payment"::" " THEN
                         ERROR('Select the Mode of Payment Either Bank Transfer or Mpesa');*/ //JKN Bank Integration

                        // IF ApprovalMgt.CheckImprestRequisitionApprovalsWorkflowEnabled(Rec) THEN
                        //     ApprovalMgt.OnSendImprestRequisitionForApproval(Rec);//todo

                    end;
                }
                action(cancellsApproval)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                        // DocType:=DocType::Imprest;
                        // showmessage:=TRUE;
                        // ManualCancel:=TRUE;
                        // CLEAR(tableNo);
                        // tableNo:=DATABASE::Table39006234;

                        // IF ApprovalMgt.CheckImprestRequisitionApprovalsWorkflowEnabled(Rec) THEN
                        //todo ApprovalMgt.OnCancelImprestRequisitionApprovalRequest(Rec);
                    end;
                }
                // separator()
                // {
                // }//todo
                action("Check Budgetary Availability")
                {
                    Caption = 'Check Budgetary Availability';
                    Image = CheckLedger;
                    Promoted = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        BCSetup: Record "Budgetary Control Setup";
                    begin

                        BCSetup.GET;
                        IF NOT BCSetup.Mandatory THEN
                            EXIT;

                        IF NOT LinesExists THEN
                            ERROR('There are no Lines created for this Document');

                        IF NOT AllFieldsEntered THEN
                            ERROR('Some of the Key Fields on the Lines:[ACCOUNT NO.,AMOUNT] Have not been Entered please RECHECK your entries');

                        //First Check whether other lines are already committed.
                        /*  Commitments.RESET;
                          Commitments.SETRANGE(Commitments."Document Type",Commitments."Document Type"::Imprest);
                          Commitments.SETRANGE(Commitments."Document No.", Rec."No.");
                          IF Commitments.FIND('-') THEN BEGIN
                            IF CONFIRM('Lines in this Document appear to be committed do you want to re-commit?',FALSE)=FALSE THEN BEGIN EXIT END;
                          Commitments.RESET;
                          Commitments.SETRANGE(Commitments."Document Type",Commitments."Document Type"::Imprest);
                          Commitments.SETRANGE(Commitments."Document No.", Rec."No.");
                          Commitments.DELETEALL;
                         END;*/

                        CheckBudgetAvail.CheckImprest(Rec);

                    end;
                }
                action("Cancel Budget Commitment")
                {
                    Caption = 'Cancel Budget Commitment';
                    Image = CancelledEntries;
                    Promoted = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Do you Wish to Cancel the Commitment entries for this document', FALSE) = FALSE THEN BEGIN EXIT END;

                        /*Commitments.RESET;
                        Commitments.SETRANGE(Commitments."Document Type",Commitments."Document Type"::Imprest);
                        Commitments.SETRANGE(Commitments."Document No.", Rec."No.");
                        Commitments.DELETEALL;*/

                        PayLine.RESET;
                        PayLine.SETRANGE(PayLine.No, Rec."No.");
                        IF PayLine.FIND('-') THEN BEGIN
                            REPEAT
                                PayLine.Committed := FALSE;
                                PayLine.MODIFY;
                            UNTIL PayLine.NEXT = 0;
                        END;

                    end;
                }
            }
        }
        area(navigation)
        {
            action(Approvals)
            {
                Caption = 'Approvals';
                Image = Approvals;
                Promoted = true;

                trigger OnAction()
                begin
                    DocumentType := DocumentType::Imprest;
                    //todo  ApprovalEntries.Setfilters(DATABASE::Table39006234, DocumentType, Rec."No.");
                    ApprovalEntries.RUN;
                end;
            }
        }
        area(reporting)
        {
            action("Travel Form")
            {
                Caption = 'Travel Form';
                Image = Form;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE("No.", Rec."No.");
                    RptTravelRequisitionReport.SETTABLEVIEW(Rec);
                    RptTravelRequisitionReport.RUN;
                end;
            }
            action("Memo Report")
            {
                Caption = 'Memo Report';
                Image = Reminder;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    MemoHeaderRec.RESET;
                    IF Rec."Memo No." <> '' THEN
                        MemoHeaderRec.SETRANGE("No.", Rec."Memo No.") ELSE
                        MemoHeaderRec.SETRANGE("No.", Rec."Graduation Memo No.");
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
        IF Rec."Is Travel" THEN
            IsTravelGroupVisible := TRUE
        ELSE
            IsTravelGroupVisible := FALSE;

        IF Rec."Mode of Payment" = Rec."Mode of Payment"::MPESA THEN BEGIN
            MobileEditable := TRUE;
            BankAccEditable := FALSE;
            Rec."Customer Bank Account No." := '';
        END ELSE IF Rec."Mode of Payment" = Rec."Mode of Payment"::"Bank Transfer" THEN BEGIN
            MobileEditable := FALSE;
            BankAccEditable := TRUE;
            Rec."Paying Mobile Phone No." := '';
        END;

        IF Rec."Shortcut Dimension 3 Code" = 'GRADUATION' THEN BEGIN
            MemoEditable := FALSE;
            GradMemoEditable := TRUE;
            Rec."Memo No." := '';
        END ELSE BEGIN
            MemoEditable := TRUE;
            GradMemoEditable := FALSE;
            Rec."Graduation Memo No." := '';
        END;
    end;

    trigger OnInit()
    begin
        MobileEditable := TRUE;
        BankAccEditable := TRUE;
        MemoEditable := TRUE;
        GradMemoEditable := TRUE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Selection := STRMENU(Text000, 1);
        Rec."Is Travel" := Selection IN [2, 2];
        IF Rec."Is Travel" THEN
            IsTravelGroupVisible := TRUE
        ELSE
            IsTravelGroupVisible := FALSE;

        IF Rec."Mode of Payment" = Rec."Mode of Payment"::MPESA THEN BEGIN
            MobileEditable := TRUE;
            BankAccEditable := FALSE;
            Rec."Customer Bank Account No." := '';
        END ELSE IF Rec."Mode of Payment" = Rec."Mode of Payment"::"Bank Transfer" THEN BEGIN
            MobileEditable := FALSE;
            BankAccEditable := TRUE;
            Rec."Paying Mobile Phone No." := '';
        END;
    end;

    var
        Rcpt: Record "Imprest Header";
        ApprovalEntries: Page "Approval Entries";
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
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition;
        HasLines: Boolean;
        AllKeyFieldsEntered: Boolean;
        Doc_Type: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application",PCA,StaffMovement,"Medical Claims/General Claims","Tuition waiver","Leave Extension Requisition"," Staff Update ",Graduation,"Campus Transfer","Programme Transfer","Additional Units",Defferal,StudyMode,ExamRemark,SpecialExam,Supplimentary;
        BudgetControl: Codeunit "Budgetary Control";
        GLEntry: Record "G/L Entry";
        LastEntry: Integer;
        VBank: Record 287;
        

        "Payment Release DateEditable": Boolean;
        
        "Paying Bank AccountEditable": Boolean;
        
        "Pay ModeEditable": Boolean;
        
        "Cheque No.Editable": Boolean;
        
        GlobalDimension1CodeEditable: Boolean;
        
        ShortcutDimension2CodeEditable: Boolean;
        
        ShortcutDimension3CodeEditable: Boolean;
        
        ShortcutDimension4CodeEditable: Boolean;
        
        DateEditable: Boolean;
        
        "Currency CodeEditable": Boolean;
        Setup: Record "Cash Office Setup";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanCancelApprovalForFlow: Boolean;
        IsTravelGroupVisible: Boolean;
        RptTravelRequisitionReport: Report "Travel Requisition Report";
        Selection: Integer;
        Text000: Label '&Normal Imprest,&Travel Imprest';
        ApprovalCommentsPg: Page 660;
        ApprovalCommentLine: Record 455;
        MemoHeaderRec: Record "Memo Header";
        MemoReport: Report "Memo Report";
        MobileEditable: Boolean;
        BankAccEditable: Boolean;
        MemoEditable: Boolean;
        GradMemoEditable: Boolean;

    procedure LinesCommitmentStatus() Exists: Boolean
    var
        BCsetup: Record "Budgetary Control Setup";
    begin
        IF BCsetup.GET() THEN BEGIN
            IF NOT BCsetup.Mandatory THEN BEGIN
                Exists := FALSE;
                EXIT;
            END;
        END ELSE BEGIN
            Exists := FALSE;
            EXIT;
        END;
        Exists := FALSE;
        PayLine.RESET;
        PayLine.SETRANGE(PayLine.No, Rec."No.");
        PayLine.SETRANGE(PayLine.Committed, FALSE);
        PayLine.SETRANGE(PayLine."Budgetary Control A/C", TRUE);
        IF PayLine.FIND('-') THEN
            Exists := TRUE;
    end;

    procedure PostImprest()
    begin
        //TESTFIELD("Payment Release Date");
        //TESTFIELD("Paying Bank Account");
        Rec.TESTFIELD("Account No.");
        Rec.TESTFIELD("Account Type", Rec."Account Type"::Customer);

        IF Rec.Posted = TRUE THEN ERROR('The Document is already Posted!');
        /*Check if the user has selcted all the relevant fields*/
        Temp.GET(USERID);
        JTemplate := Temp."Imprest Template";
        JBatch := Temp."Imprest  Batch";

        IF JTemplate = '' THEN ERROR('Please ensure that the Imprest Template is setup in the cash management setup!!');
        IF JBatch = '' THEN ERROR('Please ensure that the Imprest Batch is setup in the cash management setup!!');

        PayLine.RESET;
        PayLine.SETRANGE(PayLine.No, Rec."No.");
        IF PayLine.FIND('-') THEN BEGIN
        END ELSE BEGIN
            //ERROR('There are no lines created for this document!');
        END;


        IF Temp.GET(USERID) THEN BEGIN
            GenJnlLine.RESET;
            GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", JTemplate);
            GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", JBatch);
            GenJnlLine.DELETEALL;
        END;

        LineNo := LineNo + 1000;
        GenJnlLine.INIT;
        GenJnlLine."Journal Template Name" := JTemplate;
        GenJnlLine."Journal Batch Name" := JBatch;
        GenJnlLine."Line No." := LineNo;
        GenJnlLine."Source Code" := 'PAYMENTJNL';
        GenJnlLine."Posting Date" := Rec.Date;
        GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice;
        GenJnlLine."Document No." := Rec."No.";
        GenJnlLine."External Document No." := Rec."Cheque No.";
        GenJnlLine."Account Type" := GenJnlLine."Account Type"::Customer;
        GenJnlLine."Account No." := Rec."Account No.";
        GenJnlLine.VALIDATE(GenJnlLine."Account No.");
        GenJnlLine.Description := 'Imprest: ' + Rec."Account No." + ':' + Rec.Payee;
        REC.CALCFIELDS("Total Net Amount");
        GenJnlLine.Amount := REC."Total Net Amount";
        GenJnlLine.VALIDATE(GenJnlLine.Amount);
        GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"Bank Account";
        GenJnlLine."Bal. Account No." := '2006';
        GenJnlLine.VALIDATE(GenJnlLine."Bal. Account No.");
        //Added for Currency Codes
        GenJnlLine."Currency Code" := REC."Currency Code";
        GenJnlLine.VALIDATE("Currency Code");
        GenJnlLine."Currency Factor" := REC."Currency Factor";
        GenJnlLine.VALIDATE("Currency Factor");
        /*
        GenJnlLine."Currency Factor":=Payments."Currency Factor";
        GenJnlLine.VALIDATE("Currency Factor");
        */
        GenJnlLine."Shortcut Dimension 1 Code" := REC."Global Dimension 1 Code";
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 1 Code");
        GenJnlLine."Shortcut Dimension 2 Code" := REC."Shortcut Dimension 2 Code";
        GenJnlLine.VALIDATE(GenJnlLine."Shortcut Dimension 2 Code");
        GenJnlLine.ValidateShortcutDimCode(3, REC."Shortcut Dimension 3 Code");
        GenJnlLine.ValidateShortcutDimCode(4, REC."Shortcut Dimension 4 Code");

        IF GenJnlLine.Amount <> 0 THEN
            GenJnlLine.INSERT;

        IF GLEntry.FINDLAST THEN LastEntry := GLEntry."Entry No.";

        GenJnlLine.RESET;
        GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name", JTemplate);
        GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name", JBatch);
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnlLine);
        Rec.Posted := TRUE;
        Rec."Date Posted" := WORKDATE;
        Rec."Time Posted" := TIME;
        REC."Posted By" := USERID;
        //todo  Rec.Status := Rec.Status::"4";
        Rec.MODIFY;

        //EFT
        PayLine.RESET;
        PayLine.SETRANGE(PayLine.No, Rec."No.");
        IF PayLine.FIND('-') THEN BEGIN
            REPEAT
            /* IF Rec."Pay Mode" = Rec."Pay Mode"::EFT THEN BEGIN
             IF PayLine."Account No."<>'' THEN BEGIN
             BankPayment.SETRANGE(BankPayment."Doc No", Rec."No.");
             IF BankPayment.FIND('-') THEN BankPayment.DELETE;

             PayLine.TESTFIELD(PayLine."EFT Bank Account No");
            // PayLine.TESTFIELD(PayLine."EFT Branch No.");
             PayLine.TESTFIELD(PayLine."EFT Bank Code");
             PayLine.TESTFIELD(PayLine."EFT Account Name");

             BankPayment.INIT;
             BankPayment."Doc No":=Rec."No.";
             BankPayment.Payee:=PayLine."Account No.";
             BankPayment.Amount:="Total Payment Amount"-("Total Witholding Tax Amount"+"Total VAT Amount");
             BankPayment."Bank A/C No":=PayLine."EFT Bank Account No";
           //  BankPayment."Bank Branch No":=PayLine."EFT Branch No.";
           //  BankPayment."Bank Code":=PayLine."EFT Bank Code";
             BankPayment."Bank A/C Name":=PayLine."EFT Account Name";
            // END;
             BankPayment.Date:=WorkDate;
             BankPayment.INSERT;
             END;
             END; */
            UNTIL PayLine.NEXT = 0;
        END;
        Post := FALSE;
        Post := JournlPosted.PostedSuccessfully();

    end;

    procedure CheckImprestRequiredItems()
    begin

        Rec.TESTFIELD("Payment Release Date");
        Rec.TESTFIELD("Paying Bank Account");
        Rec.TESTFIELD("Account No.");
        Rec.TESTFIELD("Account Type", Rec."Account Type"::Customer);

        IF Rec.Posted THEN BEGIN
            ERROR('The Document has already been posted');
        END;

        //todo   Rec.TESTFIELD(Status, Rec.Status::"9");

        /*Check if the user has selected all the relevant fields*/

        Temp.GET(USERID);
        JTemplate := Temp."Imprest Template";
        JBatch := Temp."Imprest  Batch";

        IF JTemplate = '' THEN BEGIN
            ERROR('Ensure the Imprest Template is set up in Cash Office Setup');
        END;

        IF JBatch = '' THEN BEGIN
            ERROR('Ensure the Imprest Batch is set up in the Cash Office Setup')
        END;

        IF NOT LinesExists THEN
            ERROR('There are no Lines created for this Document');

    end;

    procedure UpdateControls()
    begin
        /*  IF Rec.Status <> Rec.Status::"9" THEN BEGIN
             "Payment Release DateEditable" := FALSE;
             "Paying Bank AccountEditable" := FALSE;
             "Pay ModeEditable" := FALSE;
             //CurrForm."Currency Code".EDITABLE:=FALSE;
             "Cheque No.Editable" := FALSE;
             // CurrForm."Serial No".EDITABLE:=FALSE;
             // CurrPage.UpdateControls();
         END ELSE BEGIN
             "Payment Release DateEditable" := TRUE;
             "Paying Bank AccountEditable" := TRUE;
             "Pay ModeEditable" := TRUE;
             "Cheque No.Editable" := TRUE;
             //CurrForm."Currency Code".EDITABLE:=TRUE;
             //CurrPage.UpdateControls();
         END; *///todo

        IF Rec.Status = Rec.Status::Open THEN BEGIN
            GlobalDimension1CodeEditable := TRUE;
            ShortcutDimension2CodeEditable := TRUE;
            //CurrForm.Payee.EDITABLE:=TRUE;
            ShortcutDimension3CodeEditable := TRUE;
            ShortcutDimension4CodeEditable := TRUE;
            DateEditable := TRUE;
            //CurrForm."Account No.".EDITABLE:=TRUE;
            "Currency CodeEditable" := TRUE;
            //  CurrForm."Serial No".EDITABLE:=TRUE;
            //CurrForm."Paying Bank Account".EDITABLE:=FALSE;
            //CurrPage.UpdateControls();
        END ELSE BEGIN
            GlobalDimension1CodeEditable := FALSE;
            ShortcutDimension2CodeEditable := TRUE;
            //CurrForm.Payee.EDITABLE:=FALSE;
            ShortcutDimension3CodeEditable := FALSE;
            ShortcutDimension4CodeEditable := FALSE;
            DateEditable := FALSE;
            //  CurrForm."Serial No".EDITABLE:=FALSE;
            //CurrForm."Account No.".EDITABLE:=FALSE;
            "Currency CodeEditable" := FALSE;
            //CurrForm."Paying Bank Account".EDITABLE:=TRUE;
            //CurrPage.UpdateControls();
        END
    end;

    procedure LinesExists(): Boolean
    var
        PayLines: Record "Imprest Lines";
    begin
        HasLines := FALSE;
        PayLines.RESET;
        PayLines.SETRANGE(PayLines.No, Rec."No.");
        IF PayLines.FIND('-') THEN BEGIN
            HasLines := TRUE;
            EXIT(HasLines);
        END;
    end;

    procedure AllFieldsEntered(): Boolean
    var
        PayLines: Record "Imprest Lines";
    begin
        AllKeyFieldsEntered := TRUE;
        PayLines.RESET;
        PayLines.SETRANGE(PayLines.No, Rec."No.");
        IF PayLines.FIND('-') THEN BEGIN
            REPEAT
                IF (PayLines."Account No" = '') OR (PayLines.Amount <= 0) THEN
                    AllKeyFieldsEntered := FALSE;
            UNTIL PayLines.NEXT = 0;
            EXIT(AllKeyFieldsEntered);
        END;
    end;

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;
        UpdateControls();
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;

    local procedure SetControlVisibility()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

