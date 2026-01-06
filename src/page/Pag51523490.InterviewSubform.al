page 51523490 "Interview Subform"
{
    PageType = ListPart;
    SourceTable = "Candidate Interview Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No.";Rec."Application No.")
                {
                    Editable = false;
                }
                field("First Name";Rec."First Name")
                {
                    Editable = false;
                }
                field("Middle Name";Rec."Middle Name")
                {
                    Editable = false;
                }
                field("Last Name";Rec."Last Name")
                {
                    Editable = false;
                }
                field("Candidate Attendance Status";Rec."Candidate Attendance Status")
                {
                }
                field("Interview Panel Score %";Rec."Interview Panel Score %")
                {
                    Caption = 'Panel Score %';
                }
                field("Candidate Ranking";Rec."Candidate Ranking")
                {
                    Caption = 'Panel Ranking';
                }
                field("Interview Panel Outcome";Rec."Interview Panel Outcome")
                {
                    Caption = 'Panel Outcome';
                }
                field("Interview Panel Remarks";Rec."Interview Panel Remarks")
                {
                    Caption = 'Panel Remarks';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Job Details")
            {
                action("Qualifications Summary")
                {

                    trigger OnAction()
                    begin
                        MESSAGE('');
                    end;
                }
            }
            group(JobApplication)
            {
            }
            action("Job Application")
            {
                Caption = 'Job Application';
                Image = Job;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Job Application Card";
                RunPageLink = "Application No"=FIELD("Application No.");
            }
            action(" Document Attachments")
            {
                Caption = ' Document Attachments';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Job Application Document Link";
              //TODO  RunPageLink = "Application No"=FIELD("Application No.");
            }
            action("Committee Attachment")
            {
                Caption = 'Committee Attachment';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
               //TODO RunPageLink = "Document No."=FIELD("Application No.");
            }
            action("Co&mments")
            {
                Caption = 'Co&mments';
                Image = ViewComments;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //ShowLineComments;
                end;
            }
        }
    }
}

