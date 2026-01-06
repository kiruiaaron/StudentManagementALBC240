

report 51523107 "Statutory and Welf Deductions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Statutory and Welf Deductions.rdlc';

    dataset
    {
        dataitem("Employee Payroll"; "Employee Payroll")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "Pay Period Filter", "No.", "Department Code", "Project Code", "Section/Location";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(COMPANYNAME_Control1102755015; COMPANYNAME)
            {
            }
            column(COMPANYNAME_Control1102756027; COMPANYNAME)
            {
            }
            column(COMPANYNAME_Control1102756028; COMPANYNAME)
            {
            }
            column(PayrollSummary; 'COMPANY PAYROLL SUMMARY')
            {
            }
            column(Name; "Employee Payroll"."First Name" + ' ' + "Employee Payroll"."Middle Name" + ' ' + "Employee Payroll"."Last Name")
            {
            }
            column(PIN_EmployeePayroll; "Employee Payroll"."P.I.N")
            {
            }
            column(No_EmployeePayroll; "Employee Payroll"."No.")
            {
            }
            column(IncomeTax; ABS(IncomeTax))
            {
            }
            column(DenomArray1; DenomArray[1, 1])
            {
            }
            column(DenomArray2; DenomArray[1, 2])
            {
            }
            column(DenomArray3; DenomArray[1, 3])
            {
            }
            column(AmountArray1; AmountArray[1, 1])
            {
            }
            column(AmountArray2; AmountArray[1, 2])
            {
            }
            column(AmountArray3; AmountArray[1, 3])
            {
            }
            column(Totals; Totals)
            {
            }

            trigger OnAfterGetRecord()
            begin


                CfMpr := 0;
                RecordNo := RecordNo + 1;


                IF ("Employee Payroll"."Cumm. Basic Pay" = 0) AND (BeginDate <> DateSpecified) THEN BEGIN
                    "Employee Payroll".SETRANGE("Pay Period Filter", DateSpecified);
                    "Employee Payroll".CALCFIELDS("Cumm. Basic Pay");
                END;
                IF EmpBank.GET("Employee's Bank", "Bank Branch") THEN
                    BankName := EmpBank.Name;

                "Employee Payroll".CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Total Allowances", "Employee Payroll"."Total Deductions");
                "Employee Payroll".CALCFIELDS("Benefits-Non Cash", "Total Savings", "Retirement Contribution");
                IF BeginDate = DateSpecified THEN
                    BasicSalary := "Employee Payroll"."Basic Pay"
                ELSE
                    BasicSalary := "Employee Payroll"."Cumm. Basic Pay";
                TaxableAmount := BasicSalary + "Employee Payroll"."Taxable Allowance";
                IF "Employee Payroll"."Housed by Employer" THEN BEGIN
                    CASE Housing OF
                        Housing::Ordinary:
                            "Employee Payroll"."Total Quarters" := 0.15 * TaxableAmount;
                        Housing::Directors:
                            "Employee Payroll"."Total Quarters" := 0.15 * TaxableAmount;
                        Housing::Agricultural:
                            "Employee Payroll"."Total Quarters" := 0.1 * TaxableAmount;
                    END;
                    "Employee Payroll"."Total Quarters" := PayrollRounding("Employee Payroll"."Total Quarters");
                END;
                RightBracket := FALSE;
                CompRec.GET;
                //TODO TaxCode := CompRec."Tax Table";
                //TODO HseLimit := CompRec."Housing Earned Limit";
                IF ((TaxableAmount > HseLimit) AND ("Employee Payroll"."Total Quarters" > 0)) THEN BEGIN
                    IF "Employee Payroll"."Employer Rent" THEN
                        IF "Employee Payroll"."House Rent" > "Employee Payroll"."Total Quarters" THEN
                            "Employee Payroll"."Total Quarters" := "Employee Payroll"."House Rent"
                        ELSE
                            "Employee Payroll"."Total Quarters" := "Employee Payroll"."Total Quarters"
                    ELSE
                        "Employee Payroll"."Total Quarters" := "Employee Payroll"."Total Quarters" - "Employee Payroll"."House Rent";
                END;

                IF (BeginDate <> DateSpecified) THEN BEGIN
                    "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", DateSpecified);
                    "Employee Payroll".CALCFIELDS("Cumulative Quarters");
                    "Employee Payroll"."Total Quarters" := "Employee Payroll"."Cumulative Quarters";
                END;
                "Employee Payroll"."Total Quarters" := PayrollRounding("Employee Payroll"."Total Quarters");
                TaxableAmount := TaxableAmount + "Employee Payroll"."Total Quarters" + "Employee Payroll"."Tax Deductible Amount";
                CompRec.GET;

                //Checking for Pension Limit to allow for tax
                retirecontribution := 0;
                retirecontribution := -"Employee Payroll"."Retirement Contribution";
                /* IF "Employee Payroll"."Retirement Contribution" > CompRec."Pension Limit Amount" THEN BEGIN
                    ExcessRetirement := retirecontribution - CompRec."Pension Limit Amount";
                    TaxableAmount := TaxableAmount + ExcessRetirement
                END; *///TODO

                //END----Checking for pension Limit


                //---------->Get Other Welfare and Deductions using an array

                ArrayAssMatrix.RESET;
                ArrayDeductions.RESET;
                Totals := 0;
                Index := 0;
                ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Employee No", "Employee Payroll"."No.");
                IF ArrayAssMatrix.FIND('-') THEN BEGIN
                    REPEAT
                        ArrayDeductions.SETRANGE(ArrayDeductions.Code, ArrayAssMatrix.Code);
                        IF ArrayDeductions.FIND('-') THEN BEGIN
                            IF ArrayDeductions.IsStatutoryDeduction = TRUE THEN BEGIN
                                Index := Index + 1;
                                //MESSAGE(FORMAT(Index));
                                DenomArray[1] [Index] := ArrayAssMatrix.Description;
                                AmountArray[1] [Index] := ABS(ArrayAssMatrix.Amount);
                                Totals := Totals + ABS(ArrayAssMatrix.Amount);
                            END
                        END
                    UNTIL ArrayAssMatrix.NEXT = 0;
                END;

                //---------->End Get Other Welfare and Deductions using an array

                TaxableAmount := PayrollRounding(TaxableAmount);
                TotalTaxable := TotalTaxable + (TaxableAmount / 20);
                TotalTaxable := PayrollRounding(TotalTaxable);
                GetTaxBracket(TaxableAmount);

                relief := "Employee Payroll"."Tax Relief Amount";

                IF (FORMAT(DateSpecified, 0, '<month>')) <> '1' THEN BEGIN
                    "Employee Payroll".SETRANGE("Pay Period Filter", CALCDATE('-1M', DateSpecified));
                    "Employee Payroll".CALCFIELDS(BfMpr);
                    IncomeTax := IncomeTax + relief + "Employee Payroll".BfMpr;
                    "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", DateSpecified);
                END
                ELSE
                    IncomeTax := IncomeTax + "Employee Payroll"."Tax Relief Amount";
                IF IncomeTax > 0 THEN BEGIN
                    CfMpr := IncomeTax;
                    IncomeTax := 0;
                END;
                Totals := Totals + ABS(IncomeTax);
                IF IncomeTax = 0 THEN BEGIN
                    RecordNo := RecordNo - 1;
                    CurrReport.SKIP
                END;
                TotalPaye := TotalPaye + IncomeTax;
            end;

            trigger OnPreDataItem()
            begin

                Company.GET;
                CoName := Company.Name;
                IF BeginDate = DateSpecified THEN
                    "Employee Payroll".SETRANGE(Status, "Employee Payroll".Status::Active);
                NoOfRecords := COUNT;
                DeptFilter := '';
                ProjFilter := '';
                SecLocFilter := '';
                NoFilter := '';
                IF "Employee Payroll".GETFILTER("Department Code") <> '' THEN
                    DeptFilter := 'Dept ' + "Employee Payroll".GETFILTER("Department Code");
                IF "Employee Payroll".GETFILTER("No.") <> '' THEN
                    NoFilter := 'No ' + "Employee Payroll".GETFILTER("No.");
                IF "Employee Payroll".GETFILTER("Project Code") <> '' THEN
                    ProjFilter := 'Proj ' + "Employee Payroll".GETFILTER("Project Code");
                IF "Employee Payroll".GETFILTER("Section/Location") <> '' THEN
                    SecLocFilter := 'Sec/Loc ' + "Employee Payroll".GETFILTER("Section/Location");

                SortBy := NoFilter + DeptFilter + ProjFilter + SecLocFilter;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
            }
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
        PayPeriodtext := "Employee Payroll".GETFILTER("Pay Period Filter");
        IF PayPeriodtext = '' THEN
            ERROR('Pay period must be specified for this report');
        DateSpecified := "Employee Payroll".GETRANGEMIN("Pay Period Filter");
        HoldDate := "Employee Payroll".GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN
            PayPeriodtext := PayPeriod.Name;
        Year := DATE2DMY(HoldDate, 3);
        PayPeriodtext := PayPeriodtext + '-' + FORMAT(Year);
        EndDate := CALCDATE('1M', DateSpecified - 1);
    end;

    var
        TotalFor: Label 'Total for ';
        GroupOrder: Label '3';
        Addr: array[10, 30] of Text[250];
        NoOfRecords: Integer;
        RecordNo: Integer;
        NoOfColumns: Integer;
        ColumnNo: Integer;
        i: Integer;
        Transactions: Record "Assignment Matrix";
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        PayPeriod: Record "Payroll Period";
        PayPeriodtext: Text[30];
        BeginDate: Date;
        DateSpecified: Date;
        EndDate: Date;
        EmpBank: Record "Employee Bank Account";
        BankName: Text[30];
        BasicSalary: Decimal;
        TaxableAmt: Decimal;
        RightBracket: Boolean;
        NetPay: Decimal;
        PayPeriodRec: Record "Payroll Period";
        PayDeduct: Record "Assignment Matrix";
        EmpRec: Record "Employee Payroll";
        EmpNo: Code[10];
        TaxableAmount: Decimal;
        PAYE: Decimal;
        ArrEarnings: array[10, 50] of Text[250];
        ArrDeductions: array[10, 50] of Text[250];
        Index: Integer;
        Index1: Integer;
        j: Integer;
        ArrEarningsAmt: array[10, 50] of Text[250];
        ArrDeductionsAmt: array[10, 50] of Text[250];
        Year: Integer;
        EmpArray: array[10, 15] of Decimal;
        HoldDate: Date;
        DenomArray: array[3, 50000] of Text[50];
        NoOfUnitsArray: array[3, 11] of Integer;
        AmountArray: array[3, 50000] of Decimal;
        PayModeArray: array[3] of Text[30];
        HoursArray: array[10, 50] of Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        Company: Record "Control Information";
        CoName: Text[30];
        TotalTaxable: Decimal;
        TotalPaye: Decimal;
        TaxCode: Code[10];
        SortBy: Text[30];
        NoFilter: Text[40];
        DeptFilter: Text[30];
        ProjFilter: Text[30];
        SecLocFilter: Text[30];
        GrossPay: Decimal;
        RetireCont: Decimal;
        retirecontribution: Decimal;
        TotalBenefits: Decimal;
        TaxablePay: Decimal;
        TotalQuarters: Decimal;
        DedIndex: Integer;
        DedDescArray: Text[30];
        DedAmtArray: Decimal;
        ArrayAssMatrix: Record "Assignment Matrix";
        ArrayDeductions: Record Deductions;
        DedDesIndex: Integer;
        Totals: Decimal;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining := TaxableAmount;
        AmountRemaining := ROUND(AmountRemaining, 0.01);
        EndTax := FALSE;

        TaxTable.SETRANGE("Table Code", TaxCode);

        IF TaxTable.FIND('-') THEN BEGIN
            REPEAT
                IF AmountRemaining <= 0 THEN
                    EndTax := TRUE
                ELSE BEGIN
                    IF ROUND((TaxableAmount), 0.01) > TaxTable."Upper Limit" THEN
                        Tax := TaxTable."Taxable Amount" * TaxTable.Percentage / 100
                    ELSE BEGIN
                        Tax := AmountRemaining * TaxTable.Percentage / 100;
                        TotalTax := TotalTax + Tax;
                        EndTax := TRUE;
                    END;
                    IF NOT EndTax THEN BEGIN
                        AmountRemaining := AmountRemaining - TaxTable."Taxable Amount";
                        TotalTax := TotalTax + Tax;
                    END;
                END;
            UNTIL (TaxTable.NEXT = 0) OR EndTax = TRUE;
        END;
        TotalTax := TotalTax;
        TotalTax := PayrollRounding(TotalTax);
        IncomeTax := -TotalTax;
        IF NOT "Employee Payroll"."Pays tax?" THEN
            IncomeTax := 0;
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN BEGIN
            PayPeriodtext := PayPeriod.Name;
            BeginDate := PayPeriod."Starting Date";
        END;
    end;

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

