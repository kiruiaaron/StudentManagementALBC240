page 51523485 "Interview Invitation Subform"
{
    PageType = ListPart;
    SourceTable = "Candidate Interview Line";
    SourceTableView = WHERE("Document Type"=FILTER("Interview Invitation"));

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
                field("Interview Date";Rec."Interview Date")
                {
                }
                field("Interview Start Time";Rec."Interview Start Time")
                {
                }
                field("Interview End Time";Rec."Interview End Time")
                {
                }
                field("Interview Venue";Rec."Interview Venue")
                {
                }
                field("Room No.";Rec."Room No.")
                {
                }
                field("Candidate Attendance Status";Rec."Candidate Attendance Status")
                {
                }
                field("Mobile Phone No.";Rec."Mobile Phone No.")
                {
                }
                field(Email;Rec.Email)
                {
                }
                field(Notified;Rec.Notified)
                {
                }
                field("Notified On";Rec."Notified On")
                {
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
               ///todo RunPageLink = "Application No"=FIELD("Application No.");
            }
            action("Committee Attachment")
            {
                Caption = 'Committee Attachment';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page Attachments;
             //TODO   RunPageLink = "Document No."=FIELD("Application No.");
            }
            action("Co&mments")
            {
                Caption = 'Co&mments';
                Image = ViewComments;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.ShowLineComments;
                end;
            }
        }
    }
}

