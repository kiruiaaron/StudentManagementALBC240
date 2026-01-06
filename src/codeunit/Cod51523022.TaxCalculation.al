codeunit 51523022 "Tax Calculation"
{

    trigger OnRun()
    begin
    end;

    procedure CalculateTax(Rec: Record "Payment Line"; CalculationType: Option VAT,"W/Tax",Retention) Amount: Decimal
    begin
        CASE CalculationType OF
            CalculationType::VAT:
                BEGIN
                    Amount := (Rec."VAT Rate" / (100 + Rec."VAT Rate")) * Rec.Amount;
                END;
            CalculationType::"W/Tax":
                BEGIN
                    Amount := (Rec.Amount - ((Rec."VAT Rate" / (100 + Rec."VAT Rate")) * Rec.Amount))
                    * (Rec."W/Tax Rate" / 100);
                END;
            CalculationType::Retention:
                BEGIN
                    Amount := (Rec.Amount - ((Rec."VAT Rate" / (100 + Rec."VAT Rate")) * Rec.Amount))
                     * (Rec."Retention Rate" / 100);
                END;
        END;
    end;
}

