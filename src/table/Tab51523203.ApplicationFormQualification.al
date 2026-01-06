

table 51523203 "Application Form Qualification"
{

    fields
    {
        field(1;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Application No.";Code[20])
        {
        }
        field(3;"Where Obtained";Text[250])
        {
        }
        field(4;"From Date";Date)
        {
        }
        field(5;"To Date";Date)
        {
        }
        field(6;Qualification;Text[250])
        {

            trigger OnValidate()
            begin
                "File Description":=Qualification;
            end;
        }
        field(7;Award;Text[50])
        {
        }
        field(8;Course;Code[250])
        {
        }
        field(9;"File Description";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(10;"File Path";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Attachment No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Is Attached";Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"Line No.","Application No.")
        {
        }
    }

    fieldgroups
    {
    }
}

