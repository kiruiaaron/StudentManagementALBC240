table 51523417 "Moodle Course"
{

    fields
    {
        field(1;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Unit Name";Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Semester Code";Code[20])
        {
            DataClassification = ToBeClassified;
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
            OptionCaption = ' ,Creation,Activation,Deactivation,Deletion,Updation';
            OptionMembers = " ",Creation,Activation,Deactivation,Deletion,Updation;
        }
        field(14;"Moodle ID";Integer)
        {
            DataClassification = ToBeClassified;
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
        field(20;"Base Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Base Unit Name";Text[150])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Programme Code","Stage Code","Unit Code","Alias Code")
        {
        }
    }

    fieldgroups
    {
    }
}

