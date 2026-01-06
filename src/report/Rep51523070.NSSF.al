

report 51523070 NSSF
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/NSSF.rdlc';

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
            column(DateSpecified_; UPPERCASE(FORMAT(DateSpecified, 0, '<Month Text> <year4>')))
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
            column(ReportCaption_; ReportTitleLbl)
            {
            }
            column(ReportCaption2_; ReportTitleLbl2)
            {
            }
            column(EmpNo_; "Assignment Matrix"."Employee No")
            {
            }
            column(LastName_; Name)
            {
            }
            column(FirstName_; Name)
            {
            }
            column(NHIFNo_; Emp."Social Security No.")
            {
            }
            column(Year_; BeginDate)
            {
            }
            column(IDNo_; IDNo)
            {
            }
            column(Counter_; Counter)
            {
            }
            column(Amnt_; ABS(Amount))
            {
            }
            column(CompPIN_; EmployerNSSFNo)
            {
            }
            column(Address_; Name)
            {
            }
            column(Tel_; Title)
            {
            }
            column(EmpNHIFNo_; EmployerNSSFNo)
            {
            }
            column(NSSFVol_; "NSSF Vol.")
            {
            }
            column(StdAmnt_; ABS("Employer Amount") + ABS(Amount))
            {
            }
            column(TotalAmnt_; ABS("Employer Amount") + ABS(Amount) + ABS("NSSF Vol."))
            {
            }
            column(SumTotal_; SumTotal)
            {
            }

            trigger OnAfterGetRecord()
            begin

                "NSSF Vol." := 0;
                IF Emp.GET("Employee No") THEN BEGIN
                    Name := Emp."First Name" + ' ' + Emp."Last Name";
                    FundNo := Emp.PensionNo;
                    Emp.SETRANGE(Emp."Pay Period Filter", "Assignment Matrix"."Payroll Period");
                END;

                IF "Assignment Matrix".Type = "Assignment Matrix".Type::Deduction THEN BEGIN
                    IF Deduction.GET("Assignment Matrix".Code) THEN
                        IF Deduction.IsStatutoryDeduction = FALSE THEN
                            CurrReport.SKIP;
                    Counter := Counter + 1;
                    //IF Deduction."NSSF Vol."=TRUE THEN
                    //  "NSSF Vol.":=ABS("Assignment Matrix".Amount);

                    Title := Deduction.Description;
                END;

                EmployerTotal := EmployerTotal + ABS("NSSF Vol.");
                EmployeeTotal := EmployeeTotal + ABS("Assignment Matrix".Amount);
                SumTotal := SumTotal + ABS("Assignment Matrix"."Employer Amount") + ABS("Assignment Matrix".Amount);

                IF "HR Details".GET(Emp."No.") THEN
                    IDNo := "HR Details"."ID Number";

                Counter := 1;
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO(Code);
                "Assignment Matrix".SETRANGE("Assignment Matrix".Retirement, TRUE);
                IF CompInfoSetup.GET() THEN
                    EmployerNSSFNo := CompInfoSetup."N.S.S.F No.";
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
        ReportTitleLbl: Label 'NSSF CONTRIBUTIONS';
        ReportTitleLbl2: Label 'NATIONAL HOSPITAL INSURANCE FUND REPORT';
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
        IDNo: Code[20];
        EmployerNSSFNo: Code[10];
        CompInfoSetup: Record "Control Information";
        "HR Details": Record "HR Employee";
        Counter: Integer;
        "NSSF Vol.": Decimal;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

        HRsetup.GET;
        // IF HRsetup."Payroll Rounding Precision" = 0 THEN
        //     ERROR('You must specify the rounding precision under HR setup');

        // IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Nearest THEN
        //     PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '=');

        // IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Up THEN
        //     PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '>');

        // IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Down THEN
        //     PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '<');//TODO
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed, FALSE);
        IF PayPeriod.FIND('-') THEN
            BeginDate := PayPeriod."Starting Date";
    end;
}

