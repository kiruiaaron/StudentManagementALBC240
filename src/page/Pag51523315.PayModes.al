
page 51523315 "Pay Modes"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable ="Pay Modes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Account Affected"; Rec."Account Affected")
                {
                }
                field("Account Type"; Rec."Account Type")
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

