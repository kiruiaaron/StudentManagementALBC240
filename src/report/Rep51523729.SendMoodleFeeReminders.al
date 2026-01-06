report 51523729 "Send Moodle Fee Reminders"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Moodle User")
        {
            DataItemTableView = SORTING("Semester Code","User ID")
                                ORDER(Ascending)
                                WHERE(Type=FILTER(Student));
            RequestFilterFields = "Semester Code","User ID";

            trigger OnAfterGetRecord()
            begin
                ProcessedRecords+=1;
                CALCFIELDS("Fees Balance");

                IF "Fees Balance">0 THEN BEGIN
                  ProgressWindow.UPDATE(1,(ProcessedRecords/TotalRecords)*10000 DIV 1);
                  ProgressWindow.UPDATE(2,"User ID");
                  ProgressWindow.UPDATE(3,"Full Name");
                //todo  MoodleIntegration.SendUserEmail(5);
                END  ELSE
                  CurrReport.SKIP
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                TotalRecords:=COUNT;
                ProcessedRecords:=0;
                ProgressWindow.OPEN('Sending Fees Reminders @1@@@@@@@@@@@@\'+
                                    'Student No.            #2############'+
                                    'Student Name           #3############');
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
        MoodleIntegration: Codeunit "51523063";
}

