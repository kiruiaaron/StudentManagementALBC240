

page 51523159 "Receipt Types"
{
    PageType = Worksheet;
    SourceTable = "Receipts and Payment Types";
    SourceTableView = WHERE(Type = CONST(Receipt));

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
                field("Default Grouping"; Rec."Default Grouping")
                {
                }
                field("G/L Account"; Rec."G/L Account")
                {
                }
                field("Pending Voucher"; Rec."Pending Voucher")
                {
                }
                field("Bank Account"; Rec."Bank Account")
                {
                }
                field("Transation Remarks"; Rec."Transation Remarks")
                {
                }
                field("Payment Reference"; Rec."Payment Reference")
                {
                }
                field("Customer Payment On Account"; Rec."Customer Payment On Account")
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

