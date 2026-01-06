

report 51523115 "Release Marks"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Release Marks.rdlc';

    dataset
    {
        dataitem("Programme Semesters"; "Programme Semesters")
        {
            RequestFilterFields = Semester, Campus;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(TIME; TIME)
            {
            }
            column(ProgrammeCode_ProgrammeSemesters; "Programme Semesters"."Programme Code")
            {
            }
            column(Semester_ProgrammeSemesters; "Programme Semesters".Semester)
            {
            }
            column(Remarks_ProgrammeSemesters; "Programme Semesters".Remarks)
            {
            }
            column(Budget_ProgrammeSemesters; "Programme Semesters".Budget)
            {
            }
            column(Current_ProgrammeSemesters; "Programme Semesters".Current)
            {
            }
            column(Campus_ProgrammeSemesters; "Programme Semesters".Campus)
            {
            }
            column(AllowOnlineResults_ProgrammeSemesters; "Programme Semesters"."Allow Online Results")
            {
            }
            column(AcademicYear_ProgrammeSemesters; "Programme Semesters"."Academic Year")
            {
            }
            column(ExamPeriod_ProgrammeSemesters; "Programme Semesters"."Exam Period")
            {
            }
            column(Test_ProgrammeSemesters; "Programme Semesters".Test)
            {
            }
            column(Semester; GNewSem)
            {
            }

            trigger OnAfterGetRecord()
            begin

                IF GSem <> '' THEN BEGIN
                    "Allow Online Results" := TRUE;
                    MODIFY;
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
                group("Report Filters")
                {
                    field(Semester; GNewSem)
                    {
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
        MESSAGE('Action Complete!');
    end;

    trigger OnPreReport()
    begin
        /*  IF NOT GUserRec.GET(USERID) AND NOT (GUserRec."Can Release Exams") THEN
             IF NOT CONFIRM('Release exams as per the applied filters?') = TRUE THEN
                 EXIT; *///TODO

        GSem := "Programme Semesters".GETFILTER(Semester);

        IF GSem = '' THEN
            ERROR('Please Provide the Correct Semester');
    end;

    var
        GSem: Code[20];
        GNewSem: Code[20];
        GCampus: Code[20];
        GStudType: Option " ","Full Time","Part Time","Distance Learning",Weekend;
        GNewFeeAmnt: Decimal;
        GNewFee: Boolean;
        GVisible: Boolean;
        GProgrammeSemester: Record "Programme Semesters";
        GUserRec: Record "User Setup";
        GHREmp: Record "HR Employee";
        GSemester: Record Semester;
        GSemester2: Record Semester;
        GExamPeriod: Record "Exam Periods";
        GSemFound: Boolean;
}

