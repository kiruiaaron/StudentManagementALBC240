table 51523413 "Unit Lecturer"
{
    DrillDownPageID = 51523756;
    LookupPageID = 51523756;

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(3;"Lecturer Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                IF HREmployee.GET("Lecturer Code") THEN
                "Lecturer Name":=HREmployee.FullName;
            end;
        }
        field(4;"Lecturer Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6;"Full Time";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Part Time";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8;Weekend;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Distance Learning";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Programme Code","Unit Code","Lecturer Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HREmployee: Record "HR Employee";
}

