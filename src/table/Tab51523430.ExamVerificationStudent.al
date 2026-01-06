table 51523430 "Exam Verification Student"
{

    fields
    {
        field(1;"Student No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Semester Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Reference No.";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"QR Code";BLOB)
        {
            DataClassification = ToBeClassified;
            SubType = Bitmap;
        }
        field(7;"Student Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Created DateTime";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Last Modified DateTime";DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Semester Code","Student No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        "Last Modified DateTime":=CURRENTDATETIME;
    end;
}

