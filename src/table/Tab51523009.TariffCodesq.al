
table 51523009 "Tariff Codes q"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
        }
        field(3; Percentage; Decimal)
        {
            DecimalPlaces = 7 : 7;
        }
        field(4; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(5; Type; Option)
        {
            OptionMembers = " ","W/Tax",VAT,Excise,Others,Retention;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        PaymentLine.RESET;
        PaymentLine.SETRANGE(PaymentLine."VAT Code", Code);
        IF PaymentLine.FIND('-') THEN
            ERROR('You cannot delete the %1 Code its already used', Type);

        PaymentLine.RESET;
        PaymentLine.SETRANGE(PaymentLine."Withholding Tax Code", Code);
        IF PaymentLine.FIND('-') THEN
            ERROR('You cannot delete the %1 Code its already used', Type);
    end;

    var
        PaymentLine: Record "Payment Line";
}

