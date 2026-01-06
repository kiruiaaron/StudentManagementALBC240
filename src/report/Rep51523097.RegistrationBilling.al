

report 51523097 "Registration Billing"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Registration Billing.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            DataItemTableView = SORTING("Reg. Transacton ID", "Student No.", Programme, Semester, Stage);
            RequestFilterFields = "Student No.", Programme, Stage, Semester, "Pre Paid";
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(Name; CustName)
            {
            }
            column(PrePaid_CourseRegistration; FORMAT("Course Registration"."Pre Paid"))
            {
            }
            column(TotalBilled_CourseRegistration; "Course Registration"."Total Billed")
            {
            }
            column(TotalPaid; TotPaid)
            {
            }
            column(BalanceTotal_CourseRegistration; "Course Registration".BalanceTotal)
            {
            }

            trigger OnAfterGetRecord()
            begin

                CustName := '';
                IF Cust.GET("Course Registration"."Student No.") THEN
                    CustName := Cust.Name;

                CALCFIELDS("Course Registration"."Total Paid1");
                IF "Course Registration"."Pre Paid" = TRUE THEN
                    TotPaid := "Course Registration"."Total Billed"
                ELSE
                    TotPaid := "Course Registration"."Total Paid1";

                TotalPaid := TotalPaid + TotPaid;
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
        CustName: Text[100];
        TotPaid: Decimal;
        TotalPaid: Decimal;
}

