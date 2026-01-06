

table 51523338 "Probation Qualitative Goal"
{

    fields
    {
        field(10; "Code"; Code[20])
        {
        }
        field(20; Description; Text[100])
        {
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

    var
        Appraisalines: Record 51523234;
        TotalWeightings: Decimal;
        EmpAppraisal: Record "Staff Probation Appraisal";
        QualitativeGoals: Record "Qualitative Goals Setup";
        AverageRating: Decimal;
}

