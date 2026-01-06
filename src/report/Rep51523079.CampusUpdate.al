

report 51523079 "Campus Update"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Campus Update.rdlc';

    dataset
    {
        dataitem( "Course Registration";  "Course Registration")
        {
            DataItemTableView = SORTING("Reg. Transacton ID", "Student No.", Programme, Semester, Stage);
            RequestFilterFields = Campus;
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(Semester_CourseRegistration; "Course Registration".Semester)
            {
            }
            column(Campus_CourseRegistration; "Course Registration".Campus)
            {
            }
            column(UserID_CourseRegistration; "Course Registration"."User ID")
            {
            }

            trigger OnAfterGetRecord()
            begin

                IF Cust.GET("Course Registration"."Student No.") THEN BEGIN
                    "Course Registration".Campus := Cust."Global Dimension 1 Code";
                    "Course Registration".MODIFY;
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
        Cust: Record Customer;
}

