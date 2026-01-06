

report 51523068 "Union Contributions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Union Contributions.rdlc';

    dataset
    {
        dataitem("Employee Payroll"; "Employee Payroll")
        {
            RequestFilterFields = "Pay Period Filter", "No.";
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
            column(No_EmployeePayroll; "Employee Payroll"."No.")
            {
            }
            column(Name; "Employee Payroll"."First Name" + ' ' + "Employee Payroll"."Middle Name" + ' ' + "Employee Payroll"."Last Name")
            {
            }
            column(DenomArray1; DenomArray[1, 1])
            {
            }
            column(DenomArray2; DenomArray[1, 2])
            {
            }
            column(AmountArray1; AmountArray[1, 1])
            {
            }
            column(AmountArray2; AmountArray[1, 2])
            {
            }
            column(UnionSalAdvance; UnionSalAdvance)
            {
            }
            column(Total1; Total1)
            {
            }
            column(Total2; Total2)
            {
            }
            column(DeptUnionSalAdvance; DeptUnionSalAdvance)
            {
            }
            column(COUNTER; COUNTER)
            {
            }
            column(Period; UPPERCASE(FORMAT(DateSpecified, 0, '<Month Text> <year4>')))
            {
            }

            trigger OnAfterGetRecord()
            begin

                //COUNTER:=COUNTER+1;
                UnionSalAdvance := 0;
                "Employee Payroll".CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                "Employee Payroll".CALCFIELDS("Total Allowances", "Total Deductions");
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Total Savings");
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Cumm. Basic Pay");

                IF ("Employee Payroll"."Cumm. Basic Pay" = 0) AND (BeginDate <> DateSpecified) THEN
                    CurrReport.SKIP;

                IF ("Employee Payroll"."Basic Pay" = 0) THEN
                    CurrReport.SKIP;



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
                END;


                CompRec.GET;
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
                    "Employee Payroll".SETRANGE("Pay Period Filter", DateSpecified);
                    "Employee Payroll".CALCFIELDS("Employee Payroll"."Cumulative Quarters");
                    "Employee Payroll"."Total Quarters" := "Employee Payroll"."Cumulative Quarters";
                END;

                "Employee Payroll"."Total Quarters" := "Employee Payroll"."Total Quarters";

                TaxableAmount := TaxableAmount + "Employee Payroll"."Total Quarters" + "Employee Payroll"."Tax Deductible Amount";
                CompRec.GET;
                //TODO TaxCode := CompRec."Tax Table";

                //Checking for Pension Limit to allow for tax
                retirecontribution := 0;
                retirecontribution := -"Employee Payroll"."Retirement Contribution";
                /*  IF "Employee Payroll"."Retirement Contribution" > CompRec."Pension Limit Amount" THEN BEGIN
                     ExcessRetirement := retirecontribution - CompRec."Pension Limit Amount";
                     TaxableAmount := TaxableAmount + ExcessRetirement
                 END; *///TODO

                //House Allowance and OtherAllowances
                AssignMatrix.RESET;
                Earn.RESET;
                EarnAmount.RESET;
                OtherAll := 0;
                HouseAllNonpens := 0;
                AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT
                        IF AssignMatrix.Type = AssignMatrix.Type::Payment THEN BEGIN
                            Earn.SETRANGE(Earn.Code, AssignMatrix.Code);
                            IF Earn.FIND('-') THEN BEGIN
                                EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                EarnAmount.SETRANGE(EarnAmount.Code, AssignMatrix.Code);
                                IF EarnAmount.FIND('-') THEN BEGIN
                                    IF Earn."Is HouseAll/NonPensionable" = TRUE THEN BEGIN
                                        HouseAllNonpens := HouseAllNonpens + EarnAmount.Amount;
                                    END;
                                    IF Earn."Is HouseAll/NonPensionable" = FALSE THEN BEGIN
                                        OtherAll := OtherAll + EarnAmount.Amount;
                                    END;
                                END;
                            END;
                        END;
                    UNTIL AssignMatrix.NEXT = 0;
                END;
                //End House Allowances and Other Allowances


                //Union/SalaryAdvance

                UnionSalAdvance := 0;
                ArrayAssMatrix.RESET;
                ArrayDeductions.RESET;

                Index := 0;
                ArrayDeductions.SETRANGE(ArrayDeductions."IsUnion/SalAdvance", TRUE);
                IF ArrayDeductions.FIND('-') THEN BEGIN
                    REPEAT
                        IF ArrayDeductions.Advance = FALSE THEN BEGIN
                            ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Employee No", "Employee Payroll"."No.");
                            ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Payroll Period", DateSpecified);
                            ArrayAssMatrix.SETRANGE(ArrayAssMatrix.Code, ArrayDeductions.Code);
                            IF ArrayAssMatrix.FIND('-') THEN BEGIN
                                Index := Index + 1;
                                DenomArray[1] [Index] := ArrayAssMatrix.Description;
                                AmountArray[1] [Index] := ABS(ArrayAssMatrix.Amount);
                                IF Index = 1 THEN
                                    Total1 := Total1 + ABS(ArrayAssMatrix.Amount);
                                IF Index = 2 THEN
                                    Total2 := Total2 + ABS(ArrayAssMatrix.Amount);

                                UnionSalAdvance := UnionSalAdvance + ABS(ArrayAssMatrix.Amount);
                            END
                            ELSE BEGIN
                                Index := Index + 1;
                                CLEAR(AmountArray[1] [Index]);
                                DenomArray[1] [Index] := ArrayDeductions.Description;
                            END;
                        END;
                    UNTIL ArrayDeductions.NEXT = 0;
                END;

                IF (UnionSalAdvance = 0) THEN
                    CurrReport.SKIP;


                //End Union/Salary

                //END----Checking for pension Limit
                //Less Ownership interest
                TaxableAmount := TaxableAmount - "Employee Payroll"."House Rent";

                //Add Low Interest Benefit
                TaxableAmount := TaxableAmount + "Employee Payroll"."Low Interest Benefits";

                TaxableAmount := TaxableAmount;
                GetTaxBracket(TaxableAmount);
                relief := "Employee Payroll"."Tax Relief Amount";
                IF (FORMAT(DateSpecified, 0, '<month>')) <> '1' THEN BEGIN
                    "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", CALCDATE('-1M', DateSpecified));
                    "Employee Payroll".CALCFIELDS("Employee Payroll".BfMpr);
                    IncomeTax := IncomeTax + relief + "Employee Payroll".BfMpr;
                    "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", DateSpecified);
                END
                ELSE
                    IncomeTax := IncomeTax + "Employee Payroll"."Tax Relief Amount";

                IF IncomeTax > 0 THEN BEGIN
                    CfMpr := IncomeTax;
                    IncomeTax := 0;
                END;




                NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings";
                NetPay := ROUND(NetPay, 1, '>');


                NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings";

                NetPay := ROUND(NetPay, 1, '>');

                TotalTaxable := TotalTaxable + TaxableAmount;
                TotalTax := TotalTax + IncomeTax;
                IF NetPay > 0 THEN
                    TotalNetPay := TotalNetPay + NetPay;
                TotalDeductions := TotalDeductions + "Total Deductions";//+IncomeTax;
                TotalBasicDept := TotalBasicDept + "Employee Payroll"."Basic Pay";
                TotalBasic := TotalBasic + BasicSalary;
                DeptTotBasic := DeptTotBasic + BasicSalary;
                TotalAllowance := TotalAllowance + "Employee Payroll"."Total Allowances";
                TotalTaxDeduct := TotalTaxDeduct + "Employee Payroll"."Tax Deductible Amount";
                TotalTaxDeductDept := TotalTaxDeductDept + "Employee Payroll"."Tax Deductible Amount";
                DeptIncomeTax := DeptIncomeTax + IncomeTax;
                DeptTotalDeductions := DeptTotalDeductions + "Employee Payroll"."Total Deductions";
                DeptNetPay := DeptNetPay + NetPay;
                DeptTaxableIncome := DeptTaxableIncome + TaxableAmount;
                TotalSavings := TotalSavings + "Employee Payroll"."Total Savings";
                //House All and other allowances
                TotHouseAllNonpens := TotHouseAllNonpens + HouseAllNonpens;
                DeptHouseAllNonpens := DeptHouseAllNonpens + HouseAllNonpens;
                TotOtherAll := TotOtherAll + OtherAll;
                DeptOtherAll := DeptOtherAll + OtherAll;
                TotStatutoryDed := TotStatutoryDed + StatutoryDed;
                DeptStatutoryDed := DeptStatutoryDed + StatutoryDed;
                TotCoopLnRepay := TotCoopLnRepay + CoopLnRepay;
                DeptCoopLnRepay := DeptCoopLnRepay + CoopLnRepay;
                TotUnionSalAdvance := TotUnionSalAdvance + UnionSalAdvance;
                DeptUnionSalAdvance := DeptUnionSalAdvance + UnionSalAdvance;
                DeptGrossPay := DeptGrossPay + BasicSalary + "Employee Payroll"."Total Allowances";
                TotGrossPay := TotGrossPay + "Employee Payroll"."Total Allowances";
                DeptLowIntBen := DeptLowIntBen + "Employee Payroll"."Low Interest Benefits";
                TotLowIntBen := TotLowIntBen + "Employee Payroll"."Low Interest Benefits";
                OwnerOccInt := OwnerOccInt + "Employee Payroll"."House Rent";
                TotOwnerOccInt := TotOwnerOccInt + "Employee Payroll"."House Rent";
                TotRelief := TotRelief + ABS(relief);
                DeptRelief := DeptRelief + ABS(relief);
                //UnionSalAdvance
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("No.");
                IF DateSpecified = BeginDate THEN
                    "Employee Payroll".SETRANGE("Employee Payroll".Status, "Employee Payroll".Status::Active);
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
        DateSpecified := "Employee Payroll".GETRANGEMIN("Employee Payroll"."Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN
            PayPeriodText := PayPeriod.Name;
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TaxableAmount: Decimal;
        IncomeTax: Decimal;
        NetPay: Decimal;
        RightBracket: Boolean;
        TotalTaxable: Decimal;
        TotalTax: Decimal;
        TotalNetPay: Decimal;
        TotalDeductions: Decimal;
        TotalBasicDept: Decimal;
        TotalTaxDept: Decimal;
        TotalNetDept: Decimal;
        TotalAllowance: Decimal;
        TotalTaxDeduct: Decimal;
        TotalTaxDeductDept: Decimal;
        DeptIncomeTax: Decimal;
        DeptTotalDeductions: Decimal;
        DeptTax: Decimal;
        DeptNetPay: Decimal;
        DeptTaxableIncome: Decimal;
        PayPeriod: Record "Payroll Period";
        PayPeriodText: Text[30];
        TotalSavings: Decimal;
        DateSpecified: Date;
        BeginDate: Date;
        BasicSalary: Decimal;
        TotalBasic: Decimal;
        DeptTotBasic: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        relief: Decimal;
        CfMpr: Decimal;
        TaxCode: Code[10];
        GrossPay: Decimal;
        TotalBenefits: Decimal;
        RetireCont: Decimal;
        TotalQuarters: Decimal;
        TaxablePay: Decimal;
        EmpRec: Record "Employee Payroll";
        retirecontribution: Decimal;
        PAYE: Decimal;
        COUNTER: Integer;
        OwnershipInterest: Decimal;
        HouseAllNonpens: Decimal;
        TotHouseAllNonpens: Decimal;
        OtherAll: Decimal;
        TotOtherAll: Decimal;
        DeptOtherAll: Decimal;
        DeptHouseAllNonpens: Decimal;
        StatutoryDed: Decimal;
        TotStatutoryDed: Decimal;
        DeptStatutoryDed: Decimal;
        CoopLnRepay: Decimal;
        TotCoopLnRepay: Decimal;
        DeptCoopLnRepay: Decimal;
        AssignMatrix: Record "Assignment Matrix";
        Earn: Record Earnings;
        Deduct: Record Deductions;
        TotGrossPay: Decimal;
        DeptGrossPay: Decimal;
        LowIntBen: Decimal;
        TotLowIntBen: Decimal;
        DeptLowIntBen: Decimal;
        OwnerOccInt: Decimal;
        TotOwnerOccInt: Decimal;
        TotRelief: Decimal;
        DeptRelief: Decimal;
        EarnAmount: Record "Assignment Matrix";
        HELBLoans: Record "Loans transactions";
        HELBLoanAmount: Decimal;
        UnionSalAdvance: Decimal;
        TotUnionSalAdvance: Decimal;
        DeptUnionSalAdvance: Decimal;
        Index: Integer;
        DenomArray: array[3, 11] of Text[50];
        AmountArray: array[3, 11] of Decimal;
        ArrayAssMatrix: Record "Assignment Matrix";
        ArrayDeductions: Record Deductions;
        ShowBranches: Boolean;
        Total1: Decimal;
        Total2: Decimal;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        AmountRemaining: Decimal;
        Endtax: Boolean;
        Tax: Decimal;
        Totaltax: Decimal;
    begin
        /*AmountRemaining:=TaxableAmount;
        AmountRemaining:=AmountRemaining;
        AmountRemaining:=ROUND(AmountRemaining,0.01);
        Endtax:=FALSE;

        TaxTable.SETRANGE("Table Code",TaxCode);

        IF TaxTable.FIND('-') THEN
        BEGIN
          REPEAT
           IF AmountRemaining<=0 THEN
              Endtax:=TRUE
           ELSE
            BEGIN
             IF ROUND((TaxableAmount),0.01)>TaxTable."Upper Limit" THEN
              Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
             ELSE
             BEGIN
              Tax:=AmountRemaining*TaxTable.Percentage/100;
              Totaltax:=Totaltax+Tax;
              Endtax:=TRUE;
             END;
             IF NOT Endtax THEN
             BEGIN
             AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
             Totaltax:=Totaltax+Tax;
             END;
            END;
          UNTIL (TaxTable.NEXT=0) OR Endtax=TRUE;
        END;
        Totaltax:=Totaltax;
        Totaltax:=PayrollRounding(Totaltax);
        IncomeTax:=-Totaltax;
        IF NOT "Employee Payroll"."Pays tax?" THEN
        IncomeTax:=0;*/

        AmountRemaining := TaxableAmount;
        //AmountRemaining:=ROUND(AmountRemaining,0.01,'<');
        Endtax := FALSE;

        TaxTable.SETRANGE("Table Code", TaxCode);

        IF TaxTable.FIND('-') THEN BEGIN
            REPEAT
                IF AmountRemaining <= 0 THEN
                    Endtax := TRUE
                ELSE BEGIN
                    IF TaxableAmount > TaxTable."Upper Limit" THEN
                        Tax := TaxTable."Taxable Amount" * TaxTable.Percentage / 100

                    ELSE BEGIN
                        //Deducted 1 here and got the xact figures just chek incase this may have issues<for NIC>
                        //Only the amount in the last Tax band had issues.
                        Tax := (AmountRemaining - 1) * TaxTable.Percentage / 100;

                        Totaltax := Totaltax + Tax;
                        Endtax := TRUE;
                    END;
                    IF NOT Endtax THEN BEGIN
                        AmountRemaining := AmountRemaining - TaxTable."Taxable Amount";

                        Totaltax := Totaltax + Tax;
                    END;
                END;
            UNTIL (TaxTable.NEXT = 0) OR Endtax = TRUE;
        END;
        Totaltax := Totaltax;
        //TotalTax:=PayrollRounding(TotalTax);
        // TotalTax:=ROUND(TotalTax,0.1,'>') ;
        IncomeTax := -Totaltax;
        IF NOT "Employee Payroll"."Pays tax?" THEN
            IncomeTax := 0;

    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN
            PayPeriodText := PayPeriod.Name;
        BeginDate := PayPeriod."Starting Date";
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

