

table 51523315 "Card Register"
{

    fields
    {
        field(1; "Account Number"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Moodle ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Account Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Email; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "National ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Phone; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Account Sub code"; Code[100])
        {
            DataClassification = ToBeClassified;
            Description = '//account owner course/programe/position';

            trigger OnValidate()
            begin
                Programme.RESET;
                Programme.SETRANGE(Code, "Account Sub code");
                IF Programme.FINDFIRST
                  THEN
                    "Account sub Name" := Programme.Description;
            end;
        }
        field(8; "Account sub Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Department Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Department Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Allow From"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Allow To"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Trans Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(14; Gender; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(15; "Date of Birth"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Acc Join Year"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(17; Picture; BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Account Status"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Card Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Account Category"; Option)
        {
            DataClassification = ToBeClassified;
            Description = 'Account owner';
            OptionCaption = 'Student,Lecturer,Employee';
            OptionMembers = Student,Lecturer,Employee;
        }
        field(21; Sync; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'sychronize account data';
        }
        field(22; SynU; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'sychronize updated account data';
        }
        field(23; SearchAcc; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = '//search for an acc';
        }
        field(24; syncGateControl; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25; ElectionPeriod; Text[30])
        {
            DataClassification = ToBeClassified;
            Description = 'Always update with the current voting period last synced';
        }
        field(26; "Allow Voter"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Allow a student to vote if true';
        }
        field(27; Campus; Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Account Number")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        "Trans Date" := TODAY;
    end;

    var
        Programme: Record Programme;
}

