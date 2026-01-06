page 51523220 "Employee Disciplinary Cases"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            group(General)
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
                field("ID Number"; Rec."ID Number")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Contract Type"; Rec."Contract Type")
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
            }
            part("Emp Disciplinary Cases"; "Emp Disciplinary Cases")
            {
                SubPageLink = "Employee No"=FIELD("No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Monetary Implications")
            {
                Caption = 'Monetary Implications';
            }
        }
    }
}

