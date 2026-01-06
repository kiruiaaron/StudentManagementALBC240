

table 51523198 "Job Requirement"
{

    fields
    {
        field(1; "Job Id"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Company jobs"."Job ID";
        }
        field(2; "Qualification Type"; Option)
        {
            NotBlank = false;
            OptionMembers = " ",Academic,Professional,Technical,Experience,"Personal Attributes";
        }
        field(3; "Qualification Code"; Code[10])
        {
            Editable = true;
            NotBlank = true;
          //todo  TableRelation = Qualification.Code WHERE("Qualification Type" = FIELD("Qualification Type"));

            trigger OnValidate()
            begin
                QualificationSetUp.RESET;
                QualificationSetUp.SETRANGE(QualificationSetUp.Code, "Qualification Code");
                IF QualificationSetUp.FIND('-') THEN
                    Qualification := QualificationSetUp.Description;
            end;
        }
        field(4; Qualification; Text[200])
        {
            NotBlank = false;
        }
        field(5; "Job Requirements"; Text[250])
        {
            NotBlank = true;
        }
        field(6; Priority; Option)
        {
            OptionMembers = " ",High,Medium,Low;
        }
        field(7; "Job Specification"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience;
        }
        field(8; "Score ID"; Decimal)
        {
        }
    }

    keys
    {
        key(Key1; "Job Id")
        {
        }
    }

    fieldgroups
    {
    }

    var
        QualificationSetUp: Record 5202;
}

