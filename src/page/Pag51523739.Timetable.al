page 51523739 Timetable
{
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    RefreshOnActivate = true;
    SourceTable = 51523404;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No.";Rec."No.")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Semester Code";Rec."Semester Code")
                {

                    trigger OnValidate()
                    var
                        Text000: Label 'Timetable for %1';
                    begin
                        rEC.Description:=STRSUBSTNO(Text000,Rec."Semester Code");
                    end;
                }
                field(Description;Rec.Description)
                {
                }
                field("Mode of Study";Rec."Mode of Study")
                {
                }
                field("Total Units";Rec."Total Units")
                {
                }
                field("Total Slots";Rec."Total Slots")
                {
                }
                field("Total Slots Taken";Rec."Total Slots Taken")
                {
                }
                field("Total Slots Available";Rec."Total Slots Available")
                {
                }
                field("Pending Approvals";Rec."Pending Approvals")
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field("Created Date";Rec."Created Date")
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
            part("Timetable Subform";51523740)
            {
                SubPageLink = "Timetable No."=FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Extract Units")
            {
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to extract timetable units?';
                begin
                     IF CONFIRM(Text000,TRUE) THEN
                    //TODO   TimetableManagement.ExtractUnits(Rec)
                    //TODO ELSE
                      EXIT;
                end;
            }
            action("Generate Slots")
            {
                Image = CreateSKU;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to generate timetable slots?';
                begin
                    IF CONFIRM(Text000,TRUE) THEN
                    //TODO  TimetableManagement.CreateTimeTableSlots(Rec)
                   // ELSE
                      EXIT;
                end;
            }
            action("Distribute Units")
            {
                Image = Allocate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to distribute timetable units?';
                begin
                    IF CONFIRM(Text000,TRUE) THEN
                    //TODO  TimetableManagement.DistributeUnitsRandomly(Rec)
                    //ELSE
                      EXIT;
                end;
            }
            action("Clear Units")
            {
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to clear units from timetable?';
                begin
                    IF CONFIRM(Text000,TRUE) THEN
                   //TODO   TimetableManagement.ClearUnitsfromTimetable(Rec)
                   // ELSE
                      EXIT;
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
                        Error000: Label 'Procurement Plan %1 has no lines';
                        Error001: Label 'Procurement Plan %1 is not balanced';
                        Error002: Label '%1 cannot exceed %2';
                    begin
                        Rec.TESTFIELD("Campus Code");
                        Rec.TESTFIELD("Semester Code");
                        Rec.TESTFIELD(Description);
                        Rec.TESTFIELD("Mode of Study");
                     //todo   IF ApprovalsMgmt.CheckTimetableApprovalPossible(Rec) THEN
                       //todo   ApprovalsMgmt.OnSendTimetableForApproval(Rec);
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
                       //todo ApprovalsMgmt.OnCancelTimetableApprovalRequest(Rec);
                    end;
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
                        ApprovalsMgmt.ApproveRecordApprovalRequest(rEC.RECORDID);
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
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Timetable Units")
            {
                Image = SuggestGrid;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page 51523746;
             //todo   RunPageLink = "Timetable No."=FIELD("No.");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        IF Rec.Status=Rec.Status::New THEN
          CurrPage.EDITABLE(TRUE)
        ELSE
          CurrPage.EDITABLE(FALSE)
    end;

    var
       //todo TimetableManagement: Codeunit "Course Registration";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        IF Rec.Status=Rec.Status::Approved THEN
          OpenApprovalEntriesExist:=TRUE;
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

