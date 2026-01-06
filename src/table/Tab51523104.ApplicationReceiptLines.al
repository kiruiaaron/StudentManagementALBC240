

table 51523104 "Application Receipt Lines"
{

    fields
    {
        field(1; Application; Code[50])
        {
        }
        field(3; "Charge ID"; Code[30])
        {
            TableRelation = Charge.Code;

            trigger OnValidate()
            begin
                IF "Charge ID" <> '' THEN
                    Charges.RESET;
                Charges.SETFILTER(Charges.Code, "Charge ID");
                IF Charges.FIND('-') THEN BEGIN
                    IF AppRec.GET("No.") THEN
                        Description := Charges.Description + '-' + AppRec.Application
                    ELSE
                        Description := Charges.Description;
                    Amount := Charges.Amount;
                END;
            end;
        }
        field(7; Amount; Decimal)
        {
        }
        field(15; Posted; Boolean)
        {
        }
        field(16; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            InitValue = 'CASH RECEI';
            TableRelation = "Gen. Journal Template";
        }
        field(17; "Jounal Batch Name"; Code[10])
        {
            InitValue = 'APPS';
            TableRelation = "Gen. Journal Batch".Name;
        }
        field(19; Description; Text[100])
        {
        }
        field(21; Apply; Boolean)
        {
        }
        field(22; "Receipt No"; Code[20])
        {
            CalcFormula = Lookup("Application Receipt"."Receipt No." WHERE(Application = FIELD(Application)));
            FieldClass = FlowField;
        }
        field(23; "Line No"; Integer)
        {
        }
        field(24; Reversed; Boolean)
        {
        }
        field(25; "No."; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "No.", "Charge ID", "Line No", Application)
        {
        }
    }

    fieldgroups
    {
    }

    var
        NoSeriesMgt: Codeunit "No. Series";
        Charges: Record Charge;
        AppRec: Record "Application Receipt";
}

