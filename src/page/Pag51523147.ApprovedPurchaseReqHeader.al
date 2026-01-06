

page 51523147 "Approved Purchase Req Header"
{
    Caption = 'Purchase Req Header';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Purchase Req Header";
    SourceTableView = WHERE(Status = CONST(Approved));

    layout
    {
        area(content)
        {
            group(" ")
            {
                // field("No."; Rec."No.")
                // {
                // }//todo
                field("Capex Code"; Rec."Capex Code")
                {
                    Editable = false;
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                    Editable = true;
                }
                field("HOD ID"; Rec."HOD ID")
                {
                }
                field(Campus; Rec.Campus)
                {

                    trigger OnValidate()
                    begin
                        getDepartmentName();
                    end;
                }
                // field("Department Name"; Rec."Department Name")
                // {
                //     Editable = false;
                // }//todo
                field(Remarks; Rec.Remarks)
                {
                }
                field("Entered By"; Rec."Entered By")
                {
                    Editable = false;
                }
                field("Proc Officer ID"; Rec."Proc Officer ID")
                {
                }
                field("Date Allocated"; Rec."Date Allocated")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                    Editable = false;
                }
                // field("User Name"; Rec."User Name")
                // {
                //     Editable = false;
                // }//todo
                field("Memo No."; Rec."Memo No.")
                {
                }
                field("No of Approvals"; Rec."No of Approvals")
                {
                }
                field("Pending  Approvals"; Rec."Pending  Approvals")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field(Rejected; Rec.Rejected)
                {
                    Caption = 'Rejected PR';
                }
                field("RFQ Created"; Rec."RFQ Created")
                {
                }
                field("LPO Created"; Rec."LPO Created")
                {
                }
                field("Requires Committee Approval"; Rec."Requires Committee Approval")
                {
                }
                field("Commitee Approval Status"; Rec."Commitee Approval Status")
                {
                }
                field("Committee Approval Date"; Rec."Committee Approval Date")
                {
                }
                field("Committee Approval Comment"; Rec."Committee Approval Comment")
                {
                }
            }
            part("Apprvd Purch Requisition Lines"; "Apprvd Purch Requisition Lines")
            {
                SubPageLink = "No." = FIELD("No.");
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
        area(navigation)
        {
            group("Requisition Actions")
            {
                Caption = 'Requisition Actions';
                action("Print / Preview")
                {
                    Caption = 'Print / Preview';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        CLEAR(PurchaseRequisitionRpr);
                        Rec.RESET;

                        Rec.SETRANGE("No.", Rec."No.");
                        PurchaseRequisitionRpr.SETTABLEVIEW(Rec);
                        PurchaseRequisitionRpr.RUN;
                        //REPORT.RUN(PurchaseRequisitionRpr,FALSE'
                    end;
                }
                action("Select Suppliers")
                {
                    Caption = 'Select Suppliers';
                    Image = SelectEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Vendor Selection";
                    RunPageLink = RFQ = FIELD("No.");
                    Visible = false;
                }
                action("Request For Quotation")
                {
                    Caption = 'Request For Quotation';
                    Enabled = false;
                    Image = CreateBins;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        IF Rec.Quotation THEN ERROR('Requests for Quotation have already been Created for this Document');
                        IF NOT CONFIRM('Are you sure you want to create Requests for Quotations?') THEN
                            EXIT;

                        PurchasesPayablesSetup.GET;
                        VendorSelection.RESET;
                        VendorSelection.SETRANGE(RFQ, Rec."No.");
                        IF VendorSelection.FINDFIRST THEN BEGIN
                            REPEAT
                                PurchaseHeader.INIT;
                                PurchaseHeader."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Quote Nos.", TODAY, TRUE);
                                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Quote;
                                PurchaseHeader.VALIDATE("Buy-from Vendor No.", VendorSelection."Vendor No");
                                PurchaseHeader."Document Date" := TODAY;
                                PurchaseHeader."Posting Date" := TODAY;
                                //todo  PurchaseHeader."PRN No" := Rec."No.";
                                PurchaseHeader.INSERT(TRUE);

                                Lineno := 0;
                                PurchaseReqLine.RESET;
                                PurchaseReqLine.SETRANGE("No.", Rec."No.");
                                IF PurchaseReqLine.FINDFIRST THEN
                                    REPEAT
                                        Lineno := Lineno + 1000;
                                        PurchaseLine.INIT;
                                        PurchaseLine."Document No." := PurchaseHeader."No.";
                                        PurchaseLine."Line No." := Lineno;
                                        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                                        IF PurchaseReqLine.Type = PurchaseReqLine.Type::Item THEN
                                            PurchaseLine.Type := PurchaseLine.Type::Item
                                        ELSE IF PurchaseReqLine.Type = PurchaseReqLine.Type::"Non-Stock Item" THEN
                                            PurchaseLine.Type := PurchaseLine.Type::"Fixed Asset"
                                        ELSE IF PurchaseReqLine.Type = PurchaseReqLine.Type::Service THEN
                                            PurchaseLine.Type := PurchaseLine.Type::Item;

                                        PurchaseLine.VALIDATE("No.", PurchaseReqLine."Type No.");
                                        PurchaseLine.VALIDATE(Quantity, PurchaseReqLine.Qty);
                                        PurchaseLine.VALIDATE("Direct Unit Cost", 0);
                                        PurchaseLine.INSERT(TRUE);
                                        ;

                                    UNTIL PurchaseReqLine.NEXT = 0;
                                VendorSelection."Quote No" := PurchaseHeader."No.";
                                VendorSelection.MODIFY;
                            UNTIL VendorSelection.NEXT = 0;
                        END ELSE
                            ERROR('Kindly select at least one Vendor');
                        Rec.Quotation := TRUE;
                        Rec.MODIFY;
                        MESSAGE('Requests For Quotation have been successfully created');
                    end;
                }
                action("Print RFQs")
                {
                    Enabled = false;
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        CLEAR(PurchaseQuoterpt);
                        PurchaseHeader.RESET;
                        PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Quote);
                        //todo PurchaseHeader.SETRANGE("PRN No", Rec."No.");
                        PurchaseQuoterpt.SETTABLEVIEW(PurchaseHeader);
                        PurchaseQuoterpt.RUN;
                    end;
                }
                action("Quote Evaluation Report")
                {
                    Image = PrintChecklistReport;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        CLEAR(QuoteEvaluation);
                        PurchaseReqLine.RESET;
                        PurchaseReqLine.SETRANGE("No.", Rec."No.");
                        QuoteEvaluation.SETTABLEVIEW(PurchaseReqLine);
                        QuoteEvaluation.RUN;
                    end;
                }
                action("Create Order(s)")
                {
                    Caption = 'Create Order(s)';
                    Image = CreateBins;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        IF NOT Rec.Quotation THEN ERROR('Requests for Quotation have  not been Created for this Document');
                        IF NOT CONFIRM('Are you sure you want to create Purchase orders for this document?') THEN
                            EXIT;
                        PurchaseReqLine.RESET;
                        PurchaseReqLine.SETRANGE("No.", Rec."No.");
                        IF PurchaseReqLine.FINDFIRST THEN
                            REPEAT
                                PurchaseReqLine.TESTFIELD("Vendor Selected");
                            UNTIL PurchaseReqLine.NEXT = 0;
                        PurchasesPayablesSetup.GET;
                        PurchasesPayablesSetup.TESTFIELD("Order Nos.");
                        PurchasesPayablesSetup.TESTFIELD("Posted Receipt Nos.");
                        PurchasesPayablesSetup.TESTFIELD("Posted Invoice Nos.");
                        VendorSelection.RESET;
                        VendorSelection.SETRANGE(RFQ, Rec."No.");
                        IF VendorSelection.FINDFIRST THEN BEGIN
                            REPEAT


                                Lineno := 0;
                                PurchaseReqLine.RESET;
                                PurchaseReqLine.SETRANGE("No.", Rec."No.");
                                PurchaseReqLine.SETRANGE("Vendor Selected", VendorSelection."Vendor No");
                                IF PurchaseReqLine.FINDFIRST THEN BEGIN
                                    PurchaseHeader.INIT;
                                    PurchaseHeader."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Order Nos.", TODAY, TRUE);
                                    PurchaseHeader.VALIDATE("No.");
                                    PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                                    PurchaseHeader.VALIDATE("Buy-from Vendor No.", VendorSelection."Vendor No");
                                    PurchaseHeader.VALIDATE("Document Date", TODAY);
                                    PurchaseHeader.VALIDATE("Posting Date", TODAY);
                                    //todo   PurchaseHeader."PRN No" := Rec."No.";
                                    PurchaseHeader."Posting No. Series" := PurchasesPayablesSetup."Posted Invoice Nos.";
                                    PurchaseHeader."Receiving No. Series" := PurchasesPayablesSetup."Posted Receipt Nos.";
                                    PurchaseHeader.VALIDATE("Order Date", TODAY);
                                    PurchaseHeader.INSERT(TRUE);
                                    REPEAT
                                        PurchaseLine2.SETRANGE("Document Type", PurchaseLine."Document Type"::Quote);
                                        PurchaseLine2.SETRANGE("Document No.", VendorSelection."Quote No");
                                        PurchaseLine2.SETRANGE("No.", PurchaseReqLine."Type No.");
                                        IF PurchaseLine2.FINDFIRST THEN;

                                        Lineno := Lineno + 1000;
                                        PurchaseLine.INIT;
                                        PurchaseLine."Document No." := PurchaseHeader."No.";
                                        PurchaseLine."Line No." := Lineno;
                                        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                                        IF PurchaseReqLine.Type = PurchaseReqLine.Type::Item THEN
                                            PurchaseLine.Type := PurchaseLine.Type::Item
                                        ELSE IF PurchaseReqLine.Type = PurchaseReqLine.Type::"Non-Stock Item" THEN
                                            PurchaseLine.Type := PurchaseLine.Type::"Fixed Asset"
                                        ELSE IF PurchaseReqLine.Type = PurchaseReqLine.Type::Service THEN
                                            PurchaseLine.Type := PurchaseLine.Type::Item;

                                        PurchaseLine.VALIDATE("No.", PurchaseReqLine."Type No.");
                                        PurchaseLine.VALIDATE(Quantity, PurchaseReqLine.Qty);
                                        PurchaseLine.VALIDATE("Direct Unit Cost", PurchaseLine2."Direct Unit Cost");
                                        PurchaseLine.INSERT(TRUE);
                                        ;

                                    UNTIL PurchaseReqLine.NEXT = 0;
                                END;

                                VendorSelection."Quote No" := PurchaseHeader."No.";
                                VendorSelection.MODIFY;
                            UNTIL VendorSelection.NEXT = 0;
                        END ELSE
                            ERROR('Kindly select at least one Vendor');
                        Rec.Status := Rec.Status::Processed;
                        Rec.MODIFY;
                        MESSAGE('Purchase Orders for this document have been successfully created');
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
                        MemoHeaderRec.SETRANGE("No.", Rec."Memo No.");
                        IF MemoHeaderRec.FINDFIRST THEN BEGIN
                            MemoReport.SETTABLEVIEW(MemoHeaderRec);
                            MemoReport.RUN;

                        END;
                    end;
                }
            }
        }
        area(processing)
        {
            action("File Attachment")
            {
                Caption = 'File Attachment';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
             //todo   RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        getDepartmentName();
        OnAfterGetCurrRecord;
    end;

    trigger OnInit()
    begin
        Rec."Requisitioned By" := USERID;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Entered By" := DATABASE.USERID;
        getUserName();
        Rec."Document Date" := WORKDATE;
        Rec."Requisitioned By" := USERID;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        OnAfterGetCurrRecord;
    end;

    var
        "Dimension Value": Record "Dimension Value";
        User: Record "User Setup";
        "Department Name": Text[50];
        "User Name": Text[50];
        InternalRequisition: Record "Purchase Req Header";
        text001: Label 'Confirm before you send to Hod';
        subject: Text[30];
        lastNo: Integer;
        hremp: Record "HR Employee";
        //todo  MailProcessor: Automation;
        Employees: Record "HR Employee";
        mSubject: Text[250];
        mContent: Text[250];
        mEmails: Text[250];
        //todo  Mail: Codeunit "400";
        //todo  SMTPSetup: Record 409;
        Names: Text[250];
        "HR Employee": Record "HR Employee";
        Approvers: Record "HR Employee";
        Company: Record "Control InformationL";
        purchsetup: Record "Purchases & Payables Setup";
        PurchaseHeader: Record 38;
        PurchaseLine: Record 39;
        VendorSelection: Record "Vendor Selection";
        Lineno: Integer;
        PurchaseReqLine: Record "Purchase Req Line";
        NoSeriesManagement: Codeunit "No. Series";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        PurchaseHeader2: Record 38;
        PurchaseQuoterpt: Report 404;
        QuoteEvaluation: Report "Quote Evaluation";
        PurchaseReqLine2: Record "Purchase Req Line";
        PurchaseLine2: Record 39;
        PurchaseRequisitionRpr: Report "Purchase Requisition";
        MemoHeaderRec: Record "Memo Header";
        MemoReport: Report "Memo Report";

    procedure getDepartmentName()
    begin
        //retrieve the department name from the database
        "Dimension Value".RESET;
        "Dimension Value".SETRANGE("Dimension Value"."Global Dimension No.", 1);
        "Dimension Value".SETRANGE("Dimension Value".Code, Rec.Campus);
        IF "Dimension Value".FIND('-') THEN "Department Name" := "Dimension Value".Name ELSE "Department Name" := '';
    end;

    procedure getUserName()
    begin
        //retrieve the user name from the database
        User.RESET;
        IF User.GET(Rec."Entered By") THEN "User Name" := User."User ID" ELSE "User Name" := '';
    end;

    procedure SendForApproval()
    begin
        //check the status of the requisition in the database
        IF Rec.AppStatus = Rec.AppStatus::User THEN BEGIN
            InternalRequisition.RESET;
            REC.AppStatus := Rec.AppStatus::"Pending HOD";
            InternalRequisition.SETRANGE(InternalRequisition."No.", Rec."No.");
            Rec."Prepared By" := USERID;
            Rec."Date Prepared" := WORKDATE;
            Rec."Time Prepared" := TIME;
            Rec."Date Requisitioned" := WORKDATE;
            //Rec."HOD Action" :='Approved';
            purchsetup.RESET;
            purchsetup.FINDFIRST;
            //todo  Rec."Proc Officer ID" := purchsetup."Tender Request No";
            Rec.MODIFY;
            MESSAGE('The Internal Purchase Requisition has been SENT FOR APPROVAL');
        END
        ELSE BEGIN
            ERROR('Only New Internal Purchase Requisitions can be send for APPROVAL');
        END;
    end;

    procedure Check_Budget()
    var
        ReqLineT: Record "Purchase Req Line";
    begin
        ReqLineT.SETRANGE(ReqLineT."No.", Rec."No.");
        ReqLineT.SETRANGE("UnBudgeted?", TRUE);
        IF NOT ReqLineT.ISEMPTY THEN ERROR('Sorry one or more items are out of Budget');
    end;

    procedure InsertWorkflow()
    begin
        /*CurrJobs.GET;
        CurrJobs.FINDLAST;
        lastNo:=CurrJobs."No."+1;
        CurrJobs.INIT;
        subject:='Requisition ' + "No." + '.';
        CurrJobs."No.":=lastNo;
        CurrJobs.Key1:="No.";
        CurrJobs.VALIDATE(CurrJobs."No.");
        CurrJobs."Task-No.":='ALRTHOD';
        CurrJobs."Task-Description":='Alert HOD to take Action';
        CurrJobs."Station-No.":=Department;
        CurrJobs."From User ID":=USERID;
        CurrJobs."Date sent":=WorkDate;
        CurrJobs."Time sent":=TIME;
        CurrJobs."Workflow-No.":='P00004';
        CurrJobs."Workflow Detail-No.":=10000;
        CurrJobs.Type1:=CurrJobs.Type1::Template;
        CurrJobs."Document Type":=30;
        CurrJobs."Workflow-Type1":=CurrJobs."Workflow-Type1"::Plan;
        CurrJobs."Job-Type":=CurrJobs."Job-Type"::workflow;
        CurrJobs.Subject:=subject;
        CurrJobs.INSERT;*/

    end;

    procedure sendemailnotification()
    begin
        /*SMTPSetup.GET();
        hremp.RESET;
        hremp.SETRANGE(hremp."User ID","HOD ID");
        IF hremp.FIND('-') THEN BEGIN
        IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        
        IF Employees.FIND('-') THEN BEGIN
         //Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
         mSubject := 'Internal Requisition No '+"No.";
         mContent := 'Kindly approve the following Purchase Requsition No '+"No." ;
        
         mEmails := LOWERCASE(hremp."E-Mail");
        
         MailProcessor.ServerAddress(SMTPSetup."SMTP Server");
        
        "HR Employee".RESET;
        "HR Employee".SETRANGE("HR Employee"."User ID",USERID);
        IF "HR Employee".FIND('-') THEN BEGIN
         MailProcessor.Sender("HR Employee"."E-Mail");
         MailProcessor.SenderName("HR Employee"."First Name"+"HR Employee"."Middle Name"+"HR Employee"."Last Name");
        END;
        
          MailProcessor.Subject(mSubject);
         MailProcessor.AddRecipient(mEmails);
         MailProcessor.Body(mContent);
         MailProcessor.Execute();
        END;
        END;
        */

    end;

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;
        getUserName();
    end;
}

