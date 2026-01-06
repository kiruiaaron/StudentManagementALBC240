page 51523360 Applicants
{
    CardPageID = "Applicant Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Applicants;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field(Initials; Rec.Initials)
                {
                }
            }
        }
    }

    actions
    {
    }
}

