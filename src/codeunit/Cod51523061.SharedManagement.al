codeunit 51523061 "Shared Management"
{

    trigger OnRun()
    begin
    end;

    //TODO procedure SendEmail(SendName: Text;Recipient: Text[50];Subject: Text[50];Body: Text)
    // var
    //     SMTPMail: Codeunit "400";
    //     SMTPMailSetup: Record "409";
    // begin
    //     SMTPMailSetup.GET;
    //     SMTPMail.CreateMessage(SendName,
    //                            SMTPMailSetup."User ID",
    //                            Recipient,
    //                            Subject,Body,
    //                            FALSE);
    //     SMTPMail.Send;
    //     //MESSAGE('Mail Sent');
    // end;

    procedure SendEmail(SendName: Text;Recipient: Text[50];Subject: Text[50];Body: Text)
    var
        EmailMessage: Codeunit "Email Message";
        EmailAccount: Record "Email Account";
        Email: Codeunit Email;
    begin
        EmailAccount.GET;
        EmailMessage.Create(
                            Recipient,
                            Subject,
                            Body,
                            true);
        // EmailMessage.AddRecipient(EmailRecipientType::To,Recipient);
        // EmailMessage.SetSenderName(SendName);
        Email.Send(EmailMessage);
        //MESSAGE('Mail Sent');
    end;
}

