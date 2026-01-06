table 51523336 "Probation Competency"
{

    fields
    {
        field(10;"Appraisal No";Code[20])
        {
        }
        field(20;"Line No";Integer)
        {
            AutoIncrement = true;
        }
        field(30;Competency;Text[100])
        {
        }
        field(40;Score;Integer)
        {
            DataClassification = ToBeClassified;
            MaxValue = 5;
            MinValue = 1;
        }
        field(50;Comments;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(60;Type;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Heading,Question';
            OptionMembers = Heading,Question;
        }
        field(70;"Competency Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Core Competency,Technical Competency,Managerial Competency,Leadership Competency';
            OptionMembers = "Core Competency","Technical Competency","Managerial Competency","Leadership Competency";
        }
        field(80;"Competency Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(90;"Appraisal Period";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(100;Source;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Staff Appraisal,Staff Probation';
            OptionMembers = " ","Staff Appraisal","Staff Probation";
        }
    }

    keys
    {
        key(Key1;"Appraisal No","Line No")
        {
        }
        key(Key2;"Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Appraisalines: Record "51523234";
        TotalWeightings: Decimal;
        EmpAppraisal: Record "Staff Probation Appraisal";
        QualitativeGoals: Record "51523242";
        AverageRating: Decimal;
}

