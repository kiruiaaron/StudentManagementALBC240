
page 51523426 "ACA-Clearance View Card Unedit"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "ACA-Clearance";

    layout
    {
        area(content)
        {
            group("Student Clearance Details")
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Clearance Status";Rec."Clearance Status")
                {
                    Editable = true;
                }
                field("Pending Approver"; Rec."Pending Approver")
                {
                    Editable = false;
                }
                field("Clearance Initiated By";Rec."Clearance Initiated By")
                {
                    Editable = false;
                }
                field("Clearance Initiated Date";Rec."Clearance Initiated Date")
                {
                    Editable = false;
                }
                field("Clearance Initiated Time";Rec."Clearance Initiated Time")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

