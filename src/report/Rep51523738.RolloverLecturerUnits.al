report 51523738 "Rollover Lecturer Units"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Lecturers Units")
        {

            trigger OnAfterGetRecord()
            begin
                CLEAR(LecturersUnits);
              //todo  LecturersUnits.TRANSFERFIELDS("Lecturers Units");
                LecturersUnits.Semester := ApplicationSetup."Current Semester";
                LecturersUnits.INSERT;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Rollover Completed');
            end;

            trigger OnPreDataItem()
            begin
                ApplicationSetup.GET;
                ApplicationSetup.TESTFIELD("Previous Semester");
                ApplicationSetup.TESTFIELD("Current Semester");
                SETRANGE(Semester,ApplicationSetup."Previous Semester");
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
        LecturersUnits: Record "Lecturers Units";
        ApplicationSetup: Record "Application Setup";
}

