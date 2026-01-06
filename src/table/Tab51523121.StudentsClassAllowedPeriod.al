

table 51523121 "Students Class Allowed Period"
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

            trigger OnValidate()
            begin
                //
                SmartReadSetup.RESET;
                SmartReadSetup.SETRANGE(Active, TRUE);
                IF SmartReadSetup.FINDFIRST THEN BEGIN
                    IF ("Allow From" < SmartReadSetup."Allow Entrance From") OR ("Allow From" > SmartReadSetup."Allow Entrance To") THEN
                        ERROR('Allowance From Date is less than allowable date!');




                    CardRegister.RESET;
                    CardRegister.SETRANGE("Account Number", "Student No");
                    IF CardRegister.FINDFIRST THEN BEGIN
                        CardRegister."Allow From" := "Allow From";
                        CardRegister.Sync := TRUE;
                        CardRegister."Account Status" := TRUE;
                        CardRegister.SynU := TRUE;
                        CardRegister.MODIFY;
                    END;
                END;
            end;
        }
        field(5; "Allow To"; Date)
        {

            trigger OnValidate()
            begin

                SmartReadSetup.RESET;
                SmartReadSetup.SETRANGE(Active, TRUE);
                IF SmartReadSetup.FINDFIRST THEN BEGIN

                    IF ("Allow To" > SmartReadSetup."Allow Entrance To") OR ("Allow To" < "Allow From") THEN
                        ERROR('Allowance To Date is greater than allowable date!');



                    CardRegister.RESET;
                    CardRegister.SETRANGE("Account Number", "Student No");
                    IF CardRegister.FINDFIRST THEN BEGIN
                        CardRegister."Allow To" := "Allow To";
                        CardRegister.Sync := TRUE;
                        CardRegister."Account Status" := TRUE;
                        CardRegister.SynU := TRUE;
                        CardRegister.MODIFY;
                    END;
                END;
            end;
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
            //TODO CalcFormula = Lookup(Customer."Smart Card No" WHERE("No." = FIELD("Student No")));
            // FieldClass = FlowField;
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
        CardRegister: Record "Card Register";
        SmartReadSetup: Record "Smart Read Setup";
}

