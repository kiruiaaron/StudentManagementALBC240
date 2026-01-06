

table 51523103 "Application Receipt"
{

    fields
    {
        field(1; Application; Code[50])
        {
            TableRelation = "Application Form Header"."Application No.";

            trigger OnValidate()
            begin

                IF AppRec.GET(Application) THEN BEGIN
                    "Applicant Name" := AppRec."Other Names";
                    Surname := AppRec.Surname;
                END;
            end;
        }
        field(2; "Receipt Date"; Date)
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
                    Description := Charges.Description + '-' + Application;
                    Amount := Charges.Amount;
                END;
            end;
        }
        field(4; Campus; Code[50])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('CAMPUS'));
        }
        field(5; Programme; Code[50])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('COURSE'));
        }
        field(6; "Payment Mode"; Option)
        {
            OptionCaption = ' ,Bank Slip,Cheque,Banker''s Cheque,Cash,Visa Card,Mpesa';
            OptionMembers = " ","Bank Slip",Cheque,"Banker's Cheque",Cash,"Visa Card",Mpesa;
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
        field(10; "Posted By"; Code[50])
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
            TableRelation = "Gen. Journal Template";
        }
        field(17; "Jounal Batch Name"; Code[10])
        {
            TableRelation = "Gen. Journal Batch".Name;
        }
        field(18; "Receipt No."; Code[50])
        {
        }
        field(19; Description; Text[100])
        {
            CalcFormula = Lookup("Application Form Header".Surname WHERE("Application No." = FIELD(Application)));
            FieldClass = FlowField;
        }
        field(20; "Total Charges"; Decimal)
        {
            CalcFormula = Sum("Application Receipt Lines".Amount WHERE("No." = FIELD("Receipt No.")));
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
        field(23; Surname; Text[50])
        {
        }
        field(24; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(25; "Campus Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(50000; "Exist in GL"; Integer)
        {
            CalcFormula = Count("G/L Entry" WHERE("Document No." = FIELD("Receipt No.")));
            FieldClass = FlowField;
        }
        field(50001; "GL User"; Code[20])
        {
            CalcFormula = Lookup("G/L Entry"."User ID" WHERE("Document No." = FIELD("Receipt No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Receipt No.")
        {
        }
        key(Key2; Application)
        {
        }
        key(Key3; "Payment Mode")
        {
        }
        key(Key4; "Bank Code")
        {
        }
        key(Key5; Campus)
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
        GenSetup.GET;
        IF "Receipt No." = '' THEN BEGIN
            GenSetup.GET;
            GenSetup.TESTFIELD(GenSetup."Application Receipt Nos");
            NoSeriesMgt.InitSeries(GenSetup."Application Receipt Nos", xRec."No Series", 0D, "Receipt No.", "No Series");
        END;
        "Receipt Date" := WORKDATE;
        "Posted By" := "Posted By";
        Status := Status::New;


        IF GETFILTER(Application) <> '' THEN
            VALIDATE(Application);

        GenSetup.TESTFIELD("Receipt Journal Template Name");
        //todo GenSetup.TESTFIELD("Receipt Jounal Batch Name");

        "Journal Template Name" := GenSetup."Receipt Journal Template Name";
        "Jounal Batch Name" := GenSetup."Receipt Jounal Batch Name";
    end;

    trigger OnModify()
    begin
        // IF Posted = TRUE THEN
        //     IF Reversed = FALSE THEN
        //         ERROR('Posted application receipts can not be modified');//todo
    end;

    trigger OnRename()
    begin

        IF Posted = TRUE THEN
            ERROR('Posted application receipts can not be modified');
    end;

    var
        GenSetup: Record "General Set-Up";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Charges: Record Charge;
        Receipts: Record Receipt;
        AppRec: Record "Application Form Header";
        App: Record "Application Form Header";

    procedure SetApplicatioNoFilter()
    var
        ApplicationNo: Code[20];
    begin
        ApplicationNo := GetFilterAppNo;
        IF ApplicationNo = '' THEN BEGIN
            FILTERGROUP(2);
            ApplicationNo := GetFilterAppNo;
            FILTERGROUP(0);
        END;
        IF ApplicationNo <> '' THEN
            VALIDATE(Application, ApplicationNo);
    end;

    local procedure GetFilterAppNo(): Code[20]
    begin
        IF GETFILTER(Application) <> '' THEN
            IF GETRANGEMIN(Application) = GETRANGEMAX(Application) THEN
                EXIT(GETRANGEMAX(Application));
    end;

    local procedure GetApp(AppNo: Code[20])
    begin
        IF AppNo <> App."Application No." THEN
            App.GET(AppNo);
    end;
}

