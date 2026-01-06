table 51523344 "BulkSMS Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
        }
        field(3; "User Name"; Text[250])
        {
        }
        field(4; "Password Key"; Guid)
        {
        }
        field(5; Credits; Decimal)
        {
            Editable = false;
        }
        field(6; "Credits Checked At"; DateTime)
        {
            Editable = false;
        }
        field(7; "Phone No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Use Two Factor Authentication"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; UserID; Code[70])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(10; Activate; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ExchangeAccountNotConfiguredErr: Label 'The Exchange account is not configured.';
        Text001: Label 'Autodiscovery of Exchange Service failed.';

    procedure SetPassword(PasswordText: Text)
    var
    //ServicePassword: Record "1261";
    begin
        // IF ISNULLGUID("Password Key") OR NOT ServicePassword.GET("Password Key") THEN BEGIN
        //     ServicePassword.SavePassword(PasswordText);
        //     ServicePassword.INSERT(TRUE);
        //     "Password Key" := ServicePassword.Key;
        // END ELSE BEGIN
        //     ServicePassword.SavePassword(PasswordText);
        //     ServicePassword.MODIFY;
        // END; TODO
    end;

    procedure GetPassword(): Text
    var
    //ServicePassword: Record "Isolate";
    begin
        IF NOT ISNULLGUID("Password Key") THEN;
        // IF ServicePassword.GET("Password Key") THEN
        //     EXIT(ServicePassword.GetPassword()); TODO
    end;

    procedure GetCredits()
    var
        SMSWebService: Codeunit "SMS Web Service";
    begin
        //TODO SMSWebService.GetCredits(Rec);
    end;
}

