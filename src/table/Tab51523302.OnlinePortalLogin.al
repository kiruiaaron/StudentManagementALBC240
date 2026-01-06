
table 51523302 "Online Portal Login"
{

    fields
    {
        field(1; "Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "First Name"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Last Name"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Gender; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(5; "Email Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Password; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Date Of Birth"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Stores the date of birth of the applicant in the database';

            trigger OnValidate()
            begin
                AppSetup.GET();
                AppSetup.TESTFIELD(AppSetup."Minimum Entry Age");
                AppSetup.TESTFIELD(AppSetup."Maximum Entry Age");

                IF (TODAY - "Date Of Birth") < AppSetup."Minimum Entry Age" THEN
                    ERROR('The Minimum Age for Applicant is ' + FORMAT(AppSetup."Minimum Entry Age"));
            end;
        }
        field(8; "Creation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Account Validated"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(11; "How did you know about KCA"; Option)
        {
            OptionCaption = ' ,Facebook,Twitter,Newspaper,Friend,Instagram,Whatsapp,Others';
            OptionMembers = " ",Facebook,Twitter,Newspaper,Friend,Instagram,Whatsapp,Others;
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

    trigger OnInsert()
    begin

        IF Code = '' THEN BEGIN
            AppSetup.GET;
            AppSetup.TESTFIELD("Portal Nos.");
            NoSeriesMgt.InitSeries(AppSetup."Portal Nos.", xRec."No. Series", 0D, Code, "No. Series");
        END;

        "Creation Date" := TODAY;
    end;

    var
        AppSetup: Record "Application Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}

