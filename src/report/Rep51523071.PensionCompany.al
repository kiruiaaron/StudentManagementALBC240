

report 51523071 "Pension Company"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Pension Company.rdlc';

    dataset
    {
        dataitem("Assignment Matrix"; "Assignment Matrix")
        {
            DataItemTableView = SORTING(Type, Retirement)
                                ORDER(Ascending)
                                WHERE(Retirement = FILTER(true),
                                      Type = CONST(Deduction));
            RequestFilterFields = "Payroll Period", "Code";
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
            column(EmployeeNo_AssignmentMatrix; "Assignment Matrix"."Employee No")
            {
            }
            column(Name; Name)
            {
            }
            column(Amount_AssignmentMatrix; ABS("Assignment Matrix".Amount))
            {
            }
            column(EmployerAmount_AssignmentMatrix; ABS("Assignment Matrix"."Employer Amount"))
            {
            }
            column(Period; UPPERCASE(FORMAT(DateSpecified, 0, '<Month Text> <year4>')))
            {
            }

            trigger OnAfterGetRecord()
            begin

                IF Emp.GET("Employee No") THEN BEGIN
                    Name := Emp."First Name" + ' ' + Emp."Last Name";
                    FundNo := Emp.PensionNo;
                    Emp.SETRANGE(Emp."Pay Period Filter", "Assignment Matrix"."Payroll Period");
                END;

                IF "Assignment Matrix".Type = "Assignment Matrix".Type::Deduction THEN BEGIN
                    IF Deduction.GET("Assignment Matrix".Code) THEN
                        //
                        IF Deduction.IsStatutoryDeduction = TRUE THEN
                            CurrReport.SKIP;
                    //
                    Title := Deduction.Description;
                END;
                EmployerTotal := EmployerTotal + ABS("Assignment Matrix"."Employer Amount");
                //EmployeeTotal:=EmployeeTotal+ABS(Emp."Basic Pay");
                EmployeeTotal := EmployeeTotal + ABS("Assignment Matrix".Amount);
                SumTotal := SumTotal + ABS("Assignment Matrix"."Employer Amount") + ABS("Assignment Matrix".Amount);
            end;

            trigger OnPreDataItem()
            begin


                LastFieldNo := FIELDNO(Code);
                "Assignment Matrix".SETRANGE("Assignment Matrix".Retirement, TRUE);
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

    trigger OnPreReport()
    begin

        GetPayPeriod;
        DateSpecified := "Assignment Matrix".GETRANGEMIN("Assignment Matrix"."Payroll Period");
        IF PayPeriod.GET(DateSpecified) THEN
            PayPeriodText := PayPeriod.Name;

        "Assignment Matrix".SETRANGE("Assignment Matrix".Type, "Assignment Matrix".Type::Deduction);
    end;

    var
        LastFieldNo: Integer;
        Emp: Record "Employee Payroll";
        Name: Text[50];
        Payment: Record Earnings;
        Deduction: Record Deductions;
        TypeFilter: Text[30];
        PayPeriod: Record "Payroll Period";
        PayPeriodText: Text[30];
        Title: Text[30];
        DateSpecified: Date;
        BeginDate: Date;
        EmployerTotal: Decimal;
        EmployeeTotal: Decimal;
        SumTotal: Decimal;
        FundNo: Code[10];

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed, FALSE);
        IF PayPeriod.FIND('-') THEN
            BeginDate := PayPeriod."Starting Date";
    end;
}

