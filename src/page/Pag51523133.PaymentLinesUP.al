

page 51523133 "Payment Lines UP"
{
    PageType = ListPart;
    SourceTable = "Payment Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                }
                field("PAYE Amount"; Rec."PAYE Amount")
                {
                }
                field("PAYE Code"; Rec."PAYE Code")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                }
                field("Paying Mobile No."; Rec."Paying Mobile No.")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                }
                field("VAT Rate"; Rec."VAT Rate")
                {
                }
                field("Withholding Tax Code"; Rec."Withholding Tax Code")
                {
                }
                field("Retention Code"; Rec."Retention Code")
                {
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                }
                field("Withholding Tax Amount"; Rec."Withholding Tax Amount")
                {
                }
                field("Retention  Amount"; Rec."Retention  Amount")
                {
                }
                field("Net Amount"; Rec."Net Amount")
                {
                }
                field("Applies-to Doc. Type1"; Rec."Applies-to Doc. Type1")
                {
                }
                field("Applies-to Doc. No.1"; Rec."Applies-to Doc. No.1")
                {
                }
                field("EFT Bank Account No"; Rec."EFT Bank Account No")
                {
                }
                field("EFT Bank Code"; Rec."EFT Bank Code")
                {
                }
                field("EFT Account Name"; Rec."EFT Account Name")
                {
                }
                field("EFT Branch No."; Rec."EFT Branch No.")
                {
                }
                field("Applies-to ID1"; Rec."Applies-to ID1")
                {
                }
            }
        }
    }

    actions
    {
    }
}

