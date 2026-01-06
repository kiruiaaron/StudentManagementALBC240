

report 51523210 "Exam Serial No Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Exam Serial No Report.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            RequestFilterFields = "Student No.", Programme, Semester;
            column(StudentNo; "Course Registration"."Student No.")
            {
            }
            column(StudentName_; StudentName)
            {
            }
            column(Programme; "Course Registration".Programme)
            {
            }
            column(RegistrationDate; "Course Registration"."Registration Date")
            {
            }
            column(Semester; "Course Registration".Semester)
            {
            }
            column(ExamSerialNo_; "Course Registration"."Exam Serial No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET("Course Registration"."Student No.") THEN
                    StudentName := Cust.Name;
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
        StudentName: Text;
        Cust: Record Customer;
}

