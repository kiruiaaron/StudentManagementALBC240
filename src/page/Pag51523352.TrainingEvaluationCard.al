page 51523352 "Training Evaluation Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Training Evaluation";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Evaluation  Date"; Rec."Evaluation  Date")
                {
                    Editable = false;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Editable = false;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field(Designation; Rec.Designation)
                {
                    Editable = false;
                }
                field("Department Code"; Rec."Department Code")
                {
                    Editable = false;
                }
                field("Request No"; Rec."Request No")
                {
                    Caption = 'Select Training ';
                    NotBlank = true;
                }
                field("Training Insitution"; Rec."Training Insitution")
                {
                    Editable = false;
                }
                field(Venue; Rec.Venue)
                {
                    Editable = false;
                }
                field("Planned Start Date"; Rec."Planned Start Date")
                {
                    Caption = 'From';
                    Editable = false;
                }
                field("Planned End Date"; Rec."Planned End Date")
                {
                    Caption = 'To';
                    Editable = false;
                }
                field("No. Of Days"; Rec."No. Of Days")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Qualification Type"; Rec."Qualification Type")
                {
                    NotBlank = true;
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Course Title';
                    Editable = false;
                }
                field("Qualification Code"; Rec."Qualification Code")
                {
                    NotBlank = false;
                }
                field("Total Score %"; Rec."Total Score %")
                {
                    Editable = false;
                }
            }
            part("Training Evaluation-Selection"; "Training Evaluation Lines")
            {
                Caption = 'Training Evaluation-Selection';
                SubPageLink = "Evaluation No" = FIELD("No.");
                SubPageView = SORTING("Evaluation No");
            }
            part("Training Evaluation-Narrative"; "Training Evaluation-Narrative")
            {
                SubPageLink = "Evaluation No" = FIELD("No.");
                SubPageView = SORTING("Evaluation No");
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
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition";
                    begin
                        DocumentType := DocumentType::"Training Application";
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
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval";
                     //TODO   ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := DocumentType::"Training Requisition";
                        // ApprovalEntries.Setfilters(DATABASE::"Training Evaluation", DocumentType, Rec."No.");
                     //TODO   ApprovalEntries.RUN;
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
                        // IF ApprovalMgt.CheckTrainingEVApprovalsWorkflowEnabled(Rec) THEN
                        //     ApprovalMgt.OnSendTrainingEVForApproval(Rec);//todo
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
                        //todo  ApprovalMgt.OnCancelTrainingEVApprovalRequest(Rec);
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

                        TrainingEvaluation.SETRANGE(TrainingEvaluation."No.", Rec."No.");
                        IF TrainingEvaluation.FIND('-') THEN
                            REPORT.RUN(50200, TRUE, TRUE, TrainingEvaluation);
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
        TrainingEvaluation: Record "Training Evaluation";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
}

