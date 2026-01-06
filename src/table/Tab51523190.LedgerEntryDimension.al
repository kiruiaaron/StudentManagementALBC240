
    
table 51523190 "Ledger Entry Dimension"
{

    fields
    {
        field(1;"Table ID";Integer)
        {
            Caption = 'Table ID';
            TableRelation = AllObj."Object ID" WHERE ("Object Type"=CONST(Table));
        }
        field(2;"Entry No.";Integer)
        {
            Caption = 'Entry No.';
        }
        field(3;"Dimension Code";Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;
        }
        field(4;"Dimension Value Code";Code[20])
        {
            Caption = 'Dimension Value Code';
            NotBlank = true;
            TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=FIELD("Dimension Code"));
        }
        field(50000;"CustL Count";Integer)
        {
            CalcFormula = Count("Cust. Ledger Entry" WHERE ("Entry No."=FIELD("Entry No.")));
            FieldClass = FlowField;
        }
        field(60000;"GLEntry Count";Integer)
        {
            CalcFormula = Count("G/L Entry" WHERE ("Entry No."=FIELD("Entry No.")));
            FieldClass = FlowField;
        }
        field(80000;"Bank Count";Integer)
        {
            CalcFormula = Count("Bank Account Ledger Entry" WHERE ("Entry No."=FIELD("Entry No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Table ID","Entry No.","Dimension Code")
        {
        }
        key(Key2;"Dimension Code","Dimension Value Code")
        {
        }
    }

    fieldgroups
    {
    }
}

