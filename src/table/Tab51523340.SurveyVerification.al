table 51523340 "Survey Verification"
{

    fields
    {
        field(1;"Survey Code";Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Unique ID";Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Student No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Verification DateTime";DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Survey Code","Unique ID")
        {
        }
    }

    fieldgroups
    {
    }
}

