

table 51523116 "KUCCPS Programmes"
{
    DrillDownPageID = 51523342;
    LookupPageID = 51523342;

    fields
    {
        field(1; "KUCCPS Programme Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "KCA Programme Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Programme;

            trigger OnValidate()
            begin
                IF Prog.GET("KCA Programme Code") THEN
                    "Programme Description" := Prog.Description
                ELSE
                    "Programme Description" := '';
            end;
        }
        field(4; "Programme Description"; Text[70])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "KUCCPS Programme Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Prog: Record Programme;
}

