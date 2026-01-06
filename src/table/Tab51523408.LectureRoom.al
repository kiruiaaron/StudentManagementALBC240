table 51523408 "Lecture Room"
{

    fields
    {
        field(1;"Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;Name;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Capacity;Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(5;Active;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6;Type;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Physical,Virtual,Lab,Studio';
            OptionMembers = " ",Physical,Virtual,Lab,Studio;
        }
        field(7;"Slot Period (Hrs)";Integer)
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
}

