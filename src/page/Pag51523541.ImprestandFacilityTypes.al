

page 51523541 "Imprest and Facility Types"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Receipts and Payment Types";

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
                field("Account Type"; Rec."Account Type")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("VAT Chargeable"; Rec."VAT Chargeable")
                {
                }
                field("Withholding Tax Chargeable"; Rec."Withholding Tax Chargeable")
                {
                }
                field("VAT Code"; Rec."VAT Code")
                {
                }
                field("Withholding Tax Code"; Rec."Withholding Tax Code")
                {
                }
                field("G/L Account"; Rec."G/L Account")
                {
                }
                field("Bank Account"; Rec."Bank Account")
                {
                }
                field("Direct Expense"; Rec."Direct Expense")
                {
                }
                field("Calculate Retention"; Rec."Calculate Retention")
                {
                }
                field("Retention Code"; Rec."Retention Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

