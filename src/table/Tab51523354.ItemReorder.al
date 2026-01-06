
table 51523354 "Item Reorder"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Item; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Reorder Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Reorder Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "User Id"; Code[70])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Memo Requisition"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Select; Boolean)
        {
            DataClassification = ToBeClassified;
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
}

