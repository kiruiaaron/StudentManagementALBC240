table 51523321 "Memo Line"
{

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; Item; Text[250])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF UserSetup.GET(USERID) THEN BEGIN
                    //TODO VALIDATE("User Employee No.", UserSetup."Employee ID");
                END;
            end;
        }
        field(4; "Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "User Employee No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                IF HREmployeeRec.GET("User Employee No.") THEN
                    Name := HREmployeeRec.FullName
                ELSE
                    ERROR('invalid no!');
            end;
        }
        field(8; Name; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HREmployeeRec: Record "HR Employee";
        UserSetup: Record "User Setup";
}

