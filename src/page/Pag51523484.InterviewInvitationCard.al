page 51523484 "Interview Invitation Card"
{
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Attachment,Invoice,Approvals';
    SourceTable = "Candidate Selection Header";
    SourceTableView = WHERE("Document Type"=FILTER("Interview Invitation"));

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
                    Caption = 'Shortlisting ID';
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
                }
                field("Created On";Rec."Created On")
                {
                    Editable = false;
                }
                field(Posted;Rec.Posted)
                {
                    Caption = 'Active';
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
            part("Interviews Invitation Subform";51523485)
            {
                Caption = 'Interviews Invitation Subform';
               //todo SubPageLink = "Document No."=FIELD("Document No."),
                             // "Document Type"=FIELD("Document Type");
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
        }
        area(factboxes)
        {
            part(Attachments;"Attachment Factbox")
            {
                Caption = 'Attachments';
               //todo SubPageLink = "Document No."=FIELD("No. of openings");
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Interview Panels")
            {
                Image = SelectEntries;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
            }
            action("Required Documents")
            {
                Image = DocumentsMaturity;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
            }
            action("Get Shortlisted Candidates")
            {
                Image = SuggestCustomerPayments;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to suggest job applicants';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.GetShortlistedCandiates(Rec);
                    END
                end;
            }
            action("Notify Panelist")
            {
                Image = NewOpportunity;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to invite the panelitsts?';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.NotifyInterviewPanelist(Rec);
                    END
                end;
            }
            action("Invite Candidates")
            {
                Image = Alerts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to invite the candidates';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.NotifyInterviewCandidates(Rec);
                    END;
                    MESSAGE('Candidates Notified Successfully');
                end;
            }
            action("Send Offer Letter")
            {
                Image = AlternativeAddress;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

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
             //TODO   RunPageLink = "Document No."=FIELD("Document No.");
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
                    Rec.SETRANGE("Document No.",Rec."Document No.");
                    REPORT.RUN(69623,TRUE,FALSE,Rec);
                end;
            }
        }
    }

    var
        ApprovalEntries: Page "Approval Entries";
        Recruitment: Codeunit Recruitment;
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";
}

