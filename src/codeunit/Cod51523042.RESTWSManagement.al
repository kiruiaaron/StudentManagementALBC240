

codeunit 51523042 "REST WS Management"
{

    /* trigger OnRun()
    begin
    end;

    [TryFunction]
    procedure CallRESTWebService(BaseUrl: Text;Method: Text;RestMethod: Text;var HttpContent: DotNet HttpContent;var HttpResponseMessage: DotNet HttpResponseMessage)
    var
        HttpClient: DotNet HttpClient;
        Uri: DotNet Uri;
    begin
        HttpClient := HttpClient.HttpClient();
        HttpClient.BaseAddress := Uri.Uri(BaseUrl);

        CASE RestMethod OF
          'GET':    HttpResponseMessage := HttpClient.GetAsync(Method).Result;
          'POST':   HttpResponseMessage := HttpClient.PostAsync(Method,HttpContent).Result;
          'PUT':    HttpResponseMessage := HttpClient.PutAsync(Method,HttpContent).Result;
          'DELETE': HttpResponseMessage := HttpClient.DeleteAsync(Method).Result;
        END;

        HttpResponseMessage.EnsureSuccessStatusCode(); // Throws an error when no success
    end; *///TODO
}

