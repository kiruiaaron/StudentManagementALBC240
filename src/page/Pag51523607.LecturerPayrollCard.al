

page 51523607 "Lecturer Payroll Card"
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Lecturer Payroll Header";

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
                field("Payroll Period"; Rec."Payroll Period")
                {
                }
                field("Pay period"; Rec."Pay period")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Approval Status"; Rec."Approval Status")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Total Amount"; Rec."Total Amount")
                {
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
            }
            part(Lines; "Lecturer Payroll Subform")
            {
                Caption = 'Lines';
                SubPageLink = "No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(Attachments; "Attachment Factbox")
            {
                Caption = 'Attachments';
                SubPageLink = "Document No." = FIELD("No.");
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("File Attachment")
            {
                Caption = 'File Attachment';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page Attachments;
                //todo RunPageLink = "Document No." = FIELD("No.");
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
                        //ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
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
                        //ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RECORDID);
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
                        //ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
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
                        /*  IF ApprovalsMgmt.CheckLecturerPayrollApprovalsWorkflowEnabled(Rec) THEN
                             ApprovalsMgmt.OnSendLecturerPayrollForApproval(Rec); *///todo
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
                        //todo  ApprovalsMgmt.OnCancelLecturerPayrollApprovalRequest(Rec);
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
                var
                    ApprovalEntries: Page "Approval Entries";
                begin
                    //todo    ApprovalEntries.Setfilters(DATABASE::"Lecturer Payroll Header", 0, Rec."No.");
                    ApprovalEntries.RUN;
                end;
            }
            group("&Function")
            {
                Caption = '&Function';
                action("Import Payroll Entries")
                {
                    Caption = 'Import Payroll Entries';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        //todo  CLEAR(ImprortPayroll);

                        IF Rec."Payroll Period" = 0D THEN
                            ERROR('Insert the Payroll Period');

                        IF CONFIRM('Import the payroll entries for Period ' + FORMAT(Rec."Payroll Period") + ' ?') = TRUE THEN BEGIN
                            //todo  ImprortPayroll.GetRec(Rec);
                            //todo  ImprortPayroll.RUN();
                        END;
                    end;
                }
                action("Update Earnings")
                {
                    Caption = 'Update Earnings';
                    Enabled = UpdateEarnEnabled;
                    Image = UpdateUnitCost;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF UserSetup.GET(USERID) THEN
                            //todo IF NOT UserSetup."Payroll Access" THEN
                            //  ERROR('You are not allowed to use this function');

                            Rec.TESTFIELD(Rec."Approval Status", "Approval Status"::Approved);
                        IF CheckEmpNo THEN ERROR('Please ensure all lines have Employee No.');
                        IF CheckUnitCode THEN ERROR('Please ensure all lines have Unit Code');
                        IF CheckPayrollCode THEN ERROR('Please ensure all lines have Earning Code');
                        IF CheckDept THEN ERROR('Please ensure all lines have Deparment Code');
                        IF CheckCampus THEN ERROR('Please ensure all lines have Campus');
                        //IF CheckAmnt THEN ERROR('Please ensure all lines have Amount');

                        IF PayrollPeriod.GET(Rec."Payroll Period") THEN
                            PayrollPeriod.TESTFIELD(Closed, FALSE);

                        IF CONFIRM('Update the Lecturer Earnings for the Period ' + FORMAT(REC."Payroll Period") + '?') = TRUE THEN BEGIN

                            LectPayrollLine.RESET;
                            LectPayrollLine.SETRANGE("No.", Rec."No.");
                            IF LectPayrollLine.FIND('-') THEN BEGIN
                                REPEAT
                                    TotalLineAmnt := 0;

                                    LectPayrollLine2.RESET;
                                    LectPayrollLine2.SETRANGE("No.", LectPayrollLine."No.");
                                    LectPayrollLine2.SETRANGE("Employee No.", LectPayrollLine."Employee No.");
                                    LectPayrollLine2.SETRANGE(Code, LectPayrollLine.Code);
                                    IF LectPayrollLine2.FIND('-') THEN BEGIN
                                        REPEAT
                                            TotalLineAmnt := TotalLineAmnt + LectPayrollLine2.Amount;
                                        UNTIL LectPayrollLine2.NEXT = 0;
                                    END;
                                    //MESSAGE(FORMAT(TotalLineAmnt));

                                    //Update the Earning Details for the Period
                                    AssignmentMatrix.INIT;
                                    AssignmentMatrix.Type := AssignmentMatrix.Type::Payment;
                                    AssignmentMatrix."Employee No" := LectPayrollLine."Employee No.";
                                    AssignmentMatrix.VALIDATE(Code, LectPayrollLine.Code);
                                    AssignmentMatrix.Amount := TotalLineAmnt;
                                    AssignmentMatrix."Department Code" := LectPayrollLine."Department Code";
                                    //AssignmentMatrix.Description:=LectPayrollLine."Unit Name";
                                    AssignmentMatrix."Payroll Period" := Rec."Payroll Period";

                                    IF NOT AssignmentMatrix.GET(AssignmentMatrix."Employee No", AssignmentMatrix.Type, AssignmentMatrix.Code, AssignmentMatrix."Payroll Period", AssignmentMatrix."Department Code") THEN BEGIN
                                        IF (AssignmentMatrix.Amount <> 0) THEN
                                            AssignmentMatrix.INSERT;
                                    END;

                                UNTIL LectPayrollLine.NEXT = 0;

                                MESSAGE('Process Complete!');
                            END;
                        END;
                    end;
                }
            }
        }
        area(reporting)
        {
            action("Lecturer Payroll Report")
            {
                Caption = 'Lecturer Payroll Report';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rEC.RESET;
                    Rec.SETRANGE("No.", Rec."No.");
                    LPayrollReport.SETTABLEVIEW(Rec);
                    LPayrollReport.RUN;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
        IF Rec."Approval Status" = "Approval Status"::Approved THEN
            UpdateEarnEnabled := TRUE
        ELSE
            UpdateEarnEnabled := FALSE;
    end;

    trigger OnAfterGetRecord()
    begin
        IF Rec."Approval Status" = "Approval Status"::Approved THEN
            UpdateEarnEnabled := TRUE
        ELSE
            UpdateEarnEnabled := FALSE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UpdateEarnEnabled := FALSE;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        LPayrollReport: Report 51523235;
        // ImprortPayroll: XMLport "51523023";
        AssignmentMatrix: Record "Assignment Matrix";
        LectPayrollLine: Record "Lecturer Payroll Line";
        LectPayrollLine2: Record "Lecturer Payroll Line";
        PayrollPeriod: Record "Payroll Period";
        TotalLineAmnt: Decimal;
        UserSetup: Record "User Setup";
        UpdateEarnEnabled: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        /*
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);*/

    end;

    local procedure CheckDept(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        LectPayrollLine.RESET;
        LectPayrollLine.SETRANGE("No.", Rec."No.");
        LectPayrollLine.SETRANGE("Department Code", '');
        EXIT(LectPayrollLine.FINDFIRST);
    end;

    local procedure CheckCampus(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        LectPayrollLine.RESET;
        LectPayrollLine.SETRANGE("No.", Rec."No.");
        LectPayrollLine.SETRANGE(Campus, '');
        EXIT(LectPayrollLine.FINDFIRST);
    end;

    local procedure CheckAmnt(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        LectPayrollLine.RESET;
        LectPayrollLine.SETRANGE("No.", Rec."No.");
        LectPayrollLine.SETRANGE(Amount, 0);
        EXIT(LectPayrollLine.FINDFIRST);
    end;

    local procedure CheckEmpNo(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        LectPayrollLine.RESET;
        LectPayrollLine.SETRANGE("No.", Rec."No.");
        LectPayrollLine.SETRANGE("Employee No.", '');
        EXIT(LectPayrollLine.FINDFIRST);
    end;

    local procedure CheckUnitCode(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        LectPayrollLine.RESET;
        LectPayrollLine.SETRANGE("No.", Rec."No.");
        LectPayrollLine.SETRANGE("Unit Code", '');
        EXIT(LectPayrollLine.FINDFIRST);
    end;

    local procedure CheckPayrollCode(): Boolean
    var
        LectPayrollLine: Record "Lecturer Payroll Line";
    begin
        LectPayrollLine.RESET;
        LectPayrollLine.SETRANGE("No.", Rec."No.");
        LectPayrollLine.SETRANGE(Code, '');
        EXIT(LectPayrollLine.FINDFIRST);
    end;
}

