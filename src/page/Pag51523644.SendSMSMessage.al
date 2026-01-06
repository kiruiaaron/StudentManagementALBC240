

page 51523644 "Send SMS Message"
{
    PageType = NavigatePage;

    layout
    {
        area(content)
        {
            field(MobilePhoneNo; MobilePhoneNo)
            {
                Caption = 'Mobile Phone No.';
            }
            field(MessageText; MessageText)
            {
                Caption = 'Message';
                MultiLine = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Setup)
            {
                Image = XMLSetup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //todo RunObject = Page 60005;
            }
            action("Send SMS")
            {
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    IF (MobilePhoneNo <> '') AND (MessageText <> '') THEN;
                      //todo  IF NOT SMSWebService.SendSMS(MobilePhoneNo, MessageText) THEN;
                end;
            }
        }
    }

    var
        MobilePhoneNo: Text;
        MessageText: Text;
        SMSWebService: Codeunit "SMS Web Service";

    procedure SetPhoneNo(value: Text)
    begin
        MobilePhoneNo := value;
    end;
}

