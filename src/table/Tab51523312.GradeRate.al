

table 51523312 "Grade Rate"
{

    fields
    {
        field(1; Grade; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Rate Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Receipts and Payment Types" WHERE(Type = CONST(Imprest));

            trigger OnValidate()
            begin
                ReceiptsandPaymentTypesRec.RESET;
                ReceiptsandPaymentTypesRec.SETRANGE(Code, "Rate Description");
                ReceiptsandPaymentTypesRec.SETRANGE(Type, ReceiptsandPaymentTypesRec.Type::Imprest);
                IF ReceiptsandPaymentTypesRec.FINDFIRST THEN
                    "Rate Description" := ReceiptsandPaymentTypesRec.Description;
            end;
        }
        field(3; "Rate Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Rate Amount(Nairobi)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Rate Amount- Outside Nairobi"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; Grade, "Rate Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ReceiptsandPaymentTypesRec: Record "Receipts and Payment Types";
}

