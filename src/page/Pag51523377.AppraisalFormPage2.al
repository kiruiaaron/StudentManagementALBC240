page 51523377 "Appraisal Form Page 2"
{
    PageType = Document;
    SourceTable = "Employee Appraisal";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Appraisal No"; Rec."Appraisal No")
                {
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                }
                field("Appraisal Type"; Rec."Appraisal Type")
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Caption = 'Names';
                    Editable = false;
                }
                field("Department Code"; Rec."Department Code")
                {
                    Caption = 'Department';
                    Editable = false;
                }
                field("Date Employed"; Rec."Date Employed")
                {
                    Caption = 'Date Employed';
                    Editable = false;
                }
                field(Position; Rec.Position)
                {
                    Caption = 'Job Position';
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                    Caption = 'Job Title';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                }
            }
            group("PART THREE: PERFORMANCE SUMMARY")
            {
                Caption = 'PART THREE: PERFORMANCE SUMMARY';
                // field("Employee Comments"; Rec."Employee Comments")
                // {
                //     MultiLine = true;
                // }
                field("General Comments"; Rec."General Comments")
                {
                    Caption = 'Supervisors Comments';
                    MultiLine = true;
                }
                field("Performance Goals"; Rec."Performance Goals")
                {
                }
                // field("Professional Goals"; Rec."Professional Goals")
                // {
                // }
                // field("Qualitative Goals"; Rec."Qualitative Goals")
                // {
                // }
                // field((Rec."Performance Goals" + Rec."Professional Goals" + Rec."Qualitative Goals");(Rec."Performance Goals"+"Professional Goals"+"Qualitative Goals"))
                // {
                //     Caption = 'Final Average Score';
                // }///todo
                // field("Weighted Score"; Rec."Weighted Score")
                // {
                // }
            }
            group("Section A: STRATEGIC DEPARTMENTAL GOALS")
            {
                Caption = 'Section A: STRATEGIC DEPARTMENTAL GOALS';
                part("Appraisal Furture Plans Lines"; "Appraisal Furture Plans Lines")
                {
                    SubPageLink = "Appraisal No" = FIELD("Appraisal No");
                }
                part("Recommendation by Supervisor"; "Recommendation by Supervisor")
                {
                    SubPageLink = "Appraisal No" = FIELD("Appraisal No");
                }
            }
            group(Summary)
            {
                Caption = 'Summary';
                Visible = false;
                // field("Dean User ID"; Rec."Dean User ID")
                // {
                // }
                // field("Comments Dean /Head of Campus"; Rec."Comments Dean /Head of Campus")
                // {
                // }
                // field("DVC User ID"; Rec."DVC User ID")
                // {
                // }
                // field("Comments DVC"; Rec."Comments DVC")
                // {
                // }
                // field("HRD User  ID"; Rec."HRD User  ID")
                // {
                // }
                // field("HRD Comments"; Rec."HRD Comments")
                // {
                // }
                // field("VC User ID"; Rec."VC User ID")
                // {
                // }
                // field("VC Comments"; Rec."VC Comments")
                // {
                // }
            }
            group("HOD Comments")
            {
                Caption = 'HOD Comments';
                part("Appraisal Approval HODComments"; "Appraisal Approval HODComments")
                {
                    SubPageLink = "Appraisal No" = FIELD("Appraisal No");
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("<< Previous Page")
            {
                Caption = '<< Previous Page';
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF EmployeeApp.GET(Rec."Appraisal No") THEN
                        PAGE.RUNMODAL(51523394, EmployeeApp);
                end;
            }
            action("Appraisal Report")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    AppReport.RESET;
                    AppReport.SETRANGE("Appraisal No", Rec."Appraisal No");
                    IF AppReport.FIND('-') THEN
                        REPORT.RUN(51523173, TRUE, TRUE, AppReport);
                end;
            }
            group(Approval)
            {
                action(Approve)
                {
                    ApplicationArea = Suite;
                    Caption = 'Post Approval Comments';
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
                        AppraisalApprovalHODCommentsCu.RESET;
                        AppraisalApprovalHODCommentsCu.SETRANGE("Appraisal No", Rec."Appraisal No");
                        AppraisalApprovalHODCommentsCu.SETRANGE(UserID, USERID);
                        IF NOT AppraisalApprovalHODCommentsCu.FINDLAST THEN
                            ERROR('Kindly Input comments!');

                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                        //

                        //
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
                            Rec.Status := Rec.Status::Released;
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
                        // IF ApprovalsMgmt.CheckEmpAppraisalApprovalsWorkflowEnabled(Rec) THEN
                        //   ApprovalsMgmt.OnSendEmpAppraisalForApproval(Rec);
                        // CurrPage.CLOSE;//todo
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
                        //todo ApprovalsMgmt.OnCancelEmpAppraisalApprovalRequest(Rec);
                    end;
                }
            }
            // action()
            // {
            //     Image = Approvals;
            //     Promoted = true;
            //     PromotedCategory = Category4;
            //     RunObject = Page "Approval Request Entries";
            //                     RunPageLink = "Document No."=FIELD("Appraisal No");
            // }//todo
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    var
        Employee: Record "HR Employee";
        Jobs: Record 315;
        EmployeeApp: Record "Employee Appraisal";
        Text19035248: Label 'Key Responsibilities';
        FinalEvaluationRating: Decimal;
        AppReport: Record "Employee Appraisal";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        AppraisalApprovalHODCommentsCu: Record "Appraisal Approval HODComments";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

