

table 51523293 "Disability Information"
{

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Are you living with Disability"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Nature of disability"; Code[70])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Disability Status";

            trigger OnValidate()
            begin
                IF DisabilityStatus.GET("Nature of disability") THEN
                    Description := DisabilityStatus.Description
                ELSE
                    Description := '';
            end;
        }
        field(4; "NC for person disabilty"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Membership No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "No. series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Student,Staff';
            OptionMembers = " ",Student,Staff;
        }
        field(9; Description; Text[30])
        {
            Editable = false;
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
        GenSetup.GET;
        IF Code = '' THEN BEGIN
            GenSetup.GET;
            GenSetup.TESTFIELD(GenSetup."Medical Condition Nos");
            NoSeriesMgt.InitSeries(GenSetup."Medical Condition Nos", xRec."No. series", 0D, Code, "No. series");
        END;
    end;

    var
        GenSetup: Record "General Set-Up";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        DisabilityStatus: Record "Disability Status";
}

