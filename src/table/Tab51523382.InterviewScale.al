table 51523382 "Interview Scale"
{

    fields
    {
        field(1;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2;From;Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3;"To";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4;Outcome;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Very Suitable,Suitable,Potentially Suitable,Not Suitable';
            OptionMembers = ,"Very Suitable",Suitable,"Potentially Suitable","Not Suitable";
        }
    }

    keys
    {
        key(Key1;"Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

