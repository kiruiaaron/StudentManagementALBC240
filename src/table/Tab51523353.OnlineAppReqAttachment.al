
table 51523353 "Online App Req Attachment"
{

    fields
    {
        field(1; "Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Required File Description"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Mandatory; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Section; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Bio,Academic,Qualifications';
            OptionMembers = Bio,Academic,Qualifications;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }
}

