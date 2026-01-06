
report 51523146 "Student Balances"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Student Balances.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            RequestFilterFields = Programme, Semester, "Student No.", Campus;
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(StudentNames; Cnames)
            {
            }
            column(Campus_CourseRegistration; "Course Registration".Campus)
            {
            }
            column(Semester_CourseRegistration; "Course Registration".Semester)
            {
            }
            column(Programme_CourseRegistration; "Course Registration".Programme)
            {
            }
            column(Stage_CourseRegistration; "Course Registration".Stage)
            {
            }
            column(TotalPaid_CourseRegistration; "Course Registration"."Total Paid")
            {
            }
            column(TotalBilled_CourseRegistration; "Course Registration"."Total Billed")
            {
            }
            column(TotalPaid1_CourseRegistration; "Course Registration"."Total Paid1")
            {
            }
            column(Balance_CourseRegistration; "Course Registration".Balance)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Cust.SETFILTER("No.", "Course Registration"."Student No.");
                IF Cust.FIND('-') THEN
                    Cnames := Cust.Name;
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
        Cust: Record Customer;
        Cnames: Code[50];
}

