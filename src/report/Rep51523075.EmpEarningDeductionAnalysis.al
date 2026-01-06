

report 51523075 "Emp-Earning/Deduction Analysis"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Emp-EarningDeduction Analysis.rdlc';

    dataset
    {
        dataitem("Employee Payroll"; "Employee Payroll")
        {
            DataItemTableView = SORTING("Department Code")
                                ORDER(Ascending);
            RequestFilterFields = "Department Code";
            column(CompanyName_; COMPANYNAME)
            {
            }
            column(Period_; UPPERCASE(FORMAT(DateSpecified, 0, '<month text> <year4>')))
            {
            }
            column(Desc_; UPPERCASE(Description) + ' ' + 'ANALYSIS FOR' + ' ' + UPPERCASE(FORMAT(DateSpecified, 0, '<month text> <year4>')))
            {
            }
            column(Date_; FORMAT(TODAY, 0, 4))
            {
            }
            column(DCode_; "Employee Payroll"."Department Code")
            {
            }
            column(EmpNo_; "Employee Payroll"."No.")
            {
            }
            column(DimName_; "Employee Payroll"."First Name" + ' ' + "Employee Payroll"."Middle Name" + ' ' + "Employee Payroll"."Last Name")
            {
            }
            column(JobTitle_; "Employee Payroll"."Job Title")
            {
            }
            column(BasicPay_; "Employee Payroll"."Basic Pay")
            {
            }
            column(NetPay_; "Employee Payroll"."Net pay")
            {
            }
            column(Payee_; "Employee Payroll".PAYE)
            {
            }
            dataitem("Assignment Matrix"; "Assignment Matrix")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                RequestFilterFields = "Payroll Period", Type, "Code";
                column(Code_; "Assignment Matrix".Code)
                {
                }
                column(EmpName_; EmployeeName)
                {
                }
                column(AssignDesc_; "Assignment Matrix".Description)
                {
                }
                column(Amnt_; ABS("Assignment Matrix".Amount))
                {
                }
                column(AssignDeptCode_; "Assignment Matrix"."Department Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF EmpRec.GET("Assignment Matrix"."Employee No") THEN
                        EmployeeName := EmpRec."First Name" + ' ' + EmpRec."Middle Name" + ' ' + EmpRec."Last Name";
                    Subtotal := Subtotal + ABS("Assignment Matrix".Amount);
                    Total := Total + ABS("Assignment Matrix".Amount);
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

    trigger OnPreReport()
    begin
        GetPayPeriod;
        Type := "Assignment Matrix".GETFILTER("Assignment Matrix".Type);
        AssMatrixCode := "Assignment Matrix".GETFILTER("Assignment Matrix".Code);
        PayrollDate := "Assignment Matrix".GETFILTER("Assignment Matrix"."Payroll Period");
        EVALUATE(DateSpecified, FORMAT(PayrollDate));
        AssMatrix.SETRANGE(AssMatrix.Code, AssMatrixCode);
        IF AssMatrix.FIND('-') THEN BEGIN
            Description := AssMatrix.Description;
        END;
    end;

    var
        Description: Text[60];
        DateSpecified: Date;
        PayPeriodText: Text[30];
        BeginDate: Date;
        PayPeriod: Record "Payroll Period";
        EmpRec: Record "Employee Payroll";
        EmployeeName: Text[60];
        Subtotal: Decimal;
        Total: Decimal;
        AssMatrixCode: Code[10];
        Type: Text[30];
        AssMatrix: Record "Assignment Matrix";
        PayrollDate: Text[30];
        DimDesc: Record "Dimension Value";
        Dept: Text[60];

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN
            PayPeriodText := PayPeriod.Name;
        BeginDate := PayPeriod."Starting Date";
    end;

    procedure GetTaxPayment()
    begin
    end;
}

