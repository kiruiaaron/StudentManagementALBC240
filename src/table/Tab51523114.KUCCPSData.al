

table 51523114 "KUCCPS Data"
{

    fields
    {
        field(1; "Code"; Code[20])
        {

            trigger OnValidate()
            begin
                IF Code <> xRec.Code THEN BEGIN
                    GenSetUp.GET();
                    GenSetUp.TESTFIELD(GenSetUp."KUCCPS Nos.");
                    NoSeriesMgt.TestManual(GenSetUp."KUCCPS Nos.");
                    "No. Series" := '';
                END;
            end;
        }
        field(2; Date; Date)
        {
            Editable = false;
        }
        field(3; "User ID"; Code[20])
        {
            Editable = false;
        }
        field(4; Status; Option)
        {
            OptionCaption = ',Open,Approved,Canceled';
            OptionMembers = ,Open,Approved,Canceled;
        }
        field(5; "No. Series"; Code[20])
        {
        }
        field(6; Desciption; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Archive; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Default Intake"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Intake;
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
            GenSetUp.GET();
            GenSetUp.TESTFIELD(GenSetUp."KUCCPS Nos.");
            NoSeriesMgt.InitSeries(GenSetUp."KUCCPS Nos.", xRec."No. Series", 0D, Code, "No. Series");
        END;

        Date := WORKDATE;
        "User ID" := USERID;
    end;

    var
        GenSetUp: Record "General Set-Up";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}

