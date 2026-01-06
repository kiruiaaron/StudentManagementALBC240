

table 51523200 "Exams Canceled"
{

    fields
    {
        field(1; Category; Code[20])
        {
            NotBlank = true;
            TableRelation = "Exam Category".Code;
        }
        field(2; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(4; Programme; Code[20])
        {
            Editable = true;
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(5; Unit; Code[20])
        {
            Editable = true;
            TableRelation = "Units/Subjects.".Code WHERE("Programme Code" = FIELD(Programme));

            trigger OnValidate()
            begin
                Units.RESET;
                Units.SETRANGE(Units."Programme Code", Programme);
                Units.SETRANGE(Units.Code, Unit);
                IF Units.FIND('-') THEN
                    Decription := Units.Desription;
            end;
        }
        field(6; Decription; Text[200])
        {
        }
        field(7; Reasons; Text[150])
        {
        }
    }

    keys
    {
        key(Key1; Category, "Code", Programme, Unit)
        {
        }
    }

    fieldgroups
    {
    }

    var
        Units: Record "Units/Subjects.";
}

