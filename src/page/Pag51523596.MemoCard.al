

page 51523596 "Memo Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Memo Header";

    layout
    {
        area(content)
        {
            group(Group)
            {
                // field("No."; Rec."No.")
                // {
                // }//todo
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Category; Rec.Category)
                {

                    trigger OnValidate()
                    begin
                        IF Rec."Off Duty" THEN
                            AwayDetailsVisible := TRUE ELSE
                            AwayDetailsVisible := FALSE;
                    end;
                }
                field("Category Name"; Rec."Category Name")
                {
                }
                group("Away Permission Details")
                {
                    Caption = 'Away Permission Details';
                    Visible = AwayDetailsVisible;
                    field("Destination Type"; Rec."Destination Type")
                    {
                    }
                    field("Start Date"; Rec."Start Date")
                    {
                    }
                    field("No Of Days"; Rec."No Of Days")
                    {
                    }
                    field("End Date"; Rec."End Date")
                    {
                    }
                }
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                }
                field("Approval Status"; Rec."Approval Status")
                {
                }
                field(Subject; Rec.Subject)
                {
                }
                field(Description; Rec.Description)
                {
                    MultiLine = true;
                }
                field("Description 2"; Rec."Description 2")
                {
                }
            }
            part(Lines; "Memo Subform")
            {
                Caption = 'Lines';
                SubPageLink = "No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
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
                action(Attachment)
                {
                    Caption = 'Attachment';
                    Image = Attach;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Attachments;
                  //todo  RunPageLink = "Document No." = FIELD("No.");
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
                action(Release)
                {
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to release this document?') THEN BEGIN
                            Rec."Approval Status" := "Approval Status"::Approved;
                            Rec.MODIFY;
                            CurrPage.CLOSE;
                        END;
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
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /* IF ApprovalsMgmt.CheckMemoApprovalsWorkflowEnabled(Rec) THEN
                            ApprovalsMgmt.OnSendMemoForApproval(Rec);
                        CurrPage.CLOSE; *///todo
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
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //todo ApprovalsMgmt.OnCancelMemoApprovalRequest(Rec);
                    end;
                }
            }
        }
        area(reporting)
        {
            action("Memo Report")
            {
                Caption = 'Memo Report';
                Image = MakeAgreement;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE("No.", Rec."No.");
                    MemoReport.SETTABLEVIEW(Rec);
                    MemoReport.RUN;
                end;
            }
        }
        area(navigation)
        {
            action("Approval Entries")
            {
                Caption = 'Approval Entries';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "Approval Entries";
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
        IF Rec."Off Duty" THEN
            AwayDetailsVisible := TRUE ELSE
            AwayDetailsVisible := FALSE;
    end;

    trigger OnOpenPage()
    begin
        IF Rec."Off Duty" THEN
            AwayDetailsVisible := TRUE ELSE
            AwayDetailsVisible := FALSE;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        MemoReport: Report "Memo Report";
        AwayDetailsVisible: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

