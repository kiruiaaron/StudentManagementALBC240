report 51523724 "Archive Approval Entries"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1;"Approval Entry")
        {

            trigger OnAfterGetRecord()
            begin

                ProcessedRecords += 1;
                ProgressWindow.UPDATE(1, ROUND(ProcessedRecords / TotalRecords * 10000, 1));
               //todo ApprovalEntryArchive.TRANSFERFIELDS("Approval Entry");
                ApprovalEntryArchive.INSERT;
                DELETE;
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
                MESSAGE('Archiving Completed')
            end;

            trigger OnPreDataItem()
            begin
                SETFILTER("Last Date-Time Modified",'<=%1',CREATEDATETIME(DMY2DATE(31, 12, 2024), 0T));
                TotalRecords:=COUNT;
                ProcessedRecords:=0;
                ProgressWindow.OPEN('Archiving...@1@@@@@@@@@@');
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
        ApprovalEntryArchive: Record "51523411";
        ProgressWindow: Dialog;
        TotalRecords: Integer;
        ProcessedRecords: Integer;
}

