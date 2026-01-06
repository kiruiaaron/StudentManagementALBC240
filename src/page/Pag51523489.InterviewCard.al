page 51523489 "Interview Card"
{
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Attachment,Invoice,Approvals';
    SourceTable = "Candidate Selection Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Document No.";Rec."Document No.")
                {
                    Editable = false;
                }
                field("Document Date";Rec."Document Date")
                {
                    Editable = false;
                }
                field("Reference No.";Rec."Reference No.")
                {
                    Caption = 'Interview Invitation ID';
                }
                field("Vacancy ID";Rec."Vacancy ID")
                {
                    Editable = false;
                }
                field(Description;Rec.Description)
                {
                    Caption = 'Description';
                }
                field("Commitee ID";Rec."Commitee ID")
                {
                }
                field("Lead HR Officer";Rec."Lead HR Officer")
                {
                    Importance = Additional;
                }
                field("Planned Start Date";Rec."Planned Start Date")
                {
                }
                field("Planned end Date";Rec."Planned end Date")
                {
                }
                field("Additional Comments";Rec."Additional Comments")
                {
                }
                field("Created By";Rec."Created By")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Created On";Rec."Created On")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Approval Status";Rec."Approval Status")
                {
                }
                group("Shortlisting Fields")
                {
                    Visible = false;
                    field("Minimum Academic Qualification";Rec."Minimum Academic Qualification")
                    {
                    }
                    field("Min Academic Hierarchy Pointer";Rec."Min Academic Hierarchy Pointer")
                    {
                    }
                    field("Minimum Work Experience";Rec."Minimum Work Experience")
                    {
                    }
                    field("Minimum Mngmnt Experience";Rec."Minimum Mngmnt Experience")
                    {
                    }
                }
                group(Statistics)
                {
                    Visible = false;
                    field("No. of Submitted Applications";Rec."No. of Submitted Applications")
                    {
                    }
                    field("No. of Apptitude Invitees";Rec."No. of Apptitude Invitees")
                    {
                    }
                    field("No. of Final Shortlisted Candi";Rec."No. of Final Shortlisted Candi")
                    {
                        Caption = 'No. of Final Shortlisted Candidates';
                    }
                    field("Missed Academic Total";Rec."Missed Academic Total")
                    {
                    }
                    field("Missed Management Total";Rec."Missed Management Total")
                    {
                    }
                    field("Missed General Total";Rec."Missed General Total")
                    {
                    }
                }
            }
            part("Interview Subform";"Interview Subform")
            {
                //Todo SubPageLink = "Document No."=FIELD("Document No."),
                //               "Document Type"=FIELD("Document Type");
            }
            group("Vacancy Details")
            {
                Editable = false;
                Visible = false;
                field("Position ID";Rec."Position ID")
                {
                }
                field("Job Title";Rec."Job Title")
                {
                }
                field("No. of openings";Rec."No. of openings")
                {
                }
                field(Campus;Rec.Campus)
                {
                }
                field(Department;Rec.Department)
                {
                }
                field(Region;Rec.Region)
                {
                }
                field("Seniority Level";Rec."Seniority Level")
                {
                }
                field("Default Terms of Service Code";Rec."Default Terms of Service Code")
                {
                }
                field("Employee Type";Rec."Employee Type")
                {
                }
            }
            group(Remarks)
            {
                Caption = 'Remarks';
                field("Remarks 1";Rec."Remarks 1")
                {
                    Caption = 'Panel Resolution 1';
                    ColumnSpan = 4;
                    MultiLine = true;
                }
                field("Remarks 2";Rec."Remarks 2")
                {
                    Caption = 'Panel Resolution 2';
                    MultiLine = true;
                }
                field("Remarks 3";Rec."Remarks 3")
                {
                    Caption = 'HR Remarks';
                    MultiLine = true;
                }
                field("Remarks 4";Rec."Remarks 4")
                {
                    Caption = 'DVC Remarks';
                    MultiLine = true;
                }
                field("Remarks 5";Rec."Remarks 5")
                {
                    Caption = 'VC Remarks';
                    MultiLine = true;
                }
            }
        }
        area(factboxes)
        {
            part(Attachments;"Attachment Factbox")
            {
                Caption = 'Attachments';
              //todo  SubPageLink = "Document No."=FIELD("No. of openings");
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Get Invited Candidates")
            {
                Image = SuggestCustomerPayments;
                Promoted = true;
                PromotedIsBig = true;
                Visible = Rec."Approval Status"=0;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to suggest recommended candidates?';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.GetInvitedCandidates(Rec);
                    END
                end;
            }
            action("Send Regret Notification")
            {
                Image = AlternativeAddress;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = Rec."Approval Status"=2;

                trigger OnAction()
                var
                    TXT001: Label 'Send regret letters to disqualified candidates';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.SendRegretLetter(Rec);
                    END
                end;
            }
            action("Send Offer Letter")
            {
                Image = AlternativeAddress;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = Rec."Approval Status"=2;

                trigger OnAction()
                var
                    TXT001: Label 'Send regret letters to disqualified candidates';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.SendRegretLetter(Rec);
                    END
                end;
            }
            action(Attachment)
            {
                Caption = 'Attachment';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
               //todo RunPageLink = "Document No."=FIELD("Document No.");
            }
        }
        area(reporting)
        {
            action(Print)
            {
                Image = Print;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;

                trigger OnAction()
                begin
                   ReC.SETRANGE("Document No.",rEC."Document No.");
                    REPORT.RUN(69623,TRUE,FALSE,Rec);
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Approvals")
                {
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        //ApprovalEntries.Setfilters(DATABASE::"HR Leave Application",15,"Document No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                       //TODO IF ApprovalsMgmtCu.CheckCandidateSelectionHeaderApprovalPossible(Rec) THEN
                        //TODO  ApprovalsMgmtCu.OnSendCandidateSelectionHeaderForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //TODO IF ApprovalsMgmtCu.CheckCandidateSelectionHeaderApprovalPossible(Rec) THEN
                         //TODO ApprovalsMgmtCu.OnCancelCandidateSelectionHeaderApprovalRequest(Rec);
                    end;
                }
            }
        }
    }

    var
        ApprovalEntries: Page "Approval Entries";
        Recruitment: Codeunit Recruitment;
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";
}

