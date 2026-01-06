

table 51523264 "Students Class Allowed Periodz"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(2; "Student No"; Code[20])
        {
            TableRelation = Customer."No.";
        }
        field(3; Date; Date)
        {
        }
        field(4; "Allow From"; Date)
        {
        }
        field(5; "Allow To"; Date)
        {
        }
        field(6; Remarks; Text[200])
        {
        }
        field(7; Posted; Boolean)
        {
        }
        field(8; "Posted By"; Code[20])
        {
        }
        field(9; "Posting Date"; Date)
        {
        }
        field(10; "No. Series"; Code[20])
        {
        }
        field(11; "Smart Card No."; Code[20])
        {
            //todo CalcFormula = Lookup(Customer."Smart Card No" WHERE("No." = FIELD("Student No")));
            FieldClass = FlowField;
        }
        field(12; "Fee Balance"; Decimal)
        {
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

    trigger OnInsert()
    begin
        IF Code = '' THEN BEGIN
            GenSetup.GET;
            GenSetup.TESTFIELD(GenSetup."Class Allowance Nos");
            NoSeriesMgt.InitSeries(GenSetup."Class Allowance Nos", xRec."No. Series", 0D, Code, "No. Series");
        END;

        Date := TODAY;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GenSetup: Record "General Set-Up";
}

