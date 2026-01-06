table 51523432 "Exam Verification Course"
{

    fields
    {
        field(1;"Student No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(2;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Semester Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester;
        }
        field(4;"Unit Name";Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(6;Verified;Boolean)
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
        field(11;"Verified By";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "HR Employee";
        }
    }

    keys
    {
        key(Key1;"Semester Code","Student No.","Unit Code")
        {
        }
    }

    fieldgroups
    {
    }
}

