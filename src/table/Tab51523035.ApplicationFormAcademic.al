
table 51523035 "Application Form Academic"
{

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Application No."; Code[20])
        {
        }
        field(3; "Subject Code"; Code[20])
        {
            TableRelation = "Application Setup Subjects".Code;
        }
        field(4; Subject; Text[30])
        {
            CalcFormula = Lookup("Application Setup Subjects".Description WHERE(Code = FIELD("Subject Code")));
            FieldClass = FlowField;
        }
        field(5; "Min Grade"; Code[20])
        {
        }
        field(6; Grade; Code[20])
        {
            TableRelation = "Application Setup Grade".Code;

            trigger OnValidate()
            begin
                IF AppGrade.GET(Grade) THEN
                    Points := AppGrade.Points;
            end;
        }
        field(7; Points; Decimal)
        {
        }
        field(8; Substitute; Boolean)
        {

            trigger OnValidate()
            begin
                IF Substitute = TRUE THEN BEGIN
                    SubjRec.RESET;
                    SubjRec.SETRANGE(SubjRec."Application No.", "Application No.");
                    IF SubjRec.FIND('-') THEN BEGIN
                        REPEAT
                            SubjRec.Substitute := FALSE;
                        //SubjRec.MODIFY;
                        UNTIL SubjRec.NEXT = 0;
                    END;
                    Substitute := TRUE;
                END;
            end;
        }
        field(9; "Other Exam"; Text[100])
        {
        }
    }

    keys
    {
        key(Key1; "Line No.", "Application No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        AppGrade: Record "Application Setup Grade";
        SubjRec: Record "Application Form Academic";
}

