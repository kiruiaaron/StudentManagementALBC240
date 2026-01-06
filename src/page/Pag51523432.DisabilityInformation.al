page 51523432 "Disability Information"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Disability Information";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                }
                field("Are you living with Disability"; Rec."Are you living with Disability")
                {
                    Caption = 'Are you living with a disability?';
                }
                field("Nature of disability"; Rec."Nature of disability")
                {
                    Caption = 'What is the nature of disability?';
                }
                field(Description; Rec.Description)
                {
                }
                field("NC for person disabilty"; Rec."NC for person disabilty")
                {
                    Caption = 'Are you registered with National council for person with disabilities?';
                }
                field("Membership No."; Rec."Membership No.")
                {
                }
                field("No."; Rec."No.")
                {
                    HideValue = false;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    HideValue = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

