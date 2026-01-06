page 51523523 "ACA-Clearance View Card-Approv"
{
    Caption = 'ACA-Clearance View Card-Approved';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "ACA-Clearance";
    SourceTableView = WHERE("Approval Status" = CONST(Released));

    layout
    {
        area(content)
        {
            group("Student Clearance Details")
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Programme Name"; Rec."Programme Name")
                {
                    Editable = false;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Editable = false;
                }
                field("Clearance Semester"; Rec."Clearance Semester")
                {
                }
                field("Clearance Academic Year"; Rec."Clearance Academic Year")
                {
                }
                field("Clearance Date"; Rec."Clearance Date")
                {
                }
                field("Approval Status"; Rec."Approval Status")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Programme Department"; Rec."Programme Department")
                {
                    Editable = false;
                }
                field("Intake Code"; Rec."Intake Code")
                {
                }
                field("Clearance Status"; Rec."Clearance Status")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Approved By"; Rec."Approved By")
                {
                }
                field("Clearance Initiated By"; Rec."Clearance Initiated By")
                {
                    Editable = false;
                }
                field("Clearance Initiated Date"; Rec."Clearance Initiated Date")
                {
                    Editable = false;
                }
                field("Clearance Initiated Time"; Rec."Clearance Initiated Time")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action("Student Card")
                {
                    Caption = 'Student Card';
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration";
                    RunPageLink = "No." = FIELD("No.");

                    trigger OnAction()
                    var
                        ClearLevela: Record "ACA-Clearance Level Codes";
                        ClearTemplates: Record "ACA-Clearance templates";
                        ClearDepTemplates: Record "ACA-Clearance Dept. Approvers";
                        ClearStandardApp: Record "ACA-Clearance Std Approvers";
                        cust: Record Customer;
                        ClearEntries: Record "ACA-Clearance Approval Entries";
                    begin
                    end;
                }
                action(printForm)
                {
                    Caption = 'Print Clearance Form';
                    Image = PrintVoucher;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF Rec."Clearance Status" = Rec."Clearance Status"::" " THEN ERROR('Initiate the clearance process before printing the clearance form');
                        stud.RESET;
                        stud.SETRANGE(stud."No.", Rec."No.");
                        IF stud.FIND('+') THEN
                            REPORT.RUN(39006140, TRUE, FALSE, stud);
                    end;
                }
                action("Library Cleared")
                {
                    Caption = 'Library Cleared';

                    trigger OnAction()
                    begin
                        /*IF CONFIRM('Are you sure you want to mark this students as cleared by library?',TRUE) = TRUE THEN BEGIN
                        Status:=Status::Alluminae;
                       Rec.MODIFY;
                        END;*/

                    end;
                }
                action(stdId)
                {
                    Caption = 'Student ID Card';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        stud.RESET;
                        stud.SETRANGE(stud."No.", Rec."No.");
                        IF stud.FIND('+') THEN;
                        //REPORT.RUN(39006250,TRUE,FALSE,stud);
                        // ERROR('Yap');
                    end;
                }
            }
        }
        area(processing)
        {
            action(MarkAsAllumni)
            {
                Caption = 'Mark As Alluminae';
                Image = Status;

                trigger OnAction()
                begin
                    /*IF CONFIRM('Are you sure you want to mark this students as an alluminae?',TRUE) = TRUE THEN BEGIN
                    Status:=Status::Alluminae;
                   Rec.MODIFY;
                    END;*/

                end;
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
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                // separator()
                // {
                // }
                /* action(Release)
                {
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit 415;
                    begin
                        //WorkflowResponseHandling.ReleaseDocumentCode
                    end;
                } *///todo
                action(Reopen)
                {
                    ApplicationArea = Suite;
                    Caption = 'Re&open';
                    Enabled = Rec."Approval Status" <> "Approval Status"::Open;
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category5;
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit 415;
                    begin
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                // separator()
                // {
                // }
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

                        //NOT OpenApprovalEntriesExist
                        // IF ApprovalsMgmt.CheckClearanceApprovalsWorkflowEnabled(Rec) THEN//
                        //     ApprovalsMgmt.OnSendClearanceForApproval(Rec);//todo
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
                        //todo  ApprovalsMgmt.OnCancelClearanceApprovalRequest(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Clearance Status" := Rec."Clearance Status"::Open;
    end;

    var
        stud: Record "ACA-Clearance";
        sems: Record Semester;
        acadYear: Record "Academic Year";
        deptemp: Record "ACA-Clearance templates";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanCancelApprovalForFlow: Boolean;
        WorkflowResponseHandling: Codeunit 1521;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

