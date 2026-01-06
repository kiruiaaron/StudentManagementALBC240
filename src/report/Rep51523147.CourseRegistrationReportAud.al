

report 51523147 "Course Registration Report Aud"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Registration Report Aud.rdlc';

    dataset
    {
        dataitem("Course Registration";"Course Registration")
        {
            DataItemTableView = WHERE("Units Taken"=FILTER(<>0));
            RequestFilterFields = Semester,Campus,Programme,"Registration Date";
            column(StudentNo_CourseRegistration;"Course Registration"."Student No.")
            {
            }
            column(StudentName_CourseRegistration;"Course Registration"."Student Name")
            {
            }
            column(Programme_CourseRegistration;"Course Registration".Programme)
            {
            }
            column(ProgrammeName_CourseRegistration;"Course Registration"."Programme Name")
            {
            }
            column(Campus_CourseRegistration;"Course Registration".Campus)
            {
            }
            column(Semester_CourseRegistration;"Course Registration".Semester)
            {
            }
            column(IntakeCode_CourseRegistration;"Course Registration"."Intake Code")
            {
            }
            column(UnitsTaken_CourseRegistration;"Course Registration"."Units Taken")
            {
            }
            column(TotalPaid_CourseRegistration;"Course Registration"."Total Paid")
            {
            }
            column(TotalBilled_CourseRegistration;"Course Registration"."Total Billed")
            {
            }
            column(Balance_CourseRegistration;"Course Registration".Balance)
            {
            }
            column(BalanceTotal_CourseRegistration;"Course Registration".BalanceTotal)
            {
            }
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

