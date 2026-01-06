page 51523337 "ErrorLogging_Portal"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "ErrorLogging_Portal";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(ErrorLogID;Rec.ErrorLogID)
                {
                    Editable = false;
                }
                field(UserID;UserID)
                {
                    Editable = false;
                }
                field(Section;Rec.Section)
                {
                    Editable = false;
                }
                field(StackTrace;Rec.StackTrace)
                {
                    Editable = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CLEAR(Rec.StackTrace);
                        IF StackTraceTxt <> '' THEN BEGIN
                           Rec.StackTrace.CREATEOUTSTREAM(StackTraceMemWriter);
                           StackTraceMemWriter.WRITE(StackTraceTxt);
                        END;
                    end;
                }
                field(DateOccured;Rec.DateOccured)
                {
                    Editable = false;
                }
                field(RequestBody;Rec.RequestBody)
                {
                    Editable = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CLEAR(Rec.RequestBody);
                        IF RequestBodyTxt <> '' THEN BEGIN
                           Rec.RequestBody.CREATEOUTSTREAM(RequestBodyMemWriter);
                           RequestBodyMemWriter.WRITE(RequestBodyTxt);
                        END;
                    end;
                }
            }
            group(" ")
            {
                field("StackTrace Details";StackTraceTxt)
                {
                    Editable = false;
                    MultiLine = true;
                }
                field("Request Content Details";RequestBodyTxt)
                {
                    Editable = false;
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CALCFIELDS(RequestBody);
        IF Rec.RequestBody.HASVALUE THEN BEGIN
           Rec.RequestBody.CREATEINSTREAM(RequestBodyMemReader);
           RequestBodyMemReader.READ(RequestBodyTxt); // ,MAXSTRLEN(HeaderTxt)
        END;

        Rec.CALCFIELDS(StackTrace);
        IF Rec.StackTrace.HASVALUE THEN BEGIN
           REC.StackTrace.CREATEINSTREAM(StackTraceMemReader);
           StackTraceMemReader.READ(StackTraceTxt); // ,MAXSTRLEN(DataTxt)
        END;
    end;

    var
        StackTraceTxt: Text[1024];
        RequestBodyTxt: Text[1024];
        StackTraceMemReader: InStream;
        StackTraceMemWriter: OutStream;
        RequestBodyMemReader: InStream;
        RequestBodyMemWriter: OutStream;
}

