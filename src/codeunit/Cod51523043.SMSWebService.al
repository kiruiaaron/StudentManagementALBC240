

codeunit 51523043 "SMS Web Service"
{

    /* trigger OnRun()
    begin
    end;

    procedure SendSMS(PhoneNo: Text;MessageText: Text) ReturnValue: Boolean
    var
        BulkSMSSetup: Record 51523344;
        RESTWSManagement: Codeunit "51523042";
        stringContent: DotNet StringContent;
        httpUtility: DotNet HttpUtility;
        encoding: DotNet Encoding;
        result: DotNet String;
        resultParts: DotNet Array;
        separator: DotNet String;
        HttpResponseMessage: DotNet HttpResponseMessage;
        JsonConvert: DotNet JsonConvert;
        null: DotNet Object;
        Window: Dialog;
        data: Text;
        statusCode: Text;
        statusText: Text;
    begin
        BulkSMSSetup.GET;
        BulkSMSSetup.TESTFIELD("User Name");
        BulkSMSSetup.TESTFIELD("Password Key");
        BulkSMSSetup.TESTFIELD(Activate,TRUE);

        Window.OPEN('Sending SMS...');

        data := 'username='  + httpUtility.UrlEncode(BulkSMSSetup."User Name",encoding.GetEncoding('ISO-8859-1'));
        data += '&password=' + httpUtility.UrlEncode(BulkSMSSetup.GetPassword(),encoding.GetEncoding('ISO-8859-1'));
        data += '&message='  + httpUtility.UrlEncode(MessageText,encoding.GetEncoding('ISO-8859-1'));
        data += '&msisdn='   + PhoneNo;
        data += '&want_report=0';

        stringContent := stringContent.StringContent(data,encoding.UTF8,'application/x-www-form-urlencoded');

        ReturnValue := RESTWSManagement.CallRESTWebService('https://bulksms.vsms.net/',
                                                           'eapi/submission/send_sms/2/2.0',
                                                           'POST',
                                                           stringContent,
                                                           HttpResponseMessage);
        Window.CLOSE;

        IF NOT ReturnValue THEN
          EXIT;

        result := HttpResponseMessage.Content.ReadAsStringAsync.Result;

        separator := '|';
        resultParts := result.Split(separator.ToCharArray());
        statusCode := resultParts.GetValue(0);
        statusText := resultParts.GetValue(1);

        IF NOT (statusCode IN ['0','1']) THEN
          ERROR('Sending SMS message failed!\Statuscode: %1\Description: %2',statusCode,statusText);

        InsertSMSEntries(MessageText,PhoneNo);
    end;

    procedure GetCredits(var BulkSMSSetup: Record "51523344")
    var
        RESTWSManagement: Codeunit 51523042;
        stringContent: DotNet StringContent;
        httpUtility: DotNet HttpUtility;
        encoding: DotNet Encoding;
        result: DotNet String;
        resultParts: DotNet Array;
        separator: DotNet String;
        HttpResponseMessage: DotNet HttpResponseMessage;
        JsonConvert: DotNet JsonConvert;
        null: DotNet Object;
        Window: Dialog;
        data: Text;
        statusCode: Text;
        statusText: Text;
    begin
        BulkSMSSetup.TESTFIELD("User Name");
        BulkSMSSetup.TESTFIELD("Password Key");
        BulkSMSSetup.TESTFIELD(Activate,TRUE);

        RESTWSManagement.CallRESTWebService('https://bulksms.vsms.net/',
                                            STRSUBSTNO('eapi/user/get_credits/1/1.1?username=%1&password=%2',BulkSMSSetup."User Name",BulkSMSSetup.GetPassword()),
                                            'GET',
                                            null,
                                            HttpResponseMessage);

        result := HttpResponseMessage.Content.ReadAsStringAsync.Result;

        separator := '|';
        resultParts := result.Split(separator.ToCharArray());
        statusCode := resultParts.GetValue(0);
        statusText := resultParts.GetValue(1);

        IF statusCode <> '0' THEN
          ERROR('GetCredits failed!\Statuscode: %1\Description: %2',statusCode,statusText);

        EVALUATE(BulkSMSSetup.Credits, statusText,9);
        BulkSMSSetup."Credits Checked At" := CURRENTDATETIME;
        BulkSMSSetup.MODIFY;
    end; *///TODO

    procedure InsertSMSEntries(var MessageTxt: Text; var PhoneNo: Text)
    var
        SMSNotEntry: Record 51523348;
    begin
        SMSNotEntry.INIT;
        SMSNotEntry."Message Type" := SMSNotEntry."Message Type"::Student;
        SMSNotEntry.Type := SMSNotEntry.Type::SMS;
        SMSNotEntry."Message Body" := MessageTxt;
        SMSNotEntry."Phone Number" := PhoneNo;
        SMSNotEntry."Date Send" := WORKDATE;
        SMSNotEntry."Time Send" := TIME;
        SMSNotEntry.INSERT;
    end;
}

