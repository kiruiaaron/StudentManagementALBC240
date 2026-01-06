page 51523481 "Candidate Shortlist"
{
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Attachment,Invoice,Approvals';
    SourceTable = 51523370;
    SourceTableView = WHERE("Document Type"=FILTER(Shortlisting));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Document No.";Rec."Document No.")
                {
                }
                field("Document Date";Rec."Document Date")
                {
                }
                field("Interview Invitation No.";Rec."Interview Invitation No.")
                {
                    Visible = false;
                }
                field("Vacancy ID";Rec."Vacancy ID")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Commitee ID";Rec."Commitee ID")
                {
                }
                field("Selection Committee Chair";Rec."Selection Committee Chair")
                {
                    Visible = false;
                }
                field("Lead HR Officer";Rec."Lead HR Officer")
                {
                }
                field(Department;Rec.Department)
                {
                }
                field("Approval Status";Rec."Approval Status")
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field("Created On";Rec."Created On")
                {
                }
            }
            part("Candidate Shortlist Subform";51523482)
            {
                Caption = 'Candidate Shortlist Subform';
                //TODO SubPageLink =" Document Type"=FIELD("Document Type"),
                //               "Document No"=FIELD("Document No."),
                //               "Vacancy ID"=FIELD("Vacancy ID");
            }
            group("Vacancy Details")
            {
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
                field("Employee Type";Rec."Employee Type")
                {
                }
                field("Type Of Contract";Rec."Type Of Contract")
                {
                }
                field("Application Closing Date";Rec."Application Closing Date")
                {
                }
                field("Application Closing Time";Rec."Application Closing Time")
                {
                }
                field("Planned Start Date";Rec."Planned Start Date")
                {
                }
                field("Planned end Date";Rec."Planned end Date")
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
            part(Attachments;51523639)
            {
                Caption = 'Attachments';
                //todo SubPageLink = "Document No."=FIELD("No. of openings");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Generate Longlist")
            {
                Image = LiFo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to generate the longlist for the vacancy %1?';
                    TXT002: Label 'The longlist has been succesfully generated';
                begin
                    IF CONFIRM(TXT001,TRUE,Rec."Job Title")=TRUE THEN BEGIN
                    //  Recruitment.ShortlistBasedOnDefinedParameters(Rec);
                      //Recruitment.FnShortlistBasedOnDefinedParameters2(Rec);
                      MESSAGE(TXT002);
                    END;
                end;
            }
            action("Default Shortlisting Score Codes")
            {
                Image = DefaultFault;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
              //todo  RunObject = Page 51523694;
                RunPageMode = View;
                Visible = false;
            }
            action("Suggest Shortlisting Criteria")
            {
                Image = SuggestCapacity;
                Promoted = true;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    TXT001: Label 'The Requirements have been succesfully suggested';
                    TXT002: Label 'Are you sure you want to suggest the shortlisting criteria';
                begin
                    IF CONFIRM(TXT002)=TRUE THEN BEGIN
                  //todo  Recruitment.SuggestShortlistCriteria(Rec);
                      MESSAGE(TXT001);
                    END
                end;
            }
            action("Suggest Job Applications")
            { 
                Caption = 'Suggest Applicants';
                Image = SuggestCustomerPayments;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
               Visible = Rec."Approval Status"=0;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to suggest job applicants';
                begin
                    IF CONFIRM(TXT001)=TRUE THEN BEGIN
                    Recruitment.FnSuggestapplicants(Rec);
                    END
                end;
            }
            action(Post)
            {
                Caption = 'Recommend For Interview';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    TXT001: Label 'The document has been posted succesfully';
                    TXT002: Label 'Are you sure you want to post the shortlisting Voucher';
                begin
                    Rec.TESTFIELD(Posted,FALSE);
                    IF CONFIRM(TXT002,TRUE,Rec."Job Title")=TRUE THEN BEGIN
                     Recruitment.CreateInterviewInvitation(Rec);
                      MESSAGE(TXT001);
                    END;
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
            action(Attachment)
            {
                Caption = 'Attachment';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page Attachments;
              //todo  RunPageLink = "Document No."=FIELD("Document No.");
            }
        }
        area(navigation)
        {
            group(Shortlisting)
            {
                Visible = false;
                action("Shortlisting Criteria")
                {
                    Caption = 'Shortlisting Criteria';
                    Image = GainLossEntries;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunPageMode = Edit;
                    Visible = false;
                }
                action("Candidate Shortlist Committee")
                {
                    Caption = 'Candidate Shortlist Committee';
                    Image = Components;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                }
            }
            group("Long Listing")
            {
                action("Failed Education")
                {
                    Image = FaultDefault;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                }
                action("Failed Management Experience")
                {
                    Image = MakeAgreement;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                }
                action("Failed Work Experience")
                {
                    Image = EditForecast;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                }
            }
        }
        area(reporting)
        {
            action(Print)
            {

                trigger OnAction()
                begin
                    Rec.SETRANGE("Document No.",Rec."Document No.");
                    REPORT.RUN(51523266,TRUE,FALSE,Rec);
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                       //Todo IF ApprovalsMgmtCu.CheckCandidateSelectionHeaderApprovalPossible(Rec) THEN
                         //Todo ApprovalsMgmtCu.OnSendCandidateSelectionHeaderForApproval(Rec);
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
                       //Todo IF ApprovalsMgmtCu.CheckCandidateSelectionHeaderApprovalPossible(Rec) THEN
                       //Todo   ApprovalsMgmtCu.OnCancelCandidateSelectionHeaderApprovalRequest(Rec);
                    end;
                }
            }
        }
    }

    var
        Recruitment: Codeunit Recruitment;
        ApprovalEntries: Page "Approval Entries";
        ApprovalsMgmtCu: Codeunit "Approvals Mgmt.";
}

