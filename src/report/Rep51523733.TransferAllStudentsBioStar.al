report 51523733 "Transfer All Students-BioStar"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Customer)
        {
            DataItemTableView = WHERE("Customer Type"=FILTER(Student));
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                ProcessedRecords+=1;

                ProgressWindow.UPDATE(1,(ProcessedRecords/TotalRecords)*10000 DIV 1);
                ProgressWindow.UPDATE(2,"No.");
                ProgressWindow.UPDATE(3,Name);
                IF BioStarCustomer.GET("No.") THEN
                  CurrReport.SKIP
                ELSE BEGIN
                //todo  BioStarCustomer.TRANSFERFIELDS(Customer);
                  BioStarCustomer.INSERT;
                END;

            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                BioStarSetup.GET;

                TotalRecords:=COUNT;
                ProcessedRecords:=0;
                ProgressWindow.OPEN('Transfering Students @1@@@@@@@@@@@@\'+
                                    'Student No.          #2############\'+
                                    'Student Name         #3############');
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
        ProgressWindow: Dialog;
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        BioStarIntegration: Codeunit "51523064";
        ApplicationSetup: Record "Application Setup";
        BioStarSetup: Record "51523423";
        BioStarCustomer: Record "BioStar-Customer";
}

