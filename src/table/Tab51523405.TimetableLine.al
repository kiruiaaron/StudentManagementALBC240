table 51523405 "Timetable Line"
{

    fields
    {
        field(1;"Timetable No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Day Name";Text[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4;"Day Number";Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6;"Programme Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Programme;
        }
        field(7;"Unit Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Units/Subjects.";
        }
        field(8;"Slot Period (Hrs)";Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9;"Start Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"End Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Lecturer Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "HR Employee";
        }
        field(12;"Lecturer Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13;"Unit Name";Text[120])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16;Level;Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 1:1;
            Editable = false;
        }
        field(19;"No. of Students";Integer)
        {
            BlankZero = true;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(21;"Room Type";Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = ' ,Physical,Virtual,Lab,Studio';
            OptionMembers = " ",Physical,Virtual,Lab,Studio;
        }
        field(22;"Room Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Lecture Room";
        }
        field(23;"Room Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(24;Pool;Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Timetable No.","Line No.")
        {
        }
        key(Key2;"Timetable No.","Day Name","Programme Code",Level)
        {
        }
        key(Key3;"Timetable No.","Day Name","Lecturer Code","Start Time","End Time")
        {
        }
        key(Key4;"Timetable No.","Day Name","Programme Code",Level,"Start Time","End Time")
        {
        }
        key(Key5;"Timetable No.","Day Name","Unit Code")
        {
        }
    }

    fieldgroups
    {
    }
}

