table 51523416 "Moodle User"
{

    fields
    {
        field(1;Type;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Student,Lecturer';
            OptionMembers = Student,Lecturer;
        }
        field(2;"User ID";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = IF (Type=FILTER(Lecturer)) "HR Employee"
                            ELSE IF (Type=FILTER(Student)) Customer;
        }
        field(3;"Full Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Semester Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester;
        }
        field(6;"API Response";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Email Address";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"National ID";Text[50])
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
        field(11;"Status Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Fees Balance";Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" WHERE ("Customer No."=FIELD("User ID")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(13;"Action";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Creation,Activation,Deactivation,Deletion,Role Assignment';
            OptionMembers = " ",Creation,Activation,Deactivation,Deletion,"Role Assignment";
        }
        field(14;"Moodle ID";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(15;"Moodle UserName";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Exempt Fee Check";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;Type,"User ID")
        {
        }
    }

    fieldgroups
    {
    }
}

