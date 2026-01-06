page 51523291 "Advertising Header Card"
{
    Caption = 'Advertising  Card';
    PageType = Document;
    SourceTable = "Advertising Header"
;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No.";Rec."No.")
                {
                }
                field(Date;Rec.Date)
                {
                }
                field("Requisition No.";Rec."Requisition No.")
                {
                }
                field("Job ID";Rec."Job ID")
                {
                    Editable = false;
                }
                field("Job Description";Rec."Job Description")
                {
                    Caption = 'Job Title';
                }
                field("Start Date";Rec."Start Date")
                {
                }
                field("End Date";Rec."End Date")
                {
                }
                field(Priority;Rec.Priority)
                {
                    Editable = false;
                }
                field(Positions;Rec.Positions)
                {
                    Editable = false;
                }
                field(Description;Rec.Description)
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
            part(KPA;51523292)
            {
              //todo  SubPageLink = "No."=FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(Attachments;51523639)
            {
                Caption = 'Attachments';
                SubPageLink = "Document No."=FIELD("No.");
            }
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create Memo")
            {
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    LineNo := 1;
                    Advertising.RESET;
                    //Advertising.SETRANGE(Advertising."Code","No.");
                    //Advertising.SETRANGE(Advertising.Posted,FALSE);
                    IF Advertising.FIND('-') THEN BEGIN
                    REPEAT
                    PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Invoice;
                    PurchaseHeader."No.":='8';
                    PurchaseHeader."Buy-from Vendor No.":=Advertising."Advertising Media";
                    PurchaseHeader.VALIDATE("Buy-from Vendor No.");
                    PurchaseHeader.INSERT;

                    PurchaseLine."Document Type":=PurchaseLine."Document Type"::Invoice;
                    PurchaseLine."Line No.":=LineNo;
                    PurchaseLine."Document No.":='8';
                    PurchaseLine.Type:=PurchaseLine.Type::Item;
                    PurchaseLine."No.":='70061';
                    PurchaseLine.VALIDATE("No.");
                    PurchaseLine.Quantity:=1;
                    PurchaseLine."Unit Cost":=Advertising.Amount;
                    PurchaseLine.VALIDATE("Unit Cost");
                    PurchaseLine.INSERT;
                     LineNo := LineNo + 1;
                    //Advertising.Posted:=TRUE;
                    Advertising.MODIFY;
                     UNTIL Advertising.NEXT=0;
                    END;

                    MESSAGE('%1','Posting Competed successfully.');
                end;
            }
            action("Documentation Link")
            {
                Image = Web;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    IF Rec."Documentation Link"<>'' THEN
                      HYPERLINK(Rec."Documentation Link");
                end;
            }
            action(Attachment)
            {
                Caption = 'Attachment';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
                //todo RunPageLink = "Document No."=FIELD("No.");
            }
            group(Approval)
            {
                Caption = 'Approval';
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
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalsMgmt.CheckEmployeeRequisitionApprovalsWorkflowEnabled(Rec) THEN//
                          //ApprovalsMgmt.OnSendEmployeeRequisitionForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.OnCancelEmployeeRequisitionApprovalRequest(Rec);
                    end;
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approval Request Entries';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;
                  //todo  RunObject = Page "Approval Entries";
                  //todo  RunPageLink = "Document No."=FIELD(Requisition No.);
                }
            }
        }
        area(reporting)
        {
        }
    }

    var
        Text19015751: Label 'Advertising';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanCancelApprovalForFlow: Boolean;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Advertising: Record Advertising;
        LineNo: Integer;
}

