report 51523716 "Contract Notification-Legal"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Contract Approval")
        {
            DataItemTableView = WHERE(Status=FILTER(Approved));

            trigger OnAfterGetRecord()
            var
                SenderName: Label 'Contract';
                Subject: Label 'Contract Expiry Notification';
                Body: Label 'Dear %1, We wish to notify you that Contract %2 has %3 months remaining to expire.';
                NoOfMonthsRem: Integer;
            begin
                ContractSetup.GET;
                IF "Expected Completion Date"<>0D THEN BEGIN
                  NoOfMonthsRem := DATE2DMY("Expected Completion Date", 2) - DATE2DMY(TODAY, 2)
                                   + 12*(DATE2DMY("Expected Completion Date", 3) - DATE2DMY(TODAY, 3));
                  IF NoOfMonthsRem<=ContractSetup."Notify Before (Months)" THEN BEGIN
                    IF ContractSetup."Legal Officer 2 Email"<>'' THEN
                    //todo  SharedManagement.SendEmail(SenderName,ContractSetup."Legal Officer 1 Email",Subject,STRSUBSTNO(Body,ContractSetup."Legal Officer 1","No.",FORMAT(NoOfMonthsRem)));
                    IF ContractSetup."Legal Officer 2 Email"<>'' THEN;
                     ///todo SharedManagement.SendEmail(SenderName,ContractSetup."Legal Officer 2 Email",Subject,STRSUBSTNO(Body,ContractSetup."Legal Officer 2","No.",FORMAT(NoOfMonthsRem)));
                  END;
                END;
            end;

            trigger OnPostDataItem()
            begin
                //MESSAGE('Email Sent');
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
        ContractSetup: Record "Contract Setup";
       //todo SharedManagement: Codeunit Programme;
}

