

report 51523148 "Course Reg_Balances"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Reg_Balances.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = WHERE(Posted = FILTER(true),
                                      Reversed = FILTER(false));
            RequestFilterFields = Programme, Semester, Campus;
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
            column(Desc; ProgDesc)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Cust.SETFILTER("No.", "Course Registration"."Student No.");
                IF Cust.FIND('-') THEN
                    Cnames := Cust.Name;


                IF ProgRec.GET("Course Registration".Programme) THEN
                    ProgDesc := ProgRec.Description;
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
        ProgDesc: Text;
        ProgRec: Record Programme;
}

