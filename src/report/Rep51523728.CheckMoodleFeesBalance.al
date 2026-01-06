report 51523728 "Check Moodle Fees Balance"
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

                IF "Exempt Fee Check" THEN
                  CurrReport.SKIP;

                ProgressWindow.UPDATE(1,(ProcessedRecords/TotalRecords)*10000 DIV 1);
                ProgressWindow.UPDATE(2,"User ID");
                ProgressWindow.UPDATE(3,"Full Name");

                IF ("Fees Balance">0) OR (NOT HasCourseRegistrationLine("User ID")) OR (NOT HasMetMinimumFeeThreshold("User ID"))  THEN;
                 //todo MoodleIntegration."Activate/DeactivateUser"(1)
              //todo  ELSE
                 //todo  MoodleIntegration."Activate/DeactivateUser"(0);
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                MoodleSetup.GET;
                ApplicationSetup.GET;
                ApplicationSetup.TESTFIELD("Current Semester");

                TotalRecords:=COUNT;
                ProcessedRecords:=0;
                ProgressWindow.OPEN('Checking Fees Balance & Deactivate/Activate @1@@@@@@@@@@@@\'+
                                    'Student No.                                 #2############'+
                                    'Student Name                                #3############');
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
        MoodleSetup: Record "Moodle Setup";
        ApplicationSetup: Record "Application Setup";

    local procedure HasCourseRegistrationLine(StudentNo: Code[20]): Boolean
    var
        CourseRegistration: Record "Course Registration";
    begin
        CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",StudentNo);
        CourseRegistration.SETRANGE(Semester,ApplicationSetup."Current Semester");
        EXIT(CourseRegistration.FINDFIRST);
    end;

    local procedure HasMetMinimumFeeThreshold(StudentNo: Code[20]) HasMet: Boolean
    var
        CourseRegistration: Record "Course Registration";
        FeesPaidPercent: Integer;
    begin
        MoodleSetup.TESTFIELD("Minimum Paid Fee %");
        HasMet:=FALSE;

        CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",StudentNo);
        CourseRegistration.SETRANGE(Semester,ApplicationSetup."Current Semester");
        IF CourseRegistration.FINDFIRST THEN BEGIN
          CourseRegistration.CALCFIELDS("Total Billed");
          CourseRegistration.CALCFIELDS("Total Paid1");
          IF CourseRegistration."Total Billed">0 THEN
            FeesPaidPercent:=ROUND(CourseRegistration."Total Paid1"/CourseRegistration."Total Billed",1,'=')*100
          ELSE
            FeesPaidPercent:=0;
          IF FeesPaidPercent>=MoodleSetup."Minimum Paid Fee %" THEN
            HasMet:=TRUE
          ELSE
            HasMet:=FALSE;
        END;
        EXIT(HasMet);
    end;
}

