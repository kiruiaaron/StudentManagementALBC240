

table 51523300 "Mpesa Error Logs"
{
    DrillDownPageID = 51523464;
    LookupPageID = 51523464;

    fields
    {
        field(1;"Entry No.";Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2;"Mpesa Ref No.";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Student No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Error Description";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5;Date;Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Mpesa Ref No.","Student No.")
        {
        }
    }

    fieldgroups
    {
    }
}

