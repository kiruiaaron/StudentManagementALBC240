

report 51523231 RoutineCheck
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/RoutineCheck.rdlc';

    dataset
    {
        dataitem(DataItem1; "Job Queue Entry")
        {

            trigger OnAfterGetRecord()
            begin
                jobQueRegister.RESET;
                jobQueRegister.SETRANGE("Job Queue Category Code", 'ICTAUTO');
                jobQueRegister.SETRANGE("User ID", 'KCAU\NAVSERVICE');
                i := 0;
                IF jobQueRegister.FIND('-') THEN BEGIN

                    REPEAT
                        i := i + 1;
                        IF (jobQueRegister.Status = 2) THEN BEGIN
                            "User Session Started" := 0DT;
                            "User Service Instance ID" := 0;
                            "User Session ID" := 0;

                            SetStatusValue(Status::Ready);
                        END;
                    UNTIL jobQueRegister.NEXT = 0;
                END;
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
        jobQueRegister: Record 472;
        i: Integer;
        JobQueueDispatcher_: Codeunit "448";

    local procedure SetStatusValue(NewStatus: Option)
    begin
        IF (jobQueRegister.Status <> jobQueRegister.Status::Ready) AND (NewStatus = jobQueRegister.Status::Ready) THEN BEGIN
            jobQueRegister."Last Ready State" := CURRENTDATETIME;
            jobQueRegister."Earliest Start Date/Time" := JobQueueDispatcher_.CalcInitialRunTime(jobQueRegister, CURRENTDATETIME);
            jobQueRegister."User ID" := 'KCAU\NAVSERVICE';
            CODEUNIT.RUN(CODEUNIT::"Job Queue - Enqueue", jobQueRegister);
        END;
        //IF (jobQueRegister.Status IN [jobQueRegister.Status::Ready,jobQueRegister.Status::"In Process"]) AND (NewStatus = jobQueRegister.Status::"On Hold") THEN BEGIN
        // CancelTask("System Task ID");
        // CLEAR("System Task ID");
        //END;
        jobQueRegister.Status := NewStatus;
        jobQueRegister.MODIFY;
    end;
}

