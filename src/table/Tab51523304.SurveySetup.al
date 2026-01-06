table 51523304 "Survey Setup"
{

    fields
    {
        field(1;"Survey Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;SurveyUrl;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Programme;Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = Programme;
        }
        field(4;Semester;Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester;
        }
        field(5;"Start Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6;"End Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7;Active;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Created By";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Created Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Activate on Print ExamCard";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Active on Course Reg.";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12;Required;Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Survey Code",SurveyUrl,Programme)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Created By":=USERID;
        "Created Date":=TODAY;
    end;
}

