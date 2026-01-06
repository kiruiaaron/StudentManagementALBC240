

report 51523212 "Course Reg  Paid Balance"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Reg  Paid Balance.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            column(StudentNo_CourseRegistration;"Course Registration"."Student No.")
            {
            }
            column(Semester_CourseRegistration;"Course Registration".Semester)
            {
            }
            column(TotalPaid1_CourseRegistration;"Course Registration"."Total Paid1")
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Course Registration".CALCFIELDS("Course Registration"."Total Paid1");
                IF "Course Registration"."Total Paid1">0 THEN
                  CurrReport.SKIP;
            end;

            trigger OnPreDataItem()
            begin
                "Course Registration".SETRANGE("Course Registration".Semester,'TRIM2 22');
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
}

