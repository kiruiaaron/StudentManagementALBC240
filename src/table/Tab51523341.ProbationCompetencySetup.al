

table 51523341 "Probation Competency Setup"
{

    fields
    {
        field(10; "Code"; Code[20])
        {
        }
        field(20; Type; Option)
        {
            OptionCaption = 'Heading,Question';
            OptionMembers = Heading,Question;
        }
        field(30; Competencies; Text[100])
        {
        }
        field(40; Sequence; Integer)
        {
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(50; "Competency Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Core Competency,Technical Competency,Managerial Competency,Leadership Competency';
            OptionMembers = "Core Competency","Technical Competency","Managerial Competency","Leadership Competency";
        }
        field(60; Level; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Junior,Senior,Both';
            OptionMembers = " ",Junior,Senior,Both;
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

