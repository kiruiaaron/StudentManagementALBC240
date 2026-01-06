
table 51523342 "Probation Competency Line"
{

    fields
    {
        field(10; "Code"; Code[20])
        {
        }
        field(20; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(30; Description; Text[250])
        {
        }
    }

    keys
    {
        key(Key1; "Code", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Appraisalines: Record 51523234;
        TotalWeightings: Decimal;
        EmpAppraisal: Record "Staff Probation Appraisal";
        QualitativeGoals: Record "Qualitative Goals Setup";
        AverageRating: Decimal;
}

