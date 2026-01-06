

page 51523653 "Enter SMS Code"
{
    PageType = StandardDialog;

    layout
    {
        area(content)
        {
            field(SMSCode;SMSCode)
            {
                Caption = 'Enter the code you received by SMS';
            }
        }
    }

    actions
    {
    }

    var
        SMSCode: Text;

    procedure GetSMSCode(): Text
    begin
        EXIT(SMSCode);
    end;
}

