report 51523732 "Disable-Enable Users-BioStar"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"BioStar-Customer")
        {
            DataItemTableView = WHERE("Customer Type"=FILTER(Student));
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                ProcessedRecords+=1;
                CALCFIELDS("Balance (LCY)");

                ProgressWindow.UPDATE(1,(ProcessedRecords/TotalRecords)*10000 DIV 1);
                ProgressWindow.UPDATE(2,"No.");
                ProgressWindow.UPDATE(3,Name);
                ProgressWindow.UPDATE(4,IsCurrentStudent("No."));

                IF NOT IsCurrentStudent("No.") THEN
                //todo  BioStarIntegration.DisableEnableUserOnBioStar(0)
              //todo  ELSE
                 //todo BioStarIntegration.DisableEnableUserOnBioStar(1);

                COMMIT;
                IF ProcessedRecords=BioStarSetup."No. of Records Per Day" THEN
                  CurrReport.BREAK;
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                BioStarSetup.GET;
                BioStarSetup.TESTFIELD("Cutoff Date");
                BioStarSetup.TESTFIELD("No. of Records Per Day");

                TotalRecords:=COUNT;
                ProcessedRecords:=0;
                ProgressWindow.OPEN('Disabling/Enabling Users on BioStar @1@@@@@@@@@@@@\'+
                                    'Student No.                         #2############'+
                                    'Student Name                        #3############'+
                                    'Is Current                          #4############');
                SETFILTER("Date Registered",'>=%1',BioStarSetup."Cutoff Date");
                SETRANGE("BioStar Status","BioStar Status"::" ");
                SETRANGE("BioStar Response",'');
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

    local procedure IsCurrentStudent(StudentNo: Code[20]): Boolean
    var
        StudentUnits: Record "Student Units";
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");

        StudentUnits.RESET;
        StudentUnits.SETRANGE("Student No.",StudentNo);
        StudentUnits.SETRANGE(Semester,ApplicationSetup."Current Semester");
        EXIT(StudentUnits.FINDFIRST);
    end;
}

