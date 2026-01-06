

codeunit 51523013 "FP Posting Check"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        blnState: Boolean;
        blnJrnlState: Boolean;

    procedure ResetState()
    begin
        blnState:=FALSE;
    end;

    procedure SetState(Post: Boolean)
    begin
        blnState:=Post;
    end;

    procedure GetState() ActState: Boolean
    begin
        ActState:=blnState;
        EXIT(ActState);
    end;
}

