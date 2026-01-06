

report 51523229 "NSSF_New"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/NSSF_New.rdlc';

    dataset
    {
        dataitem("Employee Payroll"; "Employee Payroll")
        {
            DataItemTableView = WHERE("HR Status" = FILTER(Normal));
            RequestFilterFields = "Pay Period Filter";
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
            column(EmpNo_; "No.")
            {
            }
            column(LastName_; LastName)
            {
            }
            column(FirstName_; FirstName)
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
            column(CompPIN_; EmployerNSSFNo)
            {
            }
            column(Address_; LastName)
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
            column(SumTotal_; SumTotal)
            {
            }
            column(KRAPIN_; KRAPIN)
            {
            }
            column(GrossPay_; GrossPay)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //JKN Feb 13th 2023 JKN NHIF Relief
                Ded.RESET;
                Ded.SETFILTER(Code, '896|897');
                IF Ded.FIND('-') THEN BEGIN
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    AssignMatrix.SETRANGE(Type, AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(Code, Ded.Code);
                    IF NOT AssignMatrix.FIND('-') THEN
                        CurrReport.SKIP;
                END;
                //***********************************************************

                "NSSF Vol." := 0;
                IF Emp.GET("No.") THEN BEGIN
                    LastName := Emp."Last Name";
                    FirstName := Emp."First Name";

                    FundNo := Emp.PensionNo;
                    KRAPIN := Emp."P.I.N";

                    Emp.SETRANGE(Emp."Pay Period Filter", DateSpecified);
                    Emp.CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                    GrossPay := Emp."Basic Pay" + Emp."Taxable Allowance";
                END;


                IF "HR Details".GET(Emp."No.") THEN
                    IDNo := "HR Details"."ID Number";

                Counter := 1;
            end;

            trigger OnPreDataItem()
            begin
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

    trigger OnPreReport()
    begin
        DateSpecified := "Employee Payroll".GETRANGEMIN("Pay Period Filter");
    end;

    var
        ReportTitleLbl: Label 'NSSF CONTRIBUTIONS';
        ReportTitleLbl2: Label 'NATIONAL HOSPITAL INSURANCE FUND REPORT';
        LastFieldNo: Integer;
        Emp: Record "Employee Payroll";
        LastName: Text[50];
        FirstName: Text;
        Payment: Record Earnings;
        Deduction: Record Deductions;
        Ded: Record Deductions;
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
        KRAPIN: Code[20];
        GrossPay: Decimal;
        AssignMatrix: Record "Assignment Matrix";

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

        HRsetup.GET;
        /*  IF HRsetup."Payroll Rounding Precision"=0 THEN
            ERROR('You must specify the rounding precision under HR setup');

       IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Nearest THEN
         PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'=');

       IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Up THEN
         PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'>');

       IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Down THEN
         PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'<'); *///TODO
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed, FALSE);
        IF PayPeriod.FIND('-') THEN
            BeginDate := PayPeriod."Starting Date";
    end;
}

