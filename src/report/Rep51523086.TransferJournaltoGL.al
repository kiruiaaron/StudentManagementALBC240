

report 51523086 "Transfer Journal to GL"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Transfer Journal to GL.rdlc';

    dataset
    {
        dataitem("CBSL Employee Posting Group"; "CBSL Employee Posting Group")
        {
            dataitem("Employee Payroll"; "Employee Payroll")
            {
            }
            dataitem(Earnings; Earnings)
            {
            }
            dataitem(Deductions; Deductions)
            {
            }

            trigger OnAfterGetRecord()
            begin

                TotalncomeTax := 0;
                TotalBasic := 0;
                TotalNetPay := 0;
                Totalgross := 0;
                /* "Employee Posting Group".TESTFIELD("Employee Posting Group"."Salary Account");
                "Employee Posting Group".TESTFIELD("Employee Posting Group"."Income Tax Account");
                "Employee Posting Group".TESTFIELD("Employee Posting Group"."Net Salary Payable");
                "Employee Posting Group".TESTFIELD("Employee Posting Group"."SSF Employer Account"); *///TODO

                LineNumber := LineNumber + 10;
            end;

            trigger OnPreDataItem()
            begin
                LineNumber := LineNumber + 1002;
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
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TaxableAmount: Decimal;
        IncomeTax: Decimal;
        NetPay: Decimal;
        RightBracket: Boolean;
        AmountRemaining: Decimal;
        Company: Record 79;
        Companyz: Code[10];
        "Posting Date": Date;
        BatchName: Text[30];
        DocumentNo: Code[10];
        Description: Text[30];
        Amount: Decimal;
        "G/LAccount": Code[10];
        TotalncomeTax: Decimal;
        GrossPay: Decimal;
        Totalgross: Decimal;
        TotalNetPay: Decimal;
        Payday: Date;
        GenJnline: Record "Gen. Journal Line";
        LineNumber: Integer;
        TotalBasic: Decimal;
        PayrollPeriod: Record "Payroll Period";
        PostingGroup: Record "CBSL Employee Posting Group";
        TaxAccount: Code[10];
        SalariesAcc: Code[10];
        PayablesAcc: Code[10];
        First: Code[10];
        Last: Code[10];
        EmployeeTemp: Record "Employee Payroll" temporary;
        TotalDebits: Decimal;
        TotalCredits: Decimal;
        AssignmentMat: Record "Assignment Matrix";
        JnlTemp: Record 232;
        Found: Boolean;
        TotalSSF: Decimal;
        PeriodStartDate: Date;
        EmpRec: Record "Employee Payroll";
        DateSpecified: Date;
        Payperiodtext: Text[30];
        TransferLoans: Boolean;
        TaxCode: Code[10];
        BasicSalary: Decimal;
        PAYE: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        GetPeriodFilter: Date;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining := TaxableAmount;
        AmountRemaining := AmountRemaining;
        AmountRemaining := PayrollRounding(AmountRemaining);
        EndTax := FALSE;

        TaxTable.SETRANGE("Table Code", TaxCode);

        IF TaxTable.FIND('-') THEN BEGIN
            REPEAT
                IF AmountRemaining <= 0 THEN
                    EndTax := TRUE
                ELSE BEGIN
                    IF (TaxableAmount) > TaxTable."Upper Limit" THEN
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

    procedure GetPayPeriod(var PayPeriods: Record "Payroll Period")
    begin
        PayrollPeriod := PayPeriods;
    end;

    procedure GetCurrentPeriod()
    var
        PayPeriodRec: Record "Payroll Period";
    begin
        PayPeriodRec.SETRANGE(PayPeriodRec.Closed, FALSE);
        IF PayPeriodRec.FIND('-') THEN
            PeriodStartDate := PayPeriodRec."Starting Date";
    end;

    procedure AdjustPostingGr()
    begin
        IF AssignmentMat.FIND('-') THEN BEGIN
            REPEAT
                IF EmpRec.GET(AssignmentMat."Employee No") THEN
                    AssignmentMat."Posting Group Filter" := EmpRec."Posting Group";
                AssignmentMat.MODIFY;
            UNTIL AssignmentMat.NEXT = 0;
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

