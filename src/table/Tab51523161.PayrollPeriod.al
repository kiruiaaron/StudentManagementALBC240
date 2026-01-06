
    
table 51523161 "Payroll Period"
{
    DrillDownPageID = 51523236;
    LookupPageID = 51523236;

    fields
    {
        field(1; "Starting Date"; Date)
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                Name := FORMAT("Starting Date", 0, '<Month Text>');
            end;
        }
        field(2; Name; Text[10])
        {
        }
        field(3; "New Fiscal Year"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD("Date Locked", FALSE);
            end;
        }
        field(4; Closed; Boolean)
        {
            Editable = false;
        }
        field(5; "Date Locked"; Boolean)
        {
            Editable = true;
        }
        field(50000; "Pay Date"; Date)
        {
        }
        field(50001; "Close Pay"; Boolean)
        {
            Editable = false;

            trigger OnValidate()
            begin
                //TESTFIELD("Close Pay",FALSE);
            end;
        }
        field(50002; "P.A.Y.E"; Decimal)
        {
            CalcFormula = Sum("CBSL Employee Ledger Entry"."Income Tax" WHERE("Payroll Period" = FIELD("Starting Date")));
            FieldClass = FlowField;
        }
        field(50003; "Basic Pay"; Decimal)
        {
            CalcFormula = Sum("CBSL Employee Ledger Entry"."Basic Pay" WHERE("Payroll Period" = FIELD("Starting Date")));
            FieldClass = FlowField;
        }
        field(50004; "Market Interest Rate %"; Decimal)
        {
        }
        field(50005; PermanentClosed; Boolean)
        {
        }
        field(50006; ContractClosed; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Starting Date")
        {
        }
        key(Key2; "New Fiscal Year", "Date Locked")
        {
        }
        key(Key3; Closed)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TESTFIELD("Date Locked", FALSE);
    end;

    trigger OnInsert()
    begin
        AccountingPeriod2 := Rec;
        IF AccountingPeriod2.FIND('>') THEN
            AccountingPeriod2.TESTFIELD("Date Locked", FALSE);
    end;

    trigger OnRename()
    begin

        TESTFIELD("Date Locked", FALSE);
        AccountingPeriod2 := Rec;
        IF AccountingPeriod2.FIND('>') THEN
            AccountingPeriod2.TESTFIELD("Date Locked", FALSE);
    end;

    var
        AccountingPeriod2: Record "Payroll Period";
}

