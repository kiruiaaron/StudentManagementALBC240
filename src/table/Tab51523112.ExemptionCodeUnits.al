

table 51523112 "Exemption Code Units"
{
    //DrillDownPageID = 52017964;
    //LookupPageID = 52017964;

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Code"; Code[20])
        {
        }
        field(3; "Unit Code"; Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme));

            trigger OnValidate()
            begin
                "Units/Subj".RESET;
                "Units/Subj".SETRANGE("Units/Subj"."Programme Code", Programme);
                "Units/Subj".SETRANGE("Units/Subj".Code, "Unit Code");
                IF "Units/Subj".FIND('-') THEN
                    "Unit Description" := "Units/Subj".Desription;
            end;
        }
        field(4; "Unit Description"; Text[100])
        {
        }
        field(5; Programme; Code[20])
        {
            TableRelation = Programme.Code;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        "Units/Subj": Record "Units/Subjects.";
}

