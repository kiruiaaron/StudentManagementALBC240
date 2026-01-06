

page 51523168 "Store Requisition Card"
{
    Caption = 'Store Requisition Header';
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Store Requisition";
    SourceTableView = WHERE(Status = FILTER('New | Pending Approval'));

    layout
    {
        area(content)
        {
            group(" ")
            {
                field("No."; Rec."No.")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        //todo  "Date Requisitioned" := TODAY;
                    end;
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
                field("Is Clinic Item Request"; Rec."Is Clinic Item Request")
                {
                }
                field("HOD ID"; Rec."HOD ID")
                {
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        DepartmentOnAfterValidate;
                    end;
                }
                field(Campus; Rec.Campus)
                {

                    trigger OnValidate()
                    begin
                        "Dimension Value".RESET;
                        "Dimension Value".SETRANGE("Dimension Value"."Dimension Code", 'Stations');
                        "Dimension Value".SETRANGE("Dimension Value".Code, Rec.Campus);
                        IF "Dimension Value".FIND('-') THEN Rec."Campus Name" := "Dimension Value".Name ELSE Rec."Campus Name" := '';
                    end;
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Entered By"; Rec."Entered By")
                {
                    Editable = false;
                }
                // field("User Name"; Rec."User Name")
                // {
                //     Editable = false;
                // }//todo
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("No of Approvals"; Rec."No of Approvals")
                {
                }
                field("Pending  Approvals"; Rec."Pending  Approvals")
                {
                }
            }
            part("Store Requisition Lines"; "Store Requisition Lines")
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
                action(Requistion)
                {
                    RunObject = Page "Purchase Req Header";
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
                        REPORT.RUN(50192, TRUE, TRUE, InternalRequisition);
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
                //TODO RunPageLink = "Document No." = FIELD("No.");
            }
            action("")
            {
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    sendemailnotification;
                end;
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
                        //TestLocation;
                        // IF ApprovalsMgmt.CheckStoreReqApprovalsWorkflowEnabled(Rec) THEN
                        //     ApprovalsMgmt.OnSendStoreReqForApproval(Rec);//todo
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
                        //todo ApprovalsMgmt.OnCancelStoreReqApprovalRequest(Rec);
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
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Delegate the approval to a substitute approver.';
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
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'View or add comments.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        OnAfterGetCurrRecord;
        SetControlVisibility
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        //set the default values
        Rec."Entered By" := DATABASE.USERID;

        getUserName();
        Rec."Document Date" := TODAY;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Date Requisitioned" := TODAY;
        OnAfterGetCurrRecord;
    end;

    var
        "Dimension Value": Record "Dimension Value";
        User: Record "User Setup";
        "Department Name": Text[50];
        "User Name": Text[50];
        InternalRequisition: Record "Store Requisition";
        intRecLine: Record "Store Requisition Lines";
        email: Codeunit 397;
        userrec: Record "User Setup";
        hremp: Record "HR Employee";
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
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;

    procedure getDepartmentName()
    begin
        /*//retrieve the department name from the database
            "Dimension Value".RESET;
            "Dimension Value".SETRANGE("Dimension Value"."Global Dimension No.",1);
            "Dimension Value".SETRANGE("Dimension Value".Code,Department);
            IF "Dimension Value".FIND('-') THEN "Department Name":="Dimension Value".Name ELSE "Department Name":='';
          */
        "Dimension Value".RESET;
        "Dimension Value".SETRANGE("Dimension Value"."Global Dimension No.", 1);
        "Dimension Value".SETRANGE("Dimension Value".Code, Rec.Department);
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
        IF Rec.Status = Rec.Status::New THEN BEGIN
            InternalRequisition.RESET;
            InternalRequisition.SETRANGE(InternalRequisition."No.", Rec."No.");
            Rec.Status := Rec.Status::"Pending Approval";
            Rec."Prepared By" := DATABASE.USERID;
            Rec."Prepared Date" := WORKDATE;
            Rec."Prepared Time" := TIME;
            Rec.HODAction := 'Approved';
            purchsetup.RESET;
            purchsetup.FINDFIRST;
            //todo   Rec."Proc Mngr" := purchsetup."Tender Request No";
            Rec.MODIFY;
            MESSAGE('Requisition sent to HOD: ' + DATABASE.USERID);
            MESSAGE('The Internal Requisition has been SENT FOR APPROVAL');
        END
        ELSE BEGIN
            ERROR('Only New Internal Requisitions can be send for APPROVAL');
        END;
    end;

    procedure CheckLocations()
    begin
        intRecLine.SETRANGE(intRecLine."No.", Rec."No.");
        IF intRecLine.ISEMPTY THEN ERROR('Sorry, There are no Items to send');
        IF intRecLine.FIND('-') THEN
            REPEAT
                intRecLine.TESTFIELD("Type No.");
                intRecLine.TESTFIELD(Qty);
                intRecLine.TESTFIELD("Total Cost");
                intRecLine.TESTFIELD("Location Code");
                IF intRecLine."Total Units Due" > intRecLine."Item Balance" THEN
                    ERROR('The No. of items requested exceeds the availlable quantity!');
            UNTIL intRecLine.NEXT = 0;
    end;

    procedure InsertWorkflow()
    var
        subject: Text[30];
        lastNo: Integer;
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
        /*
        SMTPSetup.GET();
        hremp.RESET;
        hremp.SETRANGE(hremp."User ID","HOD ID");
        IF hremp.FIND('-') THEN BEGIN
        IF ISCLEAR(MailProcessor) THEN CREATE(MailProcessor);
        
        IF Employees.FIND('-') THEN BEGIN
         //Names := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
         mSubject := 'Internal Requisition No '+"No.";
         mContent := 'Kindly approve the following internal Requsition No '+"No." ;
        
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

    local procedure DepartmentOnAfterValidate()
    begin
        getDepartmentName
    end;

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;
        //display the department name
        getDepartmentName();
        //get the user name
        getUserName();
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

