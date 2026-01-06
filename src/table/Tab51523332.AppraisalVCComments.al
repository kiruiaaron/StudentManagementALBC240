
    
table 51523332 "Appraisal VC Comments"
{

    fields
    {
        field(1;"Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;Text;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Deparment;Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code;
        }
    }

    keys
    {
        key(Key1;"Code",Deparment)
        {
        }
    }

    fieldgroups
    {
    }
}

