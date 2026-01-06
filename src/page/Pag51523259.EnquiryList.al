
page 51523259 "Enquiry List"
{
    CardPageID = "Enquiry Form";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Enquiry Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Enquiry No."; Rec."Enquiry No.")
                {
                }
                field("Enquiry Date"; Rec."Enquiry Date")
                {
                }
                field("Name(Surname First)"; Rec."Name(Surname First)")
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Passport/National ID Number"; Rec."Passport/National ID Number")
                {
                }
                field("Permanent Home Address"; Rec."Permanent Home Address")
                {
                }
                field("Correspondence Address"; Rec."Correspondence Address")
                {
                }
                field("Home Telephone No."; Rec."Home Telephone No.")
                {
                }
                field("Office Telephone No."; Rec."Office Telephone No.")
                {
                }
                field("Mobile Number"; Rec."Mobile Number")
                {
                }
                field("Fax Number"; Rec."Fax Number")
                {
                }
                field("Email Address"; Rec."Email Address")
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Programme Stage"; Rec."Programme Stage")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Application Fee Receipt No."; Rec."Application Fee Receipt No.")
                {
                }
                field("Application Form Filled"; Rec."Application Form Filled")
                {
                }
                field("Student Type"; Rec."Student Type")
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
                field("KSPS No"; Rec."KSPS No")
                {
                }
                field("Registration No"; Rec."Registration No")
                {
                }
                field("Registrar Approved"; Rec."Registrar Approved")
                {
                }
                field("Enquiry Type"; Rec."Enquiry Type")
                {
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                }
                field(Intake; Rec.Intake)
                {
                }
                field("Introduced By"; Rec."Introduced By")
                {
                }
                field(Closed; Rec.Closed)
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
                // field("Branch Name"; Rec.BName)
                // {
                // }//TODO
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Card)
            {
                Image = Card;
                RunObject = Page "Enquiry Form";
                RunPageLink = "Enquiry No." = FIELD("Enquiry No.");
            }
        }
    }

    var
        BName: Text;
        DimensionValue: Record "Dimension Value";
}

