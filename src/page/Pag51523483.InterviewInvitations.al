page 51523483 "Interview Invitations"
{
    Caption = 'Interview Invitations';
    CardPageID = "Interview Invitation Card";
    Editable = false;
    PageType = List;
    SourceTable = "Candidate Selection Header";
    SourceTableView = WHERE("Document Type"=FILTER("Interview Invitation"));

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
                    Caption = 'Shortlisting ID';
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
            }
        }
    }

    actions
    {
    }
}

