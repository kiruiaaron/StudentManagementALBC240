report 51523719 "Extract Current Units"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Student Units")
        {
            DataItemTableView = WHERE(Unit=FILTER(<>''));

            trigger OnAfterGetRecord()
            var
               //todo TimetableManagement: Codeunit "Course Registration";
            begin
                ProcessedRecords+=1;

                UnitsSubjects.RESET;
                UnitsSubjects.SETRANGE("Programme Code",Programme);
                UnitsSubjects.SETRANGE(Code,Unit);
                IF UnitsSubjects.FINDFIRST THEN;


                ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
                ProgressWindow.UPDATE(2,Programme);
                ProgressWindow.UPDATE(3,Unit);
                ProgressWindow.UPDATE(4,UnitsSubjects.Desription);

                 IF ((StudentUnitsPrev.Programme <> Programme) OR (StudentUnitsPrev.Unit <> Unit)) THEN BEGIN
                //todo  TimetableManagement.ExtractCurrentUnits("Student Units",UnitsSubjects,ApplicationSetup."Current Semester");
                  //todo StudentUnitsPrev:="Student Units";
                  END;
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                ApplicationSetup.GET;
                ApplicationSetup.TESTFIELD("Current Semester");

                SETRANGE(Semester,ApplicationSetup."Current Semester");
                SETFILTER(Stage,'<>%1&<>%2','SPECIAL','SUPPLEMENTARY');
                SETFILTER(Unit,'<>%1','');
                SETFILTER(Programme,'<>%1','');

                TotalRecords:=COUNT;
                ProcessedRecords:=0;

                ProgressWindow.OPEN('Extracting Current Units...@1@@@@@@@@@@\'+
                                    'Programme        #2##########\'+
                                    'Unit Code        #3##########\'+
                                    'Unit Name        #4##########\');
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
        Error000: Label 'Semester cannot be blank';
        ApplicationSetup: Record "Application Setup";
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        ProgressWindow: Dialog;
        UnitsSubjects: Record "Units/Subjects.";
        StudentUnitsPrev: Record "Student Units";
}

