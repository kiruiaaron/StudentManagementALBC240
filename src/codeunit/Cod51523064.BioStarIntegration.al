codeunit 51523064 "BioStar Integration"
{

    trigger OnRun()
    begin
    end;

    var
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        HttpClient: HttpClient;
        HttpRequest: HttpRequestMessage;
        HttpResponse: HttpResponseMessage;
        HttpContent: HttpContent;
       HttpHeaders: HttpHeaders;
       // HttpMethod: HttpMethod;
        //StringContent: StringContent;
        ResponseText: Text;
      //  MediaType: MediaTypeHeaderValue;
        BioStarSetup: Record "BioStar Setup"
;
        APIURL: Text;
        JsonData: Text[250];

    procedure DisableEnableUserOnBioStar(var BioStarCustomer: Record "BioStar-Customer";"Action": Integer)
    var
        SessionId: Text[100];
        FormattedUserID: Text[20];
        ResposeCodeValue: Code[10];
        ResponseMessageValue: Text[20];
    begin
        BioStarSetup.GET;
        BioStarSetup.TESTFIELD("Base URL");
        BioStarSetup.TESTFIELD(Username);
        BioStarSetup.TESTFIELD(Password);
        SessionId:=GetAuthorizationSessionID;
        FormattedUserID := CONVERTSTR(BioStarCustomer."No.", '/', '_');

        HttpClient := HttpClient;
        HttpRequest.Method := 'PUT';
        APIURL := BioStarSetup."Base URL"+'/api/users/' + FORMAT(FormattedUserID);
        //HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, APIURL);
        HttpRequest.SetRequestUri(APIURL);

        IF Action=1 THEN
          JsonData := '{"User": {"disabled": false}}'
        ELSE
          JsonData := '{"User": {"disabled": true}}';
       // StringContent := StringContent.StringContent(JsonData);
       HttpContent.WriteFrom(JsonData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/json');
        // StringContent.Headers.ContentType := MediaType;
     //todo   HttpContent.GetHeaders().Add('Content-Type', 'application/json');

        HttpRequest.Content := HttpContent;

       //tpdp HttpResponse := HttpClient.SendAsync(HttpRequest).Result;
        HttpContent := HttpResponse.Content;

     //todo   ResponseText := HttpContent.ReadAs().Result;

        // Check if the request was successful
        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
            // Parse the JSON response
          //todo  JsonObject := JsonObject.Parse(ResponseText);

            // Extract values
          //todo  ResposeCodeValue := JsonObject.Get('Response').Get('code').ToString();
          //todo  ResponseMessageValue := JsonObject.Get('Response').Get('message').ToString();

            IF (ResposeCodeValue='0') AND (ResponseMessageValue='Success') THEN BEGIN
              IF Action=1 THEN
                BioStarCustomer."BioStar Status":=BioStarCustomer."BioStar Status"::Enabled
              ELSE
                BioStarCustomer."BioStar Status":=BioStarCustomer."BioStar Status"::Disabled;
            END;
            BioStarCustomer."BioStar Response":=COPYSTR(ResponseText,1,250);
        END ELSE BEGIN
            BioStarCustomer."BioStar Response":=COPYSTR(ResponseText,1,250);
        END;
        BioStarCustomer.MODIFY;
        COMMIT;
    end;



    local procedure GetAuthorizationSessionID() SessionId: Text[100]
    var
        HeaderText: Text;
        StartPos: Integer;
        EndPos: Integer;
        LineBreakPos: Integer;
    begin
        BioStarSetup.GET;
        BioStarSetup.TESTFIELD("Base URL");
        BioStarSetup.TESTFIELD(Username);
        BioStarSetup.TESTFIELD(Password);

        APIURL := BioStarSetup."Base URL"+'/api/login';
        JsonData := '{"User": {"login_id": "' + BioStarSetup.Username + '", "password": "' + BioStarSetup.Password + '"}}';
        HttpClient := HttpClient;
        HttpRequest.Method := 'Post';
        //todo HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, APIURL);

        // StringContent := StringContent.StringContent(JsonData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/json');
        // StringContent.Headers.ContentType := MediaType;
        // HttpRequest.Content := StringContent;

      //todo  HttpResponse := HttpClient.SendAsync(HttpRequest).Result;
        HttpContent := HttpResponse.Content;
        HttpHeaders := HttpResponse.Headers;

       //todo ResponseText := HttpContent.ReadAsStringAsync().Result;
        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
          HeaderText := FORMAT(HttpHeaders);

          StartPos := STRPOS(HeaderText, 'bs-session-id:');
          IF StartPos > 0 THEN BEGIN
          StartPos := StartPos + STRLEN('bs-session-id: ');

          LineBreakPos := STRPOS(COPYSTR(HeaderText, StartPos), 'X-');
          IF LineBreakPos = 0 THEN
              LineBreakPos := STRPOS(COPYSTR(HeaderText, StartPos), '\');

          IF LineBreakPos > 0 THEN
              EndPos := StartPos + LineBreakPos - 2
          ELSE
              EndPos := STRLEN(HeaderText);
          SessionId := COPYSTR(HeaderText, StartPos, EndPos - StartPos);
          SessionId := DELCHR(SessionId, '=', ' ');
        END;
        END ELSE BEGIN
            //ERROR('Login failed: ' + FORMAT(HttpResponse.StatusCode) + ' - ' + ResponseText);
          SessionId:='';
        END;
        EXIT(SessionId);
    end;

    //TODO trigger JsonArray::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonObject::PropertyChanged(sender: Variant;e: DotNet PropertyChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonObject::PropertyChanging(sender: Variant;e: DotNet PropertyChangingEventArgs)
    // begin
    // end;

    //TODO trigger JsonObject::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonObject::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JsonObject::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;
}

