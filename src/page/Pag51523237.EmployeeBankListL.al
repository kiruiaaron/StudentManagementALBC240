page 51523237 "Employee Bank ListL"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Bank AccountL";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    Visible = false;
                }
                field(Code; Rec.Code)
                {
                }
                field("Bank Branch No."; Rec."Bank Branch No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Name 2"; Rec."Name 2")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(Contact; Rec.Contact)
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Telex No."; Rec."Telex No.")
                {
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                }
                field("Transit No."; Rec."Transit No.")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Country Code"; Rec."Country Code")
                {
                }
                field(County; Rec.County)
                {
                }
                field("Fax No."; Rec."Fax No.")
                {
                }
                field("Telex Answer Back"; Rec."Telex Answer Back")
                {
                }
                field("Language Code"; Rec."Language Code")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Home Page"; Rec."Home Page")
                {
                }
            }
        }
    }

    actions
    {
    }
}

