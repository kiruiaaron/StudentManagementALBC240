table 51523435 "Lecturer Campus Allocation"
{

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Stage Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Semester Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Lecturer Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(20;"Full Time";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Part Time";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(22;Weekend;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(23;"Distance Learning";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Programme Code","Stage Code","Unit Code","Semester Code","Lecturer Code","Campus Code")
        {
        }
    }

    fieldgroups
    {
    }
}

