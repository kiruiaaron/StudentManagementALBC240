page 51523289 "Advertising List"
{
    CardPageID = "Advertising Header Card";
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "Advertising Header";

    layout
    {
        area(content)
        {
            repeater("")
            {
                field("No.";Rec."No.")
                {
                }
                field("Job ID";Rec."Job ID")
                {
                }
                field("Job Description";Rec."Job Description")
                {
                }
                field(Date;Rec.Date)
                {
                }
                field(Priority;Rec.Priority)
                {
                }
                field(Positions;Rec.Positions)
                {
                }
                field(Approved;Rec.Approved)
                {
                }
                field("Date Approved";Rec."Date Approved")
                {
                }
                field("Documentation Link";Rec."Documentation Link")
                {
                }
                field("Start Date";Rec."Start Date")
                {
                }
                field("End Date";Rec."End Date")
                {
                }
                field("Turn Around Time";Rec."Turn Around Time")
                {
                }
                field("Job Status";Rec."Job Status")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Attachments;51523639)
            {
                Caption = 'Attachments';
                SubPageLink = "Document No."=FIELD("No.");
            }
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
    }
}

