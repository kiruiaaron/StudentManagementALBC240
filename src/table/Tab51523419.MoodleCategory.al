table 51523419 "Moodle Category"
{

    fields
    {
        field(1;"Code";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;Name;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Moodle ID";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Action";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Creation,Deletion';
            OptionMembers = " ",Creation,Deletion;
        }
        field(9;"Created DateTime";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Last Modified DateTime";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(11;"API Response";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Status Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Created DateTime":=CURRENTDATETIME;
    end;

    trigger OnModify()
    begin
        "Created DateTime":=CURRENTDATETIME;
    end;
}

