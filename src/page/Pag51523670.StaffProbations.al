

page 51523670 "Staff Probations"
{
    CardPageID = "Staff Probation";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Staff Probation Appraisal";
    //todo   SourceTableView = WHERE(Status = FILTER(Open | Pending Approval));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Appraisal Type"; Rec."Appraisal Type")
                {
                }
                field(Stages; Rec.Stages)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                }
                field("Appraiser ID"; Rec."Appraiser ID")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Approvals")
            {
                Caption = '&Approvals';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    DocumentType := DocumentType::StaffAppraisal;
                    //todo ApprovalEntries.Setfilters(DATABASE::"Staff Probation Appraisal", DocumentType, Rec."Appraisal No");
                    ApprovalEntries.RUN;
                end;
            }
        }
    }

    var
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Employee Appraisal",StaffAppraisal;
        ApprovalEntries: Page "Approval Entries";
}

