page 51523700 "Space Booking"
{
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Invoice,Request Approval';
    RefreshOnActivate = true;
    SourceTable = "Space Booking";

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
                field("Space Code";Rec."Space Code")
                {
                    ShowMandatory = true;
                }
                field("Space Name";Rec."Space Name")
                {
                }
                field("Booking Start Date";Rec."Booking Start Date")
                {
                    ShowMandatory = true;
                }
                field("Booking End Date";Rec."Booking End Date")
                {
                    ShowMandatory = true;
                }
                field("No of Days Booked";Rec."No of Days Booked")
                {
                    BlankZero = true;
                }
                field("Booking Start Time";Rec."Booking Start Time")
                {
                    ShowMandatory = true;
                }
                field("No. of Hours";Rec."No. of Hours")
                {
                    Caption = 'Duration Booked (Hours)';
                    ShowMandatory = true;
                }
                field("Booking End Time";Rec."Booking End Time")
                {
                }
                field("Next Available Time";Rec."Next Available Time")
                {
                }
                field(Description;Rec.Description)
                {
                    Caption = 'Purpose of Booking';
                    ShowMandatory = true;
                }
                field("No. of Attendees";Rec."No. of Attendees")
                {
                    ShowMandatory = true;
                }
                field("Prefereed Layout";Rec."Prefereed Layout")
                {
                    ShowMandatory = true;
                }
                field(Capacity;Rec.Capacity)
                {
                }
                field("Pending Approvals";Rec."Pending Approvals")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Requested By";Rec."Requested By")
                {
                }
                field("Requested Date";Rec."Requested Date")
                {
                }
                field("Requested Time";Rec."Requested Time")
                {
                }
                field(Status;Rec.Status)
                {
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
                        Rec.TESTFIELD("Campus Code");
                        Rec.TESTFIELD("Space Code");
                        Rec.TESTFIELD("Booking Start Date");
                        Rec.TESTFIELD("Booking End Date");
                        Rec.TESTFIELD("Booking Start Time");
                        Rec.TESTFIELD("Booking End Time");
                        Rec.TESTFIELD("No. of Hours");
                        Rec.TESTFIELD(Description);
                        Rec.TESTFIELD("No. of Attendees");
                        Rec.TESTFIELD("Prefereed Layout");

                        Rec.CheckBookingOverlap;

                       //todo IF ApprovalsMgmt.CheckSpaceBookingApprovalPossible(Rec) THEN
                       ///todo   ApprovalsMgmt.OnSendSpaceBookingForApproval(Rec);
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
                      //todo  ApprovalsMgmt.OnCancelSpaceBookingApprovalRequest(Rec);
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
                    end;
                }
            }
            group(Prints)
            {
                Caption = 'Print';
                Image = Print;
                action(Print)
                {
                    ApplicationArea = Basic,Suite;
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';

                    trigger OnAction()
                    begin
                       //todo REPORT.RUN(REPORT::"Space Booking Form",TRUE,FALSE,Rec);
                    end;
                }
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

