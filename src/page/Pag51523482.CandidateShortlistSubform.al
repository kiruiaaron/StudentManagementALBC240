page 51523482 "Candidate Shortlist Subform"
{
    PageType = ListPart;
    SourceTable = "Candidate Shortlist Matrix";
    SourceTableView = WHERE("Document Type"=FILTER(Shortlisting));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No.";Rec."Application No.")
                {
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
                field("Shortlisting Outcome";Rec."Shortlisting Outcome")
                {
                    StyleExpr = ShortlistingStyle;
                }
                field("Committee Remarks";Rec."Committee Remarks")
                {
                    StyleExpr = ShortlistingStyle;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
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
              //TODO  RunPageLink = "Document No."=FIELD("Application No.");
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

    trigger OnAfterGetRecord()
    begin
        IF Rec."Shortlisting Outcome" = Rec."Shortlisting Outcome"::Recommended THEN
          ShortlistingStyle := 'Favorable'
        ELSE
          ShortlistingStyle := 'Unfavorable'
    end;

    var
        JobApplications: Record "HR Job Applications";
        ShortlistingStyle: Text[50];
}

