table 51523423 "BioStar Setup"
{

    fields
    {
        field(1;"Primary Key";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Base URL";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Username;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4;Password;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Cutoff Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6;"No. of Records Per Day";Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

