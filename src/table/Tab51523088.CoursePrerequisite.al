

table 51523088 "Course Prerequisite"
{

    fields
    {
        field(1;Programme;Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2;Stage;Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE ("Programme Code"=FIELD(Programme));
        }
        field(3;Requirement;Text[150])
        {
            NotBlank = true;
        }
        field(4;Mandatory;Boolean)
        {
        }
        field(5;"Allow Rider";Boolean)
        {
        }
        field(6;Unit;Code[20])
        {
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD(Programme),
                                                          "Stage Code"=FIELD(Stage));
        }
    }

    keys
    {
        key(Key1;Programme,Stage,Requirement)
        {
        }
    }

    fieldgroups
    {
    }
}

