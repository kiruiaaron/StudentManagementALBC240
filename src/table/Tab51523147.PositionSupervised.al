

table 51523147 "Position Supervised"
{

    fields
    {
        field(1; "Job ID"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Company jobs"."Job ID";
        }
        field(2; "Position Supervised"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Company jobs"."Job ID";

            trigger OnValidate()
            begin
                IF Jobs.GET("Position Supervised") THEN
                    Description := Jobs."Job Description";
            end;
        }
        field(3; Description; Text[250])
        {
        }
        field(4; Remarks; Text[250])
        {
        }
    }

    keys
    {
        key(Key1; "Job ID", "Position Supervised")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Jobs: Record "Company jobs";
}

