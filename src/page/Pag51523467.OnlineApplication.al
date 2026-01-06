page 51523467 "Online Application"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Online Portal Login";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Email Address"; Rec."Email Address")
                {
                }
                field(Password; Rec.Password)
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Account Validated"; Rec."Account Validated")
                {
                }
                field("How did you know about KCA"; Rec."How did you know about KCA")
                {
                }
            }
        }
    }

    actions
    {
    }
}

