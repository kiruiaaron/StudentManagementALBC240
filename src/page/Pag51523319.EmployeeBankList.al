page 51523319 "Employee Bank List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Bank Account";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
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
                field("Bank Account No."; Rec."Bank Account No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

