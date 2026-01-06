page 51523480 "Candidate Shortlists"
{
    Caption = 'Candidate Shortlists';
    CardPageID = "Candidate Shortlist";
    Editable = false;
    PageType = List;
    SourceTable = "Candidate Selection Header";
    SourceTableView = WHERE("Document Type"=FILTER(Shortlisting));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No.";Rec."Document No.")
                {
                }
                field("Document Date";Rec."Document Date")
                {
                }
                field("Position ID";Rec."Position ID")
                {
                }
                field("Vacancy ID";Rec."Vacancy ID")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Lead HR Officer";Rec."Lead HR Officer")
                {
                }
                field("Document Status";Rec."Document Status")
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

    trigger OnOpenPage()
    var
        //todo CommiteeAppointment: Record "51523318";
        UserSetup: Record "User Setup";
       //todo CommiteeMembers: Record "51523319";
        SelectedDocNos: Text;
        CandidateSelectionHeader: Record "Candidate Selection Header";
        UserPersonalization: Record "User Personalization";
        //todo "Profile": Record "2000000072";
    begin
    end;

    var
        TempCandidateSelectionHeader: Record "Candidate Selection Header" temporary;
}

