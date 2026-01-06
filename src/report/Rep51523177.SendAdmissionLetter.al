

report 51523177 "Send Admission Letter"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Admission Form Header"; "Admission Form Header")
        {

            trigger OnAfterGetRecord()
            begin
                //{Periods.SETRANGE("Payroll Code","Employee Payroll Notifications"."Payroll Code");





                FileName := "Admission Form Header"."Admission No." + '_Admission_Letter.pdf';
                FilePath := 'C:\Admission\' + FileName;
                AdmissionLetterRpt.SETTABLEVIEW("Admission Form Header");
                // IF FILE.EXISTS(FilePath) THEN
                //     FILE.ERASE(FilePath);
                // AdmissionLetterRpt.SAVEASPDF(FilePath);

                Subject := 'Admission Letter for -' + "Admission Form Header".Surname + '' + "Admission Form Header"."Other Names";
                //TODO SMTP.GET;
                //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
                /* SMTPMail.CreateMessage('KCA', SMTP."User ID", "Admission Form Header"."E-Mail", Subject, '', TRUE);
                //SMTPMail.AddBCC('payrol@nakuruwater.co.ke');

                SMTPMail.AppendBody('Dear' + ' ' + "Admission Form Header".Surname + ',');
                SMTPMail.AppendBody('<br><br>');
                Body := 'Herein, Please find  attached  admission letter';
                SMTPMail.AppendBody(Body);
                SMTPMail.AppendBody('<br><br>');
                SMTPMail.AppendBody('Thank you.');
                SMTPMail.AppendBody('<br><br>');
                SMTPMail.AppendBody('Regards,');
                SMTPMail.AppendBody('<br><br>');
                SMTPMail.AppendBody('HR & Administration Department');
                SMTPMail.AppendBody('<br><br>');
                SMTPMail.AppendBody('<br><br>');
                SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
                SMTPMail.AddAttachment(FilePath, FileName);
                SMTPMail.Send;
                CLEAR(SMTPMail); *///TODO
                MESSAGE('Report successfully sent');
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
        AdmissionLetterRpt: Report "Admission Letter-Provisional";
        AdmissionFormHeaderRec: Record "Admission Form Header";
        //TODO SMTP: Record 409;
        FileName: Text;
        Body: Text;
        FilePath: Text;
        Subject: Text;
    //TODO SMTPMail: Codeunit "400";
}

