table 51523418 "Moodle User Course"
{

    fields
    {
        field(1;"User ID";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = IF ("User Type"=FILTER(Lecturer)) "HR Employee"
                            ELSE IF ("User Type"=FILTER(Student)) Customer;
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
        field(5;"User Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Student,Lecturer';
            OptionMembers = Student,Lecturer;
        }
        field(8;"Mode of Study";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Full-Time,Part-Time,Weekend,Distance Learning';
            OptionMembers = " ","Full-Time","Part-Time",Weekend,"Distance Learning";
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
        field(13;"Action";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Enrollment,Un-Enrollement';
            OptionMembers = " ",Enrollment,"Un-Enrollement";
        }
        field(15;"Alias Code";Code[70])
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(17;"Stage Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Alias Name";Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(19;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
    }

    keys
    {
        key(Key1;"User ID","Unit Code","Alias Code")
        {
        }
    }

    fieldgroups
    {
    }
}

