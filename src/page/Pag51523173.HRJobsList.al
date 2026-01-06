page 51523173 "HR Jobs List"
{
    CardPageID = "HR Jobs Card";
    DelayedInsert = false;
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    PromotedActionCategories = 'New,Process,Report,Functions,Job';
    RefreshOnActivate = true;
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                    Caption = 'Job Title';
                }
                field("Position Reporting to"; Rec."Position Reporting to")
                {
                    Caption = 'Immediate Supervisor';
                }
                field("Dimension 1"; Rec."Dimension 1")
                {
                }
                field("Dimension 3"; Rec."Dimension 3")
                {
                }
                field(Grade; Rec.Grade)
                {
                }
                field(Objective; Rec.Objective)
                {
                    Caption = 'Objective/Function';
                    MultiLine = true;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                }
                field("Probation Period"; Rec."Probation Period")
                {
                }
                field("No of Posts"; Rec."No of Posts")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Outlook; Outlook)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Enabled = false;
                Visible = false;
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Enabled = false;
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition",Job;
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := DocumentType::Job;
                        // ApprovalEntries.Setfilters(DATABASE::Table39005634, DocumentType, Rec."Job ID");//todo
                        ApprovalEntries.RUN;
                    end;
                }
                action("Send Approval Request")
                {
                    Caption = 'Send Approval Request';
                    Enabled = false;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    begin
                        /*
                        IF CONFIRM('Send this job position for Approval?',TRUE)=FALSE THEN EXIT;
                        AppMgmt.SendJobApprovalReq(Rec);
                        */

                    end;
                }
                action("Cancel Approval Request")
                {
                    Caption = 'Cancel Approval Request';
                    Enabled = false;
                    Image = CancelAllLines;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    begin
                        /*
                        IF CONFIRM('Cancel Approval Request?',TRUE)=FALSE THEN EXIT;
                        AppMgmt.CancelJobAppRequest(Rec,TRUE,TRUE);
                         */

                    end;
                }
            }
            group(Job)
            {
                Caption = 'Job';
                action("Job Card")
                {
                    Caption = 'Job Card';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Jobs Card";
                    RunPageLink = "Job ID" = FIELD("Job ID");
                }
                action("Raise Requisition")
                {
                    Caption = 'Raise Requisition';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Category5;
                    //  RunObject = Page 39006162; RunPageLink = Field2=FIELD("Job ID");//todo
                    RunPageOnRec = false;

                    trigger OnAction()
                    begin
                        CurrPage.CLOSE;
                    end;
                }
                action(Requirements)
                {
                    Caption = 'Requirements';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Category5;
                    //   RunObject = Page 39006166; RunPageLink = Field1=FIELD("Job ID");//todo
                }
                action(Responsibilities)
                {
                    Caption = 'Responsibilities';
                    Image = JobResponsibility;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Job Responsiblities Lines1";
                    RunPageLink = Responsibility = FIELD("Job ID");
                }
                action(Occupants)
                {
                    Caption = 'Occupants';
                    Image = ContactPerson;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Job Occupants";
                    RunPageLink = "Job ID" = FIELD("Job ID");
                }
                action("ShortListing Criteria")
                {
                    Caption = 'ShortListing Criteria';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category4;
                    //todo RunObject = Page 39006179;
                    Visible = true;
                }
            }
        }
    }
}

