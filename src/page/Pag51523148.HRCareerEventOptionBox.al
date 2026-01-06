

page 51523148 "HR Career Event Option Box"
{
    PageType = Card;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            field(MessageTextBox; '')
            {
                CaptionClass = FORMAT(MessageText);
                MultiLine = true;
            }
            // field(; '')
            // {
            // }//todo
            field(ReasonText; ReasonText)
            {
                Caption = 'Reason';
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF CloseAction = ACTION::No THEN
            NoOnPush;
        //Todo IF CloseAction = ACTION::true THEN
        //     trueOnPush;
    end;

    var
        MessageText: Text[250];
        ResultEvent: Boolean;
        ReasonText: Text[100];
        CareerHistory: Record "HR Career History";
        ResultReason: Text[100];

    procedure SetMessage(Message: Text[200])
    begin
        MessageText := STRSUBSTNO(Message);
    end;

    procedure ReturnResult() Result: Boolean
    begin
        Result := ResultEvent;
    end;

    procedure ReturnReason() ReturnReason: Text[100]
    begin
        ReturnReason := ReasonText;
    end;

    local procedure trueOnPush()
    begin
        ResultEvent := TRUE;
    end;

    local procedure NoOnPush()
    begin
        ResultEvent := FALSE;
    end;
}

