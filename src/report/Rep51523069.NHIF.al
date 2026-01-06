

report 51523069 NHIF
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/NHIF.rdlc';

    dataset
    {
        dataitem("Assignment Matrix"; "Assignment Matrix")
        {
            DataItemTableView = SORTING("Employee No", Type, Code, "Payroll Period")
                                ORDER(Ascending)
                                WHERE(Type = CONST(Deduction));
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
            column(LastName_; LastName)
            {
            }
            column(FirstName_; FirstName)
            {
            }
            column(NHIFNo_; NhifNo)
            {
            }
            column(Year_; YEAR)
            {
            }
            column(IDNo_; Id)
            {
            }
            column(Counter_; Counter)
            {
            }
            column(Amnt_; ABS(Amount))
            {
            }
            column(CompPIN_; CompPINNo)
            {
            }
            column(Address_; Address)
            {
            }
            column(Tel_; Tel)
            {
            }
            column(EmpNHIFNo_; EmployerNHIFNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Deductions.SETRANGE(Deductions.Code, "Assignment Matrix".Code);
                Deductions.SETRANGE(Deductions.IsStatutoryDeduction, TRUE);
                Deductions.SETRANGE(Deductions."Pension Scheme", FALSE);
                IF Deductions.FIND('-') THEN BEGIN
                    IF Deductions."Deduction Table" = '' THEN
                        CurrReport.SKIP;
                    IF Emp.GET("Employee No") THEN BEGIN
                        NhifNo := Emp."N.H.I.F No";
                        FirstName := Emp."First Name";
                        LastName := Emp."Last Name";
                        TotalAmount := TotalAmount + ABS(Amount);
                        IF "HR Details".GET(Emp."No.") THEN
                            Id := "HR Details"."ID Number";
                        DOB := "HR Details"."Date Of Birth";
                        IF DOB <> 0D THEN
                            YEAR := DATE2DMY(DOB, 3);
                        Counter := Counter + 1;
                    END
                    ELSE
                        CurrReport.SKIP;
                END
                ELSE
                    CurrReport.SKIP;

                Counter := 1;
            end;

            trigger OnPreDataItem()
            begin

                DateSpecified := "Assignment Matrix".GETRANGEMIN("Payroll Period");
                IF CompInfoSetup.GET() THEN
                    EmployerNHIFNo := CompInfoSetup."N.H.I.F No";
                CompPINNo := CompInfoSetup."Company P.I.N";
                Address := CompInfoSetup.Address;
                Tel := CompInfoSetup."Phone No.";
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
        DateSpecified: Date;
        NhifNo: Code[20];
        Emp: Record "Employee Payroll";
        Id: Code[20];
        FirstName: Text[30];
        LastName: Text[30];
        TotalAmount: Decimal;
        "Count": Integer;
        Deductions: Record Deductions;
        EmployerNHIFNo: Code[20];
        DOB: Date;
        CompInfoSetup: Record "Control Information";
        "HR Details": Record "HR Employee";
        CompPINNo: Code[20];
        YEAR: Integer;
        Address: Text[90];
        Tel: Text[30];
        Counter: Integer;
        ReportTitleLbl: Label 'MONTHLY PAYROLL(BY-PRODUCT) RETURNS TO NHIF';
        ReportTitleLbl2: Label 'NATIONAL HOSPITAL INSURANCE FUND REPORT';

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

        HRsetup.GET;
        /* IF HRsetup."Payroll Rounding Precision" = 0 THEN
            ERROR('You must specify the rounding precision under HR setup');

        IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Nearest THEN
            PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '=');

        IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Up THEN
            PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '>');

        IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Down THEN
            PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '<'); *///TODO
    end;
}

