page 51523172 "HR Posting Groups"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HR Posting Groups";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posting Group"; Rec."Posting Group")
                {
                }
                field("Training Debit Account"; Rec."Training Debit Account")
                {
                }
                field("Training Credit A/C Type"; Rec."Training Credit A/C Type")
                {
                }
                field("Training Credit Account"; Rec."Training Credit Account")
                {
                }
                field("Recruitment Debit Account"; Rec."Recruitment Debit Account")
                {
                }
                field("Recruitment Credit A/C Type"; Rec."Recruitment Credit A/C Type")
                {
                }
                field("Recruitment Credit Account"; Rec."Recruitment Credit Account")
                {
                }
                field("Comp. Act. Debit Account"; Rec."Comp. Act. Debit Account")
                {
                }
                field("Comp. Act. Credit A/C Type"; Rec."Comp. Act. Credit A/C Type")
                {
                }
                field("Comp. Act. Credit Account"; Rec."Comp. Act. Credit Account")
                {
                }
            }
        }
    }

    actions
    {
    }
}

