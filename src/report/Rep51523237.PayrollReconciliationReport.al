

report 51523237 "Payroll Reconciliation Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Payroll Reconciliation Report.rdlc';

    dataset
    {
        dataitem("Payroll Header"; "Payroll Header")
        {
            CalcFields = "No of Employees", "Prev. No of Employees";
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Payroll Period";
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
            column(Period; UPPERCASE(FORMAT(Date, 0, '<Month Text> <year4>')))
            {
            }
            column(Payroll_PNo; "Payroll Header"."No.")
            {
            }
            column(Payroll_Date; "Payroll Header".Date)
            {
            }
            column(Payroll_PayrollPeriod; "Payroll Header"."Payroll Period")
            {
            }
            column(Payroll_TotalAmnt; "Payroll Header"."Total Amount")
            {
            }
            column(Payroll_PrevTotalAmnt; "Payroll Header"."Previous Total Amount")
            {
            }
            column(Payroll_Variance; "Payroll Header"."Total Variance")
            {
            }
            column(Payroll_Narration; "Payroll Header".Narration)
            {
            }
            column(Payroll_PreparedBy; PreparedBy)
            {
            }
            column(NoofEmployees_; "No of Employees")
            {
            }
            column(PrevNoofEmployees_; "Prev. No of Employees")
            {
            }
            dataitem("Payroll Line"; "Payroll Line")
            {
                DataItemLink = "Payroll Period" = FIELD("Payroll Period"),
                               "Payroll Code" = FIELD("No.");
                column(RCount_; RCount)
                {
                }
                column(PayrollLine_EmployeeNo; "Payroll Line"."Employee No.")
                {
                }
                column(PayrollLine_EmployeeName; "Payroll Line"."Employee Name")
                {
                }
                column(PayrollLine_PayrollPeriod; "Payroll Line"."Payroll Period")
                {
                }
                column(Payroll_GrossAmnt; "Payroll Line"."Gross Amount")
                {
                }
                column(PayrollLine_PrevGrossPeriod; "Payroll Line"."Previous Payroll Period")
                {
                }
                column(PayrollLine_PrevGrossAmnt; "Payroll Line"."Previous Gross Amount")
                {
                }
                column(PayrollLine_Variance; "Payroll Line".Variance)
                {
                }
                column(PayrollLine_Remarks; "Payroll Line".Remarks)
                {
                }
                column(PayrollLine_Department; "Payroll Line"."Employee Department")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    RCount := RCount + 1;

                    User.RESET;
                    User.SETRANGE("User Name", "Payroll Header"."User ID");
                    IF User.FINDLAST THEN
                        PreparedBy := User."Full Name";
                end;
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

    var
        RCount: Integer;
        PreparedBy: Text;
        User: Record 2000000120;
        PayrollHeader: Record "Payroll Header";
        PayrollLine: Record "51523351";
        NoofEmployees: Integer;
        PrevNoofEmployees: Integer;
}

