

page 51523450 "Employee Requisition Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Employee Requisitions";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Requisition No."; Rec."Requisition No.")
                {
                    Editable = false;
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                }
                field("Memo No."; Rec."Memo No.")
                {
                }
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
                field(Priority; Rec.Priority)
                {
                }
                field(Positions; Rec.Positions)
                {
                    Visible = false;
                }
                field("Job Supervisor/Manager"; Rec."Job Supervisor/Manager")
                {
                }
                field("Turn Around Time"; Rec."Turn Around Time")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Required Positions"; Rec."Required Positions")
                {
                }
                field("Vacant Positions"; Rec."Vacant Positions")
                {
                    Visible = false;
                }
                field("Any Additional Information"; Rec."Any Additional Information")
                {
                }
                field("Job Grade"; Rec."Job Grade")
                {
                    Visible = false;
                }
                field("Reason For Request"; Rec."Reason For Request")
                {
                }
                field("Reason for Request(Other)"; Rec."Reason for Request(Other)")
                {
                }
                field(Requestor; Rec.Requestor)
                {
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    Caption = 'Campus';
                }
                field("Job Ref No"; Rec."Job Ref No")
                {
                }
                field("Type Of Contract"; Rec."Type Of Contract")
                {
                }
                field("Min Academic Qualifications"; Rec."Min Academic Qualifications")
                {
                }
                field("Employee Type"; Rec."Employee Type")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field("Opening Date"; Rec."Opening Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(" ")
            {
                action(Attachment)
                {
                    Caption = 'Attachment';
                    Image = Attach;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Attachments;
                   //todo RunPageLink = "Document No." = FIELD("Requisition No.");
                }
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
                        //BudgetaryControl.CheckPurchase(Rec);

                        //NOT OpenApprovalEntriesExist
                        Rec.TESTFIELD("Required Positions");
                        Rec.TESTFIELD("Job ID");

                        // IF ApprovalsMgmt.CheckEmployeeRequisitionApprovalsWorkflowEnabled(Rec) THEN//
                        //     ApprovalsMgmt.OnSendEmployeeRequisitionForApproval(Rec);//todo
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
                        //CanCancelApprovalForRecord
                        //todo   ApprovalsMgmt.OnCancelEmployeeRequisitionApprovalRequest(Rec);
                        //BudgetaryControl.ReverseEntries(1,Rec."No.");
                    end;
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approval Request Entries';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Approval Entries";
                    RunPageLink = "Document No." = FIELD("Requisition No.");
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

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanCancelApprovalForFlow: Boolean;
        MemoHeaderRec: Record "Memo Header";
        MemoReport: Report "Memo Report";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

