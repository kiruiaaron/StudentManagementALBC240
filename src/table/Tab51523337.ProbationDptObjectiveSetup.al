

table 51523337 "Probation Dpt Objective Setup"
{

    fields
    {
        field(10; "Code"; Code[20])
        {
        }
        field(20; Description; Text[100])
        {
        }
        field(30; Department; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DEPARTMENT'));
        }
        field(40; "Appraisal Period"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Appraisal Periods".Period;
        }
        field(50; "Weight (%)"; Decimal)
        {
            DataClassification = ToBeClassified;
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

