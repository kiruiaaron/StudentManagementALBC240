

report 51523171 "E-Mail Sender-Report(RFQ)"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("RFQ Header"; "RFQ Header")
        {

            trigger OnAfterGetRecord()
            begin
                /*  SMTP.GET;
                 RFQNumber := RFQNo;
                 //CLEAR(PurchaseQuote);
                 RFQVendor.RESET;
                 RFQVendor.SETRANGE(RFQ, "RFQ Header"."No.");
                 IF RFQVendor.FINDSET THEN BEGIN
                     REPEAT
                         CLEAR(PurchaseQuote);
                         IF RFQVendor.Email <> '' THEN
                             ProgressWindow.OPEN('Sending RFQ for Vendor No. #1#######', RFQVendor."Vendor No");
                         PurchasesPayablesSetup.GET;
                         //TODO PurchasesPayablesSetup.TESTFIELD("File Path");
                         FileName := '';
                         //TODO FileName := PurchasesPayablesSetup."File Path" + 'RFQ.pdf';




                         PurchaseHeader.RESET;
                         PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Quote);
                        //TODO PurchaseHeader.SETRANGE("Request for Quote No.", "No.");
                         PurchaseQuote.SETTABLEVIEW(PurchaseHeader);
                         IF FILE.EXISTS(FileName) THEN
                             FILE.ERASE(FileName);
                         PurchaseQuote.SAVEASPDF(FileName);

                         // REPORT.SAVEASPDF(REPORT::"Purchase - Quote",FileName,PurchaseHeader);

                         SMTPMail.CreateMessage(USERID, SMTP."User ID", RFQVendor.Email, 'Request For Quatation Report', '', TRUE);

                         SMTPMail.AppendBody('Dear' + ' ' + RFQVendor."Vendor Name" + ',');
                         SMTPMail.AppendBody('<br><br>');
                         SMTPMail.AppendBody('Please find the attached RFQ');
                         SMTPMail.AppendBody('<br><br>');
                         SMTPMail.AppendBody('Thank you.');
                         SMTPMail.AppendBody('<br><br>');
                         SMTPMail.AppendBody('Regards,');
                         SMTPMail.AppendBody('<br><br>');
                         SMTPMail.AppendBody('KCA');
                         SMTPMail.AppendBody('<br><br>');
                         SMTPMail.AppendBody('<br><br>');
                         SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
                         SMTPMail.AddAttachment(FileName, RFQAttachment);
                         SMTPMail.Send;
                         MESSAGE('RFQ Sent');
                         ProgressWindow.UPDATE(1, RFQVendor."Vendor No" + ':' + RFQVendor."Vendor Name");
                         ProgressWindow.CLOSE;
                     UNTIL RFQVendor.NEXT = 0;
                 END; *///TODO
                        //END;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Vendors: Record 23;
        //TODO SMTP: Record 409;
        //TODO SMTPMail: Codeunit "400";
        PayPeriod: Text;
        FileName: Text;
        RFQVendor: Record "Vendor Selection";
        RFQAttachment: Text;
        PeriodName: Text;
        ProgressWindow: Dialog;
        RFQNumber: Code[30];
        RFQNo: Code[30];
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        PurchaseHeader: Record 38;
        PurchaseQuote: Report 404;
}

