

table 51523159 "Application Receipt OLD"
{

    fields
    {
        field(1; Application; Code[50])
        {
        }
        field(2; "Receipt Date"; Date)
        {
        }
        field(3; "Charge ID"; Code[30])
        {
            //todo TableRelation = Table67004.Field1;

            trigger OnValidate()
            begin
                IF "Charge ID" <> '' THEN
                    Charges.RESET;
                Charges.SETFILTER(Charges.Code, "Charge ID");
                IF Charges.FIND('-') THEN BEGIN
                    Description := Charges.Description + '-' + Application;
                    Amount := Charges.Amount;
                END;
            end;
        }
        field(4; Campus; Code[50])
        {
            //todo TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(CAMPUS));
        }
        field(5; Programme; Code[50])
        {
            //todo  TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(COURSE));
        }
        field(6; "Payment Mode"; Option)
        {
            OptionCaption = ' ,Bank Slip,Cheque,Banker''s Cheque,Cash';
            OptionMembers = " ","Bank Slip",Cheque,"Banker's Cheque",Cash;
        }
        field(7; Amount; Decimal)
        {
        }
        field(8; "Bank Code"; Code[30])
        {
            TableRelation = "Bank Account"."No.";
        }
        field(9; "Applicant Name"; Text[250])
        {
        }
        field(10; "User ID"; Code[50])
        {
        }
        field(11; "Payment Document No."; Code[50])
        {
        }
        field(12; "Payment Document Date"; Date)
        {
        }
        field(13; "Converted to Application"; Boolean)
        {
        }
        field(14; "No Series"; Code[40])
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
        field(18; "Receipt No."; Code[50])
        {
        }
        field(19; Description; Text[100])
        {
        }
        field(20; "Total Charges"; Decimal)
        {
            //todo CalcFormula = Sum(Table39106743.Field7 WHERE(Field1 = FIELD(Application)));
            FieldClass = FlowField;
        }
        field(21; Status; Option)
        {
            OptionMembers = ,New,Posted;
        }
        field(22; Reversed; Boolean)
        {

            trigger OnValidate()
            begin
                IF Posted = TRUE THEN BEGIN
                    IF CONFIRM('Please confirm that you want to mark this receipt as reversed', FALSE) THEN BEGIN
                        Receipts.RESET;
                        Receipts.SETRANGE(Receipts."Receipt No.", "Receipt No.");
                        IF Receipts.FIND('-') THEN BEGIN
                            Reversed := TRUE;
                            Receipts.Reversed := TRUE;
                            Receipts.MODIFY;
                            MODIFY;
                        END;
                    END;
                END
                ELSE
                    ERROR('This receipt has not yet been posted')
            end;
        }
    }

    keys
    {
        key(Key1; Application)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        IF Posted = TRUE THEN
            ERROR('Posted application receipts can not be deleted');
    end;

    trigger OnInsert()
    begin

        IF Application = '' THEN BEGIN
            GenSetup.GET;
            //GenSetup.TESTFIELD(GenSetup."Application Receipts");
            //NoSeriesMgt.InitSeries(GenSetup."Application Receipts",xRec."No Series",0D,Application,"No Series");
        END;
        "User ID" := USERID;
        Status := Status::New;
    end;

    trigger OnModify()
    begin

        IF Posted = TRUE THEN
            IF Reversed = FALSE THEN
                ERROR('Posted application receipts can not be modified');
    end;

    trigger OnRename()
    begin

        IF Posted = TRUE THEN
            ERROR('Posted application receipts can not be modified');
    end;

    var
        GenSetup: Record "General Set-Up";
        NoSeriesMgt: Codeunit "No. Series";
        Charges: Record Charge;
        Receipts: Record Receipt;
}

