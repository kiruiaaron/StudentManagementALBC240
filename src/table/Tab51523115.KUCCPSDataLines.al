

table 51523115 "KUCCPS Data Lines"
{

    fields
    {
        field(1; "Code"; Code[30])
        {
            TableRelation = "KUCCPS Data";
        }
        field(2; "Line No"; Integer)
        {
        }
        field(3; "KCSE Index No."; Code[100])
        {
        }
        field(4; "Other Name"; Text[100])
        {
        }
        field(5; Gender; Option)
        {
            OptionMembers = ,Male,Female;
        }
        field(6; "Postal Address"; Text[100])
        {
        }
        field(7; "Postal Code"; Code[100])
        {
        }
        field(8; "Mobile No."; Code[100])
        {
        }
        field(9; Status; Text[100])
        {
        }
        field(10; "Primary Email"; Text[100])
        {
        }
        field(11; "Secondary Email"; Text[100])
        {
        }
        field(12; Institution; Text[100])
        {
        }
        field(13; "Programme Code"; Code[20])
        {

            trigger OnValidate()
            begin
                IF KUCCPSProgramm.GET("Programme Code") THEN BEGIN
                    "KCA Programme Code" := KUCCPSProgramm."KCA Programme Code";
                END;
            end;
        }
        field(14; "Programme Name"; Text[100])
        {
        }
        field(15; "Second Mobile No."; Code[100])
        {
        }
        field(16; "Postal Town"; Code[100])
        {
        }
        field(17; "Create Application"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Application No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Application Form Header";
        }
        field(19; "KCA Programme Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Programme;
        }
        field(20; "Application Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(21; "User ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(22; Surname; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Report Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Reported,Transfered,Defered';
            OptionMembers = " ",Reported,Transfered,Defered;
        }
        field(24; "Continuing Student"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Continuing Student No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer."No." WHERE("Customer Type" = FILTER(Student),
                                                Blocked = FILTER(' '));
        }
        field(26; "Intake Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Intake;
        }
    }

    keys
    {
        key(Key1; "Code", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        IF "Application No" <> '' THEN
            ERROR('This record cannot be deleted because it has a linked Application No');
    end;

    trigger OnInsert()
    begin
        IF KUCCPSData.GET(Code) THEN
            "Intake Code" := KUCCPSData."Default Intake";
    end;

    trigger OnModify()
    begin
        IF "Application No" <> '' THEN
            ERROR('This record cannot be modified because it has a linked Application No');
    end;

    var
        KUCCPSProgramm: Record "KUCCPS Programmes";
        KUCCPSData: Record "KUCCPS Data";
}

