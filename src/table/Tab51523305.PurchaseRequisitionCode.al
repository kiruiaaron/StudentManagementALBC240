
table 51523305 "Purchase Requisition Code"
{

    fields
    {
        field(1; "Requisition Type"; Option)
        {
            Caption = 'Requisition Type';
            OptionCaption = 'Item,Non-Stock Item,Service,Fixed Asset';
            OptionMembers = Item,"Non-Stock Item",Service,"Fixed Asset";
        }
        field(2; "Requisition Code"; Code[20])
        {
        }
        field(3; Type; Option)
        {
            Caption = 'Account Type';
            OptionCaption = 'Item,Non-Stock Item,Service,Fixed Asset';
            OptionMembers = Item,"Non-Stock Item",Service,"Fixed Asset";
        }
        field(4; "No."; Code[20])
        {
            TableRelation = IF (Type = CONST(Service)) "G/L Account"."No." WHERE("Direct Posting" = CONST(true));

            trigger OnValidate()
            begin
                Name := '';
                IF Type = Type::Service THEN BEGIN
                    "G/LAccount".RESET;
                    IF "G/LAccount".GET("No.") THEN BEGIN
                        Name := "G/LAccount".Name;
                    END;
                END;
            end;
        }
        field(5; Name; Text[50])
        {
            Caption = 'Account Name';
            Editable = false;

            trigger OnValidate()
            var
                "G/LAccount": Record 15;
            begin
            end;
        }
        field(6; Description; Text[100])
        {
        }
    }

    keys
    {
        key(Key1; "Requisition Type", "Requisition Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        "G/LAccount": Record 15;
}

