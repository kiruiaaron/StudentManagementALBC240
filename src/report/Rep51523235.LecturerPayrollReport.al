

report 51523235 "Lecturer Payroll Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Lecturer Payroll Report.rdlc';

    dataset
    {
        dataitem("Lecturer Payroll Header"; "Lecturer Payroll Header")
        {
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
            column(Period; UPPERCASE(FORMAT("Document Date", 0, '<Month Text> <year4>')))
            {
            }
            column(Lecturer_PNo; "Lecturer Payroll Header"."No.")
            {
            }
            column(Lecturer_DocDate; "Lecturer Payroll Header"."Document Date")
            {
            }
            column(Lecturer_PayrollPeriod; "Lecturer Payroll Header"."Payroll Period")
            {
            }
            column(Lecturer_TotalAmnt; "Lecturer Payroll Header"."Total Amount")
            {
            }
            dataitem("Lecturer Payroll Line"; "Lecturer Payroll Line")
            {
                DataItemLink = "No."=FIELD("No.");
                column(Lecturer_EmployeeNo; "Lecturer Payroll Line"."Employee No.")
                {
                }
                column(Lecturer_EmployeeName; "Lecturer Payroll Line"."Employee Name")
                {
                }
                column(Lecturer_Prog; "Lecturer Payroll Line".Programme)
                {
                }
                column(Lecturer_UnitCode; "Lecturer Payroll Line"."Unit Code")
                {
                }
                column(Lecturer_UnitName; "Lecturer Payroll Line"."Unit Name")
                {
                }
                column(Lecturer_PayrollCode; "Lecturer Payroll Line".Code)
                {
                }
                column(Lecturer_UnitCost; "Lecturer Payroll Line"."Unit Cost")
                {
                }
                column(Lecturer_Qty; "Lecturer Payroll Line".Quantity)
                {
                }
                column(Lecturer_Amnt; "Lecturer Payroll Line".Amount)
                {
                }
                column(Lecturer_Campus; "Lecturer Payroll Line".Campus)
                {
                }
                column(Lecturer_Department; "Lecturer Payroll Line"."Department Code")
                {
                }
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

