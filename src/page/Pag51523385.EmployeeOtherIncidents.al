
page 51523385 "Employee Other Incidents"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = 5200;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                // field("No."; Rec."No.")
                // {
                // }//todo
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
                field(Gender; Rec.Gender)
                {
                }
                // field(Position; Rec.Position)
                // {
                // }//todo
            }
            part("Other Incidents"; "Other Incidents")
            {
                SubPageLink = "Employee No"=FIELD("No.");
            }
        }
    }

    actions
    {
    }

    var
        KPACode: Code[20];
        Text19023373: Label 'Other Incidents';
}

