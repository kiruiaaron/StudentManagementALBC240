report 51523726 "Extract-Push Moodle Data"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Integer)
        {
            DataItemTableView = SORTING(Number)
                                ORDER(Ascending);

            trigger OnAfterGetRecord()
            begin
                /*
                MoodleIntegration.BulkDeleteUsers(ApplicationSetup."Current Semester");
                COMMIT;
                
                MoodleIntegration.BulkDeleteUnits(ApplicationSetup."Current Semester");
                COMMIT;
                
                MoodleIntegration.BulkUnEnrollUnits(ApplicationSetup."Current Semester");
                COMMIT;
                
                */
                
                
                MoodleIntegration.BulkExtractUsers(ApplicationSetup."Current Semester");
                COMMIT;
                
                MoodleIntegration.BulkExtractCurriculumUnits(ApplicationSetup."Current Semester");
                COMMIT;
                
                MoodleIntegration.BulkExtractCourses(ApplicationSetup."Current Semester");
                COMMIT;
                
                MoodleIntegration.BulkExtractUserCourses(ApplicationSetup."Current Semester");
                COMMIT;

            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Completed');
                CurrReport.QUIT;
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE(Number,1);
                ApplicationSetup.GET;
                ApplicationSetup.TESTFIELD("Current Semester");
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
        MoodleIntegration: Codeunit "51523063";
        ApplicationSetup: Record "Application Setup";
}

