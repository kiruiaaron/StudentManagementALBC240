

table 51523045 "Programme Entry Subjects"
{

    fields
    {
        field(1; Programme; Code[20])
        {
            TableRelation = Programme.Code;
        }
        field(2; Subject; Code[20])
        {
            TableRelation = "Application Setup Subjects".Code;
        }
        field(3; "Minimum Grade"; Code[20])
        {
            TableRelation = "Application Setup Grade".Code;

            trigger OnValidate()
            begin
                IF GradeSetUp.GET("Minimum Grade") THEN BEGIN
                    "Minimum Points" := GradeSetUp.Points
                END;
            end;
        }
        field(4; "Minimum Points"; Decimal)
        {
        }
    }

    keys
    {
        key(Key1; Programme)
        {
        }
    }

    fieldgroups
    {
    }

    var
        GradeSetUp: Record "Application Setup Grade";
}

