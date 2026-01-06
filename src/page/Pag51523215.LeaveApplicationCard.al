page 51523215 "Leave Application Card"
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Leave Application";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Application Code"; Rec."Application Code")
                {
                    Editable = false;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Editable = true;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                    Editable = true;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Enabled = false;
                }
                field("Leave Code"; Rec."Leave Code")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                }
                field("Days Applied"; Rec."Days Applied")
                {
                }
                field("Return Date"; Rec."Return Date")
                {
                }
                field("Leave Balance"; Rec."Leave Balance")
                {
                    Enabled = false;
                }
                field(Comments; Rec.Comments)
                {
                }
            }
            group("Approved Value")
            {
                Editable = true;
                field(Reliever; Rec.Reliever)
                {
                }
                field("Leave Status"; Rec."Leave Status")
                {
                    Editable = false;
                }
                field("Pending Approver"; Rec."Pending Approver")
                {
                    Editable = false;
                }
                field("No of Aprovals"; Rec."No of Aprovals")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        REC.TESTFIELD("Start Date");
                        REC.TESTFIELD("Leave Code");
                        REC.TESTFIELD(Reliever);
                        REC.TESTFIELD("Days Applied");
                        /*  IF ApprovalsMgmt.CheckLeaveApprovalsWorkflowEnabled(Rec) THEN
                             ApprovalsMgmt.OnSendLeaveForApproval(Rec); *///todo
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //todo ApprovalsMgmt.OnCancelLeaveApprovalRequest(Rec);
                    end;
                }
            }
            group("Function")
            {
                Visible = GPost;
                action("Post Leave")
                {
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = GPost;

                    trigger OnAction()
                    var
                        CRLF: Text[30];
                        LLeaveRec: Record "Leave Application";
                        LEmployee: Record "HR Employee";
                        LEmpRec2: Record "HR Employee";
                        //todo LSMTPMailSetup: Record 409;
                        //todo  LSMTPMail: Codeunit "400";
                        //todo LSMTPMail2: Codeunit "400";
                        LUser: Record "User Setup";
                        LUser2: Record "User Setup";
                        LHumanResSetup: Record "Human Resources Setup";
                        LccUser: Record "User Setup";
                    begin
                        /* IF GUserRec.GET(USERID) AND GUserRec."Leave Admin" THEN BEGIN
                            IF REC."Leave Status" = REC."Leave Status"::Approved THEN
                                PostLeave(Rec)
                            ELSE
                                ERROR('Leave Status must be Approved');

                            IF REC.Posted THEN
                                MESSAGE('Leave Posted Successful!');
                            CurrPage.CLOSE;
                        END; *///todo
                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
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
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.CheckSalaryAdvanceApprovalsWorkflowEnabled(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;

        IF Employee.GET(REC."Employee No") THEN
            IF EmployeeLeave.GET(REC."Employee No", REC."Leave Code", REC."Maturity Date") THEN
                IF GUserRec.GET(USERID) THEN BEGIN
                    // IF GUserRec."Leave Admin" THEN
                    //     GPost := TRUE//todo
                END ELSE
                    GPost := FALSE;
    end;

    trigger OnInit()
    begin
        GPost := FALSE;
    end;

    trigger OnOpenPage()
    begin
        //  FILTERGROUP(2);
        //  SETRANGE("User ID",USERID);
        //  FILTERGROUP(0);
    end;

    var
        Employee: Record "HR Employee";
        EmployeeLeave: Record "Employee Leaves";
        EmpRec: Record "HR Employee";
        HREmployee: Record "HR Employee";
        Text001: Label 'Leave Status is already Cancelled';
        Text002: Label 'Leave Approval Status must be Open or "Pending Approval" for the application to be cancelled';
        Text000: Label 'Posting leave lines         #2######';
        SingleQuote: Label '''';
        GUserRec: Record "User Setup";
        GPost: Boolean;
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

