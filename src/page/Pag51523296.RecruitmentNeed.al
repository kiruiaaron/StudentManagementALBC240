page 51523296 "Recruitment Need"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Card;
    ApplicationArea = All;
   //todo SourceTable = "Recruitment Needs";

    layout
    {
        area(content)
        {
            group(Group)
            {
                //todo field("Need Code"; Rec."Need Code")
                // {
                // }
                // field("Job ID"; Rec."Job ID")
                // {
                // }
                // field(Date; Rec.Date)
                // {
                // }
                // field(Priority; Rec.Priority)
                // {
                // }
                // field(Positions; Rec.Positions)
                // {
                // }
                // field(Approved; Rec.Approved)
                // {
                // }
                // field("Date Approved"; Rec."Date Approved")
                // {
                // }
                // field(Description; Rec.Description)
                // {
                // }
                // field(Stage; Rec.Stage)
                // {
                // }
                // field(Score; Rec.Score)
                // {
                // }
                // field("Stage Code"; Rec."Stage Code")
                // {
                // }
                // field(Qualified; Rec.Qualified)
                // {
                // }
                // field("No Filter"; Rec."No Filter")
                // {
                // }
                // field("Start Date"; Rec."Start Date")
                // {
                // }
                // field("End Date"; Rec."End Date")
                // {
                // }
                // field("Documentation Link"; Rec."Documentation Link")
                // {
                // }
                // field("Turn Around Time"; Rec."Turn Around Time")
                // {
                // }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Show")
            {
                Caption = '&Show';
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = Comment;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition","Training Evaluation","Recruitment Need";
                    begin
                        DocumentType := DocumentType::"Recruitment Need";
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Approvals")
                {
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Training Application","Training Evaluation","Recruitment Need";
                     //todo   ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := DocumentType::"Recruitment Need";
                        // ApprovalEntries.Setfilters(DATABASE::"Recruitment Needs", DocumentType, Rec."Need Code");//todo
                     //todo   ApprovalEntries.RUN;
                    end;
                }
                action("&Send Approval &Request")
                {
                    Caption = '&Send Approval &Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Send this Application for Approval?', TRUE) = FALSE THEN EXIT;
                        // IF ApprovalMgt.CheckRecruitmentRecApprovalsWorkflowEnabled(Rec) THEN
                        //     ApprovalMgt.OnSendRecruitmentRecForApproval(Rec);//todo
                    end;
                }
                action("&Cancel Approval request")
                {
                    Caption = '&Cancel Approval request';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to cancel the approval request', TRUE) = FALSE THEN EXIT;
                        //todo  ApprovalMgt.OnCancelRecruitmentRecApprovalRequest(Rec);
                    end;
                }
                action("&Print")
                {
                    Caption = '&Print';
                    Image = PrintForm;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Status,Status::Approved);

                        //todo RecruitmentNeed.SETRANGE(RecruitmentNeed."Need Code", Rec."Need Code");
                        // IF RecruitmentNeed.FIND('-') THEN
                        //     REPORT.RUN(50200, TRUE, TRUE, RecruitmentNeed);
                    end;
                }
                action("<A ction1102755042>")
                {
                    Caption = 'Re-Open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;
                }
            }
        }
    }

    var
     //todo   RecruitmentNeed: Record "Recruitment Needs";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
}

