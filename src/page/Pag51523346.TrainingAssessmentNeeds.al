page 51523346 "Training Assessment Needs"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Training Assessment Needs";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Duration Units"; Rec."Duration Units")
                {
                }
                field(Duration; Rec.Duration)
                {
                }
                field(Description; Rec.Description)
                {
                    MultiLine = true;
                }
                field("Cost Of Training"; Rec."Cost Of Training")
                {
                }
                field(Location; Rec.Location)
                {
                }
                field(Qualification; Rec.Qualification)
                {
                }
                field("Need Source"; Rec."Need Source")
                {
                }
                field(Provider; Rec.Provider)
                {
                }
                field("Campus Code"; Rec."Campus Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Editable = false;
                }
            }
            part("Training Assess Evaluation"; "Training Assess Evaluation")
            {
                SubPageLink = Code = FIELD(Code);
                Visible = false;
            }
            part("10) Professional and Technical Qualification"; "Training Proffesional")
            {
                Caption = '10) Professional and Technical Qualification';
                SubPageLink = Code = FIELD(Code);
                Visible = false;
            }
            part("Training Course"; "Training Course")
            {
                SubPageLink = Code = FIELD(Code);
                Visible = false;
            }
            part("11) List the problems you experience in your work?"; "Training Challenges")
            {
                Caption = '11) List the problems you experience in your work?';
                SubPageLink = Code = FIELD(Code);
                Visible = false;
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
                        // ApprovalEntries.Setfilters(DATABASE::"Training Assessment Needs", DocumentType, Rec.Code);
                      //TODO  ApprovalEntries.RUN;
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
                        //ApprovalMgt.SendTrainingAppApprovalRequest(Rec);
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
                        //ApprovalMgt.CancelTrainingAppApprovalReq(Rec,TRUE,TRUE);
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

                        TrainingAssNeeds.SETRANGE(TrainingAssNeeds.Code, Rec.Code);
                        IF TrainingAssNeeds.FIND('-') THEN
                            REPORT.RUN(50200, TRUE, TRUE, TrainingAssNeeds);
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
        TrainingAssNeeds: Record "Training Assessment Needs";
}

