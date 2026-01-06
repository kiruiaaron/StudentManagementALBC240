page 51523488 Interviews
{
    CardPageID = "Interview Card";
    Editable = false;
    PageType = List;
    SourceTable = "Candidate Selection Header";
    SourceTableView = WHERE("Document Type"=FILTER(Interview));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No.";Rec."Document No.")
                {
                }
                field("Reference No.";Rec."Reference No.")
                {
                    Caption = 'Interview Invitation ID';
                }
                field("Vacancy ID";Rec."Vacancy ID")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field("Created On";Rec."Created On")
                {
                }
                field("Approval Status";Rec."Approval Status")
                {
                }
            }
        }
    }

    actions
    {
    }
}

