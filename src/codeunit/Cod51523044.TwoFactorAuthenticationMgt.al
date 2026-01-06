

codeunit 51523044 "Two Factor Authentication Mgt."
{

    trigger OnRun()
    begin
    end;

    var
        BulKSmsSetup: Record 51523344;

    //[EventSubscriber(ObjectType::Codeunit, 1, 'OnBeforeCompanyOpen', '', false, false)]//TODO
    local procedure TwoFactorAuthenticationBeforeCompanyOpen()
    var
        UserSetup: Record "User Setup";
        SMSCode: Text;
        MessageText: Text;
        UserResponse: Text;
        EnterSMSCode: Page 51523653;
        Counter: Integer;
        CodeIsValid: Boolean;
        TryAgain: Boolean;
        SMSWebService: Codeunit "SMS Web Service";
    begin
        IF NOT UserSetup.GET(BulKSmsSetup.UserID) THEN
            EXIT;

        IF NOT BulKSmsSetup."Use Two Factor Authentication" THEN
            EXIT;

        SMSCode := FORMAT(RANDOM(100000000));
        MessageText := STRSUBSTNO('Use this code to login in %1: %2', COMPANYNAME, SMSCode);
        //SMSWebService.SendSMS(BulKSmsSetup."Phone No.", MessageText);//TODO
        TryAgain := TRUE;

        WHILE TryAgain DO BEGIN
            CLEAR(EnterSMSCode);
            IF EnterSMSCode.RUNMODAL <> ACTION::OK THEN
                ERROR('You canceled the login procedure');

            UserResponse := EnterSMSCode.GetSMSCode;

            CodeIsValid := UserResponse = SMSCode;
            Counter += 1;
            TryAgain := (NOT CodeIsValid) AND (Counter < 3);
        END;

        IF NOT CodeIsValid THEN
            ERROR('You entered an invalid code for 3 times');
    end;
}

