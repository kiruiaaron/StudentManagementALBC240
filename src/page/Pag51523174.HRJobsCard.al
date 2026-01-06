
page 51523174 "HR Jobs Card"
{
    PageType = Card;
    ApplicationArea = All;
    PromotedActionCategories = 'New,Process,Report,Functions,Job';
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Job ID"; Rec."Job ID")
                {
                    Importance = Promoted;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Importance = Promoted;
                }
                field("Position Reporting to"; Rec."Position Reporting to")
                {
                    Importance = Promoted;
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
                }
                field("No of Posts"; Rec."No of Posts")
                {
                }
                field("Occupied Position"; Rec."Occupied Position")
                {
                }
                field("Vacant Posistions"; Rec."Vacant Posistions")
                {
                }
                field("Key Position"; Rec."Key Position")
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
                action("Raise Requisition")
                {
                    Caption = 'Raise Requisition';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Category5;
                    //todo  RunObject = Page 39006162;
                    //todo  RunPageLink = Field2 = FIELD("Job ID");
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
                    //todo  RunObject = Page 39006166;
                    //todo RunPageLink = Field1 = FIELD("Job ID");
                }
                // separator()
                // {
                // }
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
                // separator()
                // {
                // }
                action("ShortListing Criteria")
                {
                    Caption = 'ShortListing Criteria';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category4;
                    //todo  RunObject = Page 39006179;
                    Visible = true;
                }
                action("Position Supervised")
                {
                    Caption = 'Position Supervised';
                    Image = Position;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "J. Position Supervised";
                    RunPageLink = "Job ID" = FIELD("Job ID");
                }
                action("Job Specification")
                {
                    Caption = 'Job Specification';
                    Image = Skills;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "J. Specification";
                    RunPageLink = "Job ID" = FIELD("Job ID");
                }
                // separator()
                // {
                // }
                action("Key Responsibilities")
                {
                    Caption = 'Key Responsibilities';
                    Image = Resource;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "J. Responsiblities";
                    RunPageLink = "Job ID" = FIELD("Job ID");
                }
                action("Working Relationships")
                {
                    Caption = 'Working Relationships';
                    Image = Relationship;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "J. Working Relationships";
                    RunPageLink = "Job ID" = FIELD("Job ID");
                }
                // separator()
                // {
                // }//todo
                action("Vacant Positions")
                {
                    Caption = 'Vacant Positions';
                    Image = ViewJob;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Vacant Positions";
                }
                action("Over Staffed Positions")
                {
                    Caption = 'Over Staffed Positions';
                    Image = Overdue;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Over Staffed Positions";
                }
            }
        }
    }

    var
        HREmployees: Record Employee;
}

