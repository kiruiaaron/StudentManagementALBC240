

report 51523152 "Uncheck/Check Semester as Curr"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/UncheckCheck Semester as Curr.rdlc';

    dataset
    {
        dataitem(Semester; Semester)
        {

            trigger OnAfterGetRecord()
            begin
                SemesterRec.RESET;
                SemesterRec.SETRANGE(Code, CurrSemester);
                //Semesterrec.SETRANGE(Campus,Campus);
                IF SemesterRec.FINDFIRST THEN BEGIN
                    REPEAT
                        SemesterRec."Current Semester" := TRUE;



                        SemesterRec.MODIFY;
                    UNTIL SemesterRec.NEXT = 0;
                END;
                SemesterRec.RESET;
                SemesterRec.SETRANGE(Code, PreviousSem);
                //Semesterrec.SETRANGE(Campus,Campus);
                IF SemesterRec.FINDFIRST THEN BEGIN
                    REPEAT
                        SemesterRec."Current Semester" := FALSE;



                        SemesterRec.MODIFY;
                    UNTIL SemesterRec.NEXT = 0;
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Option)
                {
                    field("Current Semester "; CurrSemester)
                    {
                        TableRelation = Semester.Code;
                    }
                    field("Previous Semseter "; PreviousSem)
                    {
                        TableRelation = Semester.Code WHERE("Current Semester" = FILTER(true));
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        MESSAGE('Unlocking Process Complete!');
    end;

    trigger OnPreReport()
    begin
        /* IF GUserRec.GET(USERID) AND (GUserRec."NAV Admin") THEN BEGIN
        IF CONFIRM('Are you sure you want to select this semester as current semester?')=FALSE THEN
          ERROR('Process Terminated!');
        END ELSE ERROR('You do not have rights to run this report!'); *///TODO
    end;

    var
        CurrSemester: Code[10];
        PreviousSem: Code[10];
        SemesterRec: Record Semester;
        GUserRec: Record "User Setup";
}

