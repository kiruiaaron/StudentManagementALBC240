table 51523027 "Entries Comment"
{

    fields
    {
        field(1; "Posting Date"; Date)
        {
        }
        field(2; "Document No"; Code[20])
        {
        }
        field(3; Comment; Text[200])
        {
        }
        field(4; No; Integer)
        {
            TableRelation = IF ("Table Name" = CONST("G/L Entry")) "G/L Entry"
                            ELSE IF ("Table Name"=CONST("Bank Account Ledger Entry")) "Bank Account Ledger Entry"
                            ELSE IF ("Table Name"=CONST("Cust. Ledger Entry")) "Cust. Ledger Entry"
                            ELSE IF ("Table Name"=CONST("Vendor Ledger Entry")) "Vendor Ledger Entry";
        }
        field(5; "Table Name"; Option)
        {
            OptionCaption = 'G/L Entry,Cust. Ledger Entry,Bank Account Ledger Entry,Vendor Ledger Entry';
            OptionMembers = "G/L Entry","Cust. Ledger Entry","Bank Account Ledger Entry","Vendor Ledger Entry";
        }
    }

    keys
    {
        key(Key1; No, "Table Name", "Document No", "Posting Date")
        {
        }
    }

    fieldgroups
    {
    }
}

