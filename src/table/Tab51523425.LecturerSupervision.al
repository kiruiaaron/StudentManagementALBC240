table 51523425 "Lecturer-Supervision"
{

    fields
    {
        field(1;"Student No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Customer;
        }
        field(2;"Semester Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Semester;
        }
        field(3;"Student Name";Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4;"Lecturer Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                HREmployee.GET("Lecturer Code");
                "Lecturer Name":=HREmployee.FullName;
            end;
        }
        field(5;"Lecturer Name";Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7;"Unit Name";Text[150])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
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

    var
        HREmployee: Record "HR Employee";
}

