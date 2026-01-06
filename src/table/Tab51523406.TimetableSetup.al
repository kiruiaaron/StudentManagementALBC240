table 51523406 "Timetable Setup"
{

    fields
    {
        field(1;"Primary Key";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Timetable Nos.";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(3;"Exam Period (Days)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Slot Period (Hrs)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Slot Period 2 (Hrs)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6;"No. of Slots Per Semester";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Min. Units Per Programme Level";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Half,All';
            OptionMembers = Half,All;
        }
        field(8;"No. of Units Per Day Per Level";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Physical Class Threshold";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Virtual Class Threshold";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Lab Class Threshold";Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

