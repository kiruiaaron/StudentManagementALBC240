table 51523000 "Farmer Purchase Broker Setup"
{

    fields
    {
        field(1; "Witholding Tax Rate (%)"; Decimal)
        {
            Editable = false;
        }
        field(2; "Witholding Tax Account"; Code[20])
        {
            Editable = false;
            NotBlank = true;
            TableRelation = "G/L Account";
        }
        field(3; "Brokerage Charge Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Item Charge"."No.";
        }
        field(4; "Primary Key"; Code[10])
        {
        }
        field(5; "Broker Rate in KES Per Bag"; Decimal)
        {
        }
        field(6; "Min. Brokerage Amnt Taxable"; Decimal)
        {
        }
        field(7; "Withholding Tax Code"; Code[20])
        {
          //  TableRelation = Table39005978.Field1;

            trigger OnValidate()
            begin
                TCode.RESET;
                TCode.GET("Withholding Tax Code");
                "Witholding Tax Rate (%)" := TCode.Percentage;
                "Witholding Tax Account" := TCode."G/L Account";
            end;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }

    var
        TCode: Record "Tariff Codes q";
}

