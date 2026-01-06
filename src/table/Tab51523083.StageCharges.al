

table 51523083 "Stage Charges"
{

    fields
    {
        field(1; "Programme Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2; "Stage Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Code"));
        }
        field(3; "Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = Charge.Code;

            trigger OnValidate()
            begin
                Charges.RESET;
                Charges.SETRANGE(Charges.Code, Code);
                IF Charges.FIND('-') THEN BEGIN
                    Description := Charges.Description;
                    Amount := Charges.Amount;
                END
                ELSE BEGIN
                    Description := '';
                    Amount := 0;
                END;
            end;
        }
        field(4; Description; Text[200])
        {
        }
        field(5; Amount; Decimal)
        {
            NotBlank = true;
        }
        field(7; Remarks; Text[150])
        {
        }
        field(9; "Recovered First"; Boolean)
        {
        }
        field(10; Semester; Code[20])
        {
            TableRelation = Semester.Description WHERE(Code = FIELD("Programme Code"));
        }
        field(11; "Student Type"; Option)
        {
            OptionCaption = ' ,Full Time,Part Time,Distance Learning';
            OptionMembers = " ","Full Time","Part Time","Distance Learning";
        }
        field(12; "Recovery Priority"; Integer)
        {
        }
        field(13; "Distribution (%)"; Decimal)
        {
        }
        field(14; "Distribution Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(15; "Exam Fee"; Boolean)
        {
        }
        field(16; "Campus Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(17; "Fees Type"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Fees Types".Code;
        }
    }

    keys
    {
        key(Key1; "Programme Code", "Stage Code", "Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Charges: Record Charge;
}

