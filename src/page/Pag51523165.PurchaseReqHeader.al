

page 51523165 "Purchase Req Header"
{
    Caption = 'Purchase Req Header';
    DeleteAllowed = false;
    InsertAllowed = true;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Purchase Req Header";
    SourceTableView = WHERE(Status = FILTER('New | Pending'));

    layout
    {
        area(content)
        {
            group(" ")
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("RFQ Number"; Rec."Capex Code")
                {
                    Editable = true;
                    Visible = true;
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                    Editable = false;
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                    Editable = false;
                }
                field("HOD ID"; Rec."HOD ID")
                {
                    Editable = false;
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
                field("Entered By"; Rec."Entered By")
                {
                    Editable = false;
                }
                field("Document Date"; Rec."Document Date")
                {
                    Editable = false;
                }
                // field("User Name"; Rec."User Name")
                // {
                //     Editable = false;
                // }//todo
                field(Department; Rec.Department)
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        IF Rec.Department = 'GRADUATION' THEN BEGIN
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
                field("Memo No."; Rec."Memo No.")
                {
                    Editable = MemoEditable;
                }
                field("Graduation Memo No."; Rec."Graduation Memo No.")
                {
                    Editable = GradMemoEditable;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Sourcing Type"; Rec."Sourcing Type")
                {
                }
                field("No of Approvals"; Rec."No of Approvals")
                {
                }
                field("Pending  Approvals"; Rec."Pending  Approvals")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                    Caption = 'Employee Remarks';
                    Editable = EmployeeComment;
                }
                field("Procurement Remarks"; Rec."Procurement Remarks")
                {
                    Caption = 'Procurement Remarks';
                    Editable = ProcComment;
                }
                field("Store Remarks"; Rec."Store Remarks")
                {
                    Caption = 'MA Remarks';
                    Editable = MAComment;
                }
                field("Proc Officer ID"; Rec."Proc Officer ID")
                {
                    Editable = ProcComment;
                }
                field("Date Allocated"; Rec."Date Allocated")
                {
                }
                field("MD Remarks"; Rec."MD Remarks")
                {
                    Editable = CfooComment;
                }
                field("VC/CEO Comments"; Rec."CEO Comments")
                {
                    Caption = 'VC/CEO Comments';
                    Editable = VcComment;
                }
            }
            part("Purchase Requisition Lines"; 51523166)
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
                action("File Attachment")
                {
                    Caption = 'File Attachment';
                    Image = Documents;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Attachments;
                  //todo  RunPageLink = "Document No." = FIELD("No.");
                }
                action("Print / Preview")
                {
                    Caption = 'Print / Preview';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        InternalRequisition.RESET;
                        InternalRequisition.SETRANGE(InternalRequisition."No.", Rec."No.");
                        REPORT.RUN(51523169, TRUE, TRUE, InternalRequisition);
                    end;
                }
                action("Evaluation Report")
                {
                    Caption = 'Evaluation Report';
                    RunObject = Report "Quote Evaluation";
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedOnly = true;
                    ToolTip = 'Send an approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //BudgetaryControl.CheckPurchaseRequisition(Rec);
                        PurchaseReqLine.RESET;
                        PurchaseReqLine.SETRANGE("No.", Rec."No.");
                        IF PurchaseReqLine.FINDFIRST THEN
                            REPEAT

                            UNTIL PurchaseReqLine.NEXT = 0;
                        //committee approval

                        Rec.CALCFIELDS("Estimated Cost");
                        purchsetup.GET;
                        /* IF purchsetup."PR Committee Approval Limit" <> 0 THEN BEGIN
                            IF Rec."Estimated Cost" >= purchsetup."PR Committee Approval Limit" THEN
                                Rec."Requires Committee Approval" := TRUE;
                            Rec.MODIFY;
                        END;
                        IF ApprovalsMgmt.CheckPurchaseReqApprovalsWorkflowEnabled(Rec) THEN
                            ApprovalsMgmt.OnSendPurchaseReqForApproval(Rec); *///todo
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        BudgetaryControl.ReverseEntries(2, Rec."No.");
                        //todo ApprovalsMgmt.OnCancelPurchaseReqApprovalRequest(Rec);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'View or add comments.';
                    Visible = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.CheckSalaryAdvanceApprovalsWorkflowEnabled(Rec);
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Enabled = false;
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Reject the approval request.';
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Delegate the approval to a substitute approver.';
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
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
                    MemoHeaderRec.SETRANGE("No.", Rec."Memo No.");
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
        SetControlVisibility;
        getDepartmentName();
        OnAfterGetCurrRecord;

        IF Rec.Department = 'GRADUATION' THEN BEGIN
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
        Rec."Requisitioned By" := USERID;
        MemoEditable := TRUE;
        GradMemoEditable := TRUE;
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
        //todo MailProcessor: Automation;
        Employees: Record "HR Employee";
        mSubject: Text[250];
        mContent: Text[250];
        mEmails: Text[250];
        //todo  Mail: Codeunit "400";
        //todo SMTPSetup: Record 409;
        Names: Text[250];
        "HR Employee": Record "HR Employee";
        Approvers: Record "HR Employee";
        Company: Record "Control InformationL";
        purchsetup: Record "Purchases & Payables Setup";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        PurchaseReqLine: Record "Purchase Req Line";
        BudgetaryControl: Codeunit "Budgetary Control";
        EmployeeComment: Boolean;
        MAComment: Boolean;
        ProcComment: Boolean;
        CfooComment: Boolean;
        VcComment: Boolean;
        MemoEditable: Boolean;
        GradMemoEditable: Boolean;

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
            Rec.AppStatus := Rec.AppStatus::"Pending HOD";
            InternalRequisition.SETRANGE(InternalRequisition."No.", Rec."No.");
            Rec."Prepared By" := USERID;
            Rec."Date Prepared" := WORKDATE;
            Rec."Time Prepared" := TIME;
            Rec."Date Requisitioned" := WORKDATE;
            //Rec."HOD Action" :='Approved';
            purchsetup.RESET;
            purchsetup.FINDFIRST;
            //todo   Rec."Proc Officer ID" := purchsetup."Tender Request No";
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

    local procedure SetControlVisibility()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);

        IF USERID = 'KCAU\RMUTIA' THEN BEGIN
            ProcComment := TRUE
        END;

        IF USERID = 'KCAU\LOLOUASA' THEN BEGIN
            MAComment := TRUE
        END;

        IF USERID = 'KCAU\INGUTIA' THEN BEGIN
            CfooComment := TRUE
        END;

        IF USERID = 'KCAU\IWAKINDIKI' THEN BEGIN
            VcComment := TRUE
        END;

        IF USERID = Rec."Requisitioned By" THEN BEGIN
            EmployeeComment := TRUE
        END;
    end;
}

