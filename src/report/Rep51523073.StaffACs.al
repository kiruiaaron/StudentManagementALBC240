

report 51523073 "Staff A/C's"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Staff AC .rdlc';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = SORTING(Code, "Global Dimension No.")
                                ORDER(Ascending)
                                WHERE("Global Dimension No." = CONST(3));
            PrintOnlyIfDetail = true;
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
            column(Name_DimensionValue; "Dimension Value".Name)
            {
            }
            column(Period; UPPERCASE(FORMAT(DateSpecified, 0, '<Month Text> <year4>')))
            {
            }
            dataitem(EmpRecNew; "Employee Payroll")
            {
                DataItemLink = "Department Code" = FIELD(Code);
                RequestFilterFields = "Pay Period Filter", "No.", "Department Code";
                column(No_EmpRecNew; EmpRecNew."No.")
                {
                }
                column(Name; EmpRecNew."First Name" + ' ' + EmpRecNew."Middle Name" + ' ' + EmpRecNew."Last Name")
                {
                }
                column(BankAccountNumber_EmpRecNew; EmpRecNew."Bank Account Number")
                {
                }
                column(Counter; COUNTER)
                {
                }
                column(EmployeesBank_EmpRecNew; EmpRecNew."Employee's Bank")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    TerminalDues := 0;
                    //COUNTER:=COUNTER+1;
                    "Employee Payroll".RESET;
                    "Employee Payroll".COPY(EmpRecNew);
                    "Employee Payroll".CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                    "Employee Payroll".CALCFIELDS("Total Allowances", "Total Deductions");
                    "Employee Payroll".CALCFIELDS("Employee Payroll"."Total Savings");
                    "Employee Payroll".CALCFIELDS("Employee Payroll"."Cumm. Basic Pay");

                    //
                    EmpRecNew.CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                    EmpRecNew.CALCFIELDS("Total Allowances", "Total Deductions");
                    EmpRecNew.CALCFIELDS("Total Savings");
                    EmpRecNew.CALCFIELDS("Cumm. Basic Pay");


                    //IF ("Employee Payroll"."Cumm. Basic Pay"=0) AND (BeginDate<>DateSpecified) THEN --skip if only no taxable amt
                    //   CurrReport.SKIP;


                    IF BeginDate = DateSpecified THEN
                        BasicSalary := "Employee Payroll"."Basic Pay"
                    ELSE
                        BasicSalary := "Employee Payroll"."Cumm. Basic Pay";


                    //Do not change basic salary to zero used for 707 filter also directors
                    IF "Employee Payroll"."Taxable Allowance" <= 1 THEN BEGIN
                        IF EmpRecNew."Department Code" <> 'Z' THEN
                            BasicSalary := 0;
                    END;
                    //Set here for cases with Terminal dues to set Basic pay to 0
                    // Terminal dues calculation
                    TerminalDues := 0;
                    Earn.RESET;
                    Earn.SETRANGE(Code, '009');
                    Earn.SETRANGE("Pay Period Filter", DateSpecified);
                    Earn.SETRANGE("Employee Filter", EmpRecNew."No.");
                    IF Earn.FIND('-') THEN
                        Earn.CALCFIELDS(Earn."Total Amount");
                    TerminalDues := Earn."Total Amount";

                    IF TerminalDues > 0 THEN BEGIN
                        BasicSalary := 0;
                    END;

                    TaxableAmount := BasicSalary + "Employee Payroll"."Taxable Allowance";

                    IF (TaxableAmount = 0) THEN
                        CurrReport.SKIP;

                    COUNTER := COUNTER + 1;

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


                    //end retire contribution for below here

                    //Checking for Pension Limit to allow for tax
                    "Employee Payroll".CALCFIELDS("Employee Payroll"."Retirement Contribution");
                    retirecontribution := 0;
                    retirecontribution := -"Employee Payroll"."Retirement Contribution";


                    // IF "Employee Payroll"."Retirement Contribution" > CompRec."Pension Limit Amount" THEN

                    /*  IF retirecontribution > CompRec."Pension Limit Amount" THEN BEGIN
                         ExcessRetirement := retirecontribution - CompRec."Pension Limit Amount";
                         TaxableAmount := TaxableAmount + ExcessRetirement;
                     END; *///TODO


                    //Contr benefits
                    AssignMatrix.RESET;
                    Deduct.RESET;
                    EmpContrBenefit := 0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement, TRUE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                            Deduct.SETRANGE(Deduct.IsStatutoryDeduction, FALSE);
                            IF Deduct.FIND('-') THEN BEGIN
                                EmpContrBenefit := EmpContrBenefit + ABS(AssignMatrix.Amount);
                            END;
                        UNTIL AssignMatrix.NEXT = 0;
                    END;
                    EmpContrBenefit1 := 0;
                    EmpContrBenefit1 := EmpContrBenefit;
                    //End Contr benefits

                    //for Statutory  Emp.Contribution
                    NSSFDeduction := ABS("Employee Payroll"."Tax Deductible Amount") - ABS(EmpContrBenefit);
                    //

                    // added to take care of pension limit

                    /* IF (ABS(EmpContrBenefit1) + ABS(NSSFDeduction)) > CompRec."Pension Limit Amount" THEN BEGIN
                        EmpContrBenefit1 := CompRec."Pension Limit Amount";
                        NSSFDeduction := 0;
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
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", DateSpecified);
                                    EarnAmount.SETRANGE(EarnAmount.Code, AssignMatrix.Code);
                                    IF EarnAmount.FIND('-') THEN BEGIN
                                        IF Earn."Is HouseAll/NonPensionable" = TRUE THEN BEGIN
                                            HouseAllNonpens := HouseAllNonpens + EarnAmount.Amount;
                                        END;
                                        IF Earn."Is HouseAll/NonPensionable" = FALSE THEN BEGIN
                                            IF Earn.Arrear = FALSE THEN BEGIN
                                                IF Earn."Non-Cash Benefit" = FALSE THEN BEGIN
                                                    OtherAll := OtherAll + EarnAmount.Amount;
                                                END;
                                            END;
                                        END;
                                    END;
                                END;
                            END;
                        UNTIL AssignMatrix.NEXT = 0;
                    END;

                    //Round Other allowances
                    //Changes from here
                    EVALUATE(AmountText, FORMAT(OtherAll));
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));

                    DecimalAMT := DecimalAMT;
                    IF DecimalAMT >= 5 THEN BEGIN
                        OtherAll := ROUND(OtherAll, 1, '>');
                    END;
                    IF DecimalAMT < 5 THEN BEGIN
                        OtherAll := ROUND(OtherAll, 1, '<');
                    END;
                    //End of changes


                    //

                    //End House Allowances and Other Allowances

                    // Terminal dues calculation
                    Earn.RESET;
                    Earn.SETRANGE(Code, '009');
                    Earn.SETRANGE("Pay Period Filter", DateSpecified);
                    Earn.SETRANGE("Employee Filter", EmpRecNew."No.");
                    IF Earn.FIND('-') THEN
                        Earn.CALCFIELDS(Earn."Total Amount");
                    TerminalDues := Earn."Total Amount";
                    IF TerminalDues > 0 THEN
                        OtherAll := OtherAll - TerminalDues;
                    //  End terminal dues

                    //Cooperative &Loan Repay
                    AssignMatrix.RESET;
                    Deduct.RESET;
                    EarnAmount.RESET;
                    CoopLnRepay := 0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Deduction THEN BEGIN
                                Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                                IF Deduct.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", DateSpecified);
                                    EarnAmount.SETRANGE(EarnAmount.Code, AssignMatrix.Code);
                                    IF EarnAmount.FIND('-') THEN BEGIN
                                        IF Deduct."IsCoop/LnRep" = TRUE THEN BEGIN
                                            CoopLnRepay := CoopLnRepay + ABS(EarnAmount.Amount);

                                        END;
                                    END;
                                END;
                            END;
                        UNTIL AssignMatrix.NEXT = 0;
                    END;
                    //Get HELB Loans
                    HELBLoanAmount := 0;
                    HELBLoans.RESET;
                    HELBLoans.SETRANGE(HELBLoans."HELB LOAN", TRUE);
                    HELBLoans.SETRANGE(HELBLoans.Employee, "Employee Payroll"."No.");

                    IF HELBLoans.FIND('-') THEN BEGIN
                        AssignMatrix.RESET;
                        AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                        AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                        AssignMatrix.SETRANGE(AssignMatrix.Code, HELBLoans.Code);
                        IF AssignMatrix.FIND('-') THEN
                            HELBLoanAmount := ABS(AssignMatrix.Amount);
                    END;

                    //End HELB

                    CoopLnRepay := CoopLnRepay + HELBLoanAmount;

                    //End Cooperative& Loan Repay

                    //Union/SalaryAdvance
                    AssignMatrix.RESET;
                    Deduct.RESET;
                    EarnAmount.RESET;
                    UnionSalAdvance := 0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Deduction THEN BEGIN
                                Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                                IF Deduct.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", DateSpecified);
                                    EarnAmount.SETRANGE(EarnAmount.Code, AssignMatrix.Code);
                                    IF EarnAmount.FIND('-') THEN BEGIN
                                        IF Deduct."IsUnion/SalAdvance" = TRUE THEN BEGIN
                                            UnionSalAdvance := UnionSalAdvance + ABS(EarnAmount.Amount);

                                        END;
                                    END;
                                END;
                            END;
                        UNTIL AssignMatrix.NEXT = 0;
                    END;

                    //End Union/Salary

                    //Bonus Arrears
                    AssignMatrix.RESET;
                    Earn.RESET;
                    EarnAmount.RESET;
                    BonusArrears := 0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Payment THEN BEGIN
                                Earn.SETRANGE(Earn.Code, AssignMatrix.Code);
                                IF Earn.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", DateSpecified);
                                    EarnAmount.SETRANGE(EarnAmount.Code, AssignMatrix.Code);
                                    IF EarnAmount.FIND('-') THEN BEGIN
                                        IF Earn.Arrear = TRUE THEN BEGIN
                                            BonusArrears := BonusArrears + ABS(EarnAmount.Amount);

                                        END;
                                    END;
                                END;
                            END;
                        UNTIL AssignMatrix.NEXT = 0;
                    END;


                    //End Bonus Arrears
                    //END----Checking for pension Limit
                    //Less Ownership interest ---House
                    //Add Low Interest Benefit
                    IF BeginDate = DateSpecified THEN BEGIN
                        //TaxableAmount:=TaxableAmount-"Employee Payroll"."House Rent";
                        //TaxableAmount:=TaxableAmount+"Employee Payroll"."Low Interest Benefits";
                        OwnOcc := "Employee Payroll"."House Rent";
                        LowInt := "Employee Payroll"."Low Interest Benefits";
                    END ELSE BEGIN
                        //Get Details from Employee Ledger
                        EmployeeLedger.RESET;
                        EmployeeLedger.SETRANGE(EmployeeLedger.Employee, "Employee Payroll"."No.");
                        EmployeeLedger.SETRANGE(EmployeeLedger."Payroll Period", DateSpecified);
                        IF EmployeeLedger.FIND('-') THEN BEGIN
                            //TaxableAmount:=TaxableAmount+EmployeeLedger."Low Interest Benefits";
                            //TaxableAmount:=TaxableAmount-EmployeeLedger."Owner Occupier";
                            OwnOcc := EmployeeLedger."Owner Occupier";
                            LowInt := EmployeeLedger."Low Interest Benefits";

                        END;
                    END;

                    IF ("Employee Payroll"."Cumm. Basic Pay" = 0) AND (BeginDate <> DateSpecified) THEN BEGIN
                        IF TaxableAmount <= 0 THEN
                            CurrReport.SKIP;
                    END;

                    TaxableAmount := TaxableAmount;
                    //GetTaxBracket(TaxableAmount);

                    //New Tax calculation
                    IncomeTax := 0;
                    TaxablePayNew := 0;
                    InsuranceReliefNew := 0;
                    TaxChargedNew := 0;
                    finalTax := 0;
                    IncomeTax := PayrollCodeunit.CalculateTaxableAmount("Employee Payroll", "Employee Payroll"."No.", DateSpecified,
                    NewRelief, TaxablePayNew, InsuranceReliefNew, TaxChargedNew, finalTax);
                    /*
                    TaxablePayNew is Equivalent to taxableamount
                    insuranceRelief is Equivalent to insuranceRelief
                    Newrelief is Equivalent to relief
                    Taxchargednew is Equivalent to GrossTax...
                    finaltax is Equivalent to incometax
                    */
                    TaxableAmount := TaxablePayNew;
                    relief := "Employee Payroll"."Tax Relief Amount";

                    IF (FORMAT(DateSpecified, 0, '<month>')) <> '1' THEN BEGIN
                        "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", CALCDATE('-1M', DateSpecified));
                        "Employee Payroll".CALCFIELDS("Employee Payroll".BfMpr);
                        relief := NewRelief + InsuranceReliefNew; //Added Kimanthi  ---cater for insurance tax releif
                        IncomeTax := IncomeTax + relief;//+"Employee Payroll".BfMpr; ---Deducting twice--BfMpr assigned Releif Kimanthi
                        "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", DateSpecified);
                    END
                    ELSE
                        IncomeTax := finalTax;

                    IF IncomeTax > 0 THEN BEGIN
                        CfMpr := IncomeTax;
                        IncomeTax := 0;
                    END;
                    // new modification



                    relief := NewRelief + InsuranceReliefNew; // new modification
                    //Statutory Deductions
                    AssignMatrix.RESET;
                    Deduct.RESET;
                    EarnAmount.RESET;
                    StatutoryDed := 0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Deduction THEN BEGIN
                                Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                                IF Deduct.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", DateSpecified);
                                    EarnAmount.SETRANGE(EarnAmount.Code, AssignMatrix.Code);
                                    IF EarnAmount.FIND('-') THEN BEGIN
                                        IF Deduct.IsStatutoryDeduction = TRUE THEN BEGIN
                                            StatutoryDed := StatutoryDed + ABS(EarnAmount.Amount);

                                        END;
                                    END;
                                END;
                            END;
                        UNTIL AssignMatrix.NEXT = 0;
                    END;

                    StatutoryDed := StatutoryDed + ABS(IncomeTax);

                    //End Statutory Deductions

                    //Rounded cents b/f
                    RoundedAmt := 0;
                    DeductRounded := 0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    AssignMatrix.SETRANGE(AssignMatrix.Rounding, TRUE);
                    IF AssignMatrix.FIND('-') THEN
                        RoundedAmt := AssignMatrix.Amount;
                    IF RoundedAmt < 0 THEN BEGIN
                        DeductRounded := ABS(RoundedAmt);
                        TotDeduct := "Employee Payroll"."Total Deductions" + DeductRounded;
                    END ELSE
                        TotDeduct := "Employee Payroll"."Total Deductions";

                    NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                    + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings" + DeductRounded;
                    NetPay := ROUND(NetPay, 1, '>');


                    NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                    + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings" + DeductRounded;



                    //Added by --Kimanthi to cater for Rounded Amounts
                    NetPay := NetPay + RoundedAmt;






                    //Changed for NIC They do both roundup and rounddown
                    //NetPay:=ROUND(NetPay,1,'>');

                    //Changes from here
                    EVALUATE(AmountText, FORMAT(NetPay));
                    NetPayLength := STRLEN(AmountText);
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));

                    DecimalAMT := DecimalAMT;
                    IF DecimalAMT >= 5 THEN BEGIN
                        NetPay := ROUND(NetPay, 1, '>');
                    END;
                    IF DecimalAMT < 5 THEN BEGIN
                        NetPay := ROUND(NetPay, 1, '<');
                    END;
                    //End of changes
                    //End of Decimal changes

                    TotalTaxable := TotalTaxable + TaxableAmount;
                    TotalTax := TotalTax + IncomeTax;
                    IF NetPay > 0 THEN
                        TotalNetPay := TotalNetPay + NetPay;
                    //TotalDeductions:=TotalDeductions+ABS("Total Deductions");//+IncomeTax;

                    TotalDeductions := TotalDeductions + IncomeTax + EmpRecNew."Total Deductions" + DeductRounded;

                    TotalBasicDept := TotalBasicDept + EmpRecNew."Basic Pay";
                    TotalBasic := TotalBasic + BasicSalary + TerminalDues;
                    DeptTotBasic := DeptTotBasic + BasicSalary + TerminalDues;
                    TotalAllowance := TotalAllowance + EmpRecNew."Total Allowances";
                    TotalTaxDeduct := TotalTaxDeduct + ABS(EmpRecNew."Tax Deductible Amount");
                    TotalTaxDeductDept := TotalTaxDeductDept + EmpRecNew."Tax Deductible Amount";
                    DeptIncomeTax := DeptIncomeTax + IncomeTax;
                    //DeptTotalDeductions:=DeptTotalDeductions+EmpRecNew."Total Deductions";

                    DeptTotalDeductions := DeptTotalDeductions + IncomeTax + EmpRecNew."Total Deductions" + DeductRounded;

                    DeptNetPay := DeptNetPay + NetPay;
                    DeptTaxableIncome := DeptTaxableIncome + TaxableAmount;
                    TotalSavings := TotalSavings + EmpRecNew."Total Savings";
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
                    DeptGrossPay := DeptGrossPay + BasicSalary + EmpRecNew."Total Allowances";//+ABS(BonusArrears);
                    TotGrossPay := TotGrossPay + BasicSalary + EmpRecNew."Total Allowances";//+ABS(BonusArrears);
                    DeptLowIntBen := DeptLowIntBen + LowInt;
                    TotLowIntBen := TotLowIntBen + LowInt;
                    OwnerOccInt := OwnerOccInt + OwnOcc + ABS(EmpContrBenefit1) + NSSFDeduction;
                    TotOwnerOccInt := TotOwnerOccInt + OwnOcc + ABS(EmpContrBenefit1) + NSSFDeduction;
                    TotRelief := TotRelief + ABS(relief);
                    DeptRelief := DeptRelief + ABS(relief);
                    TotBonusArrears := TotBonusArrears + ABS(BonusArrears);
                    DeptBonusArrears := DeptBonusArrears + ABS(BonusArrears);
                    DptEmpContrBenefit := DptEmpContrBenefit + EmpContrBenefit;
                    TotEmpContrBenefit := TotEmpContrBenefit + EmpContrBenefit;
                    //Round Dpt
                    //Changes from here
                    EVALUATE(AmountText, FORMAT(DeptGrossPay));
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));

                    DecimalAMT := DecimalAMT;
                    IF DecimalAMT >= 5 THEN BEGIN
                        DeptGrossPay := ROUND(DeptGrossPay, 1, '>');
                    END;
                    IF DecimalAMT < 5 THEN BEGIN
                        DeptGrossPay := ROUND(DeptGrossPay, 1, '<');
                    END;
                    //End of changes

                    //Round Tot Gross
                    //Changes from here
                    EVALUATE(AmountText, FORMAT(TotGrossPay));
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));

                    DecimalAMT := DecimalAMT;
                    IF DecimalAMT >= 5 THEN BEGIN
                        TotGrossPay := ROUND(TotGrossPay, 1, '>');
                    END;
                    IF DecimalAMT < 5 THEN BEGIN
                        TotGrossPay := ROUND(TotGrossPay, 1, '<');
                    END;
                    //End of changes

                end;

                trigger OnPreDataItem()
                begin

                    LastFieldNo := FIELDNO("No.");
                    IF DateSpecified = BeginDate THEN
                        EmpRecNew.SETRANGE(Status, EmpRecNew.Status::Active);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                DeptTaxableIncome := 0;
                DeptNetPay := 0;
                DeptIncomeTax := 0;
                DeptTotalDeductions := 0;
                DeptTotBasic := 0;
                COUNTER := 0;
                DeptOtherAll := 0;
                DeptHouseAllNonpens := 0;
                DeptStatutoryDed := 0;
                DeptCoopLnRepay := 0;
                DeptGrossPay := 0;
                DeptLowIntBen := 0;
                OwnerOccInt := 0;
                DeptRelief := 0;
                DeptBonusArrears := 0;
                DeptUnionSalAdvance := 0;
                DptEmpContrBenefit := 0;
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
        DateSpecified := EmpRecNew.GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN
            PayPeriodText := PayPeriod.Name;
    end;

    var
        Bank_ScheduleCaptionLbl: Label 'Bank Schedule';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        KBA_Branch_CodeCaptionLbl: Label 'KBA Branch Code';
        Period_TotalCaptionLbl: Label 'Period Total';
        Full_NamesCaptionLbl: Label 'Full Names';
        Net_PayCaptionLbl: Label 'Net Pay';
        TotalCaptionLbl: Label 'Total';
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
        BonusArrears: Decimal;
        TotBonusArrears: Decimal;
        DeptBonusArrears: Decimal;
        EmpPayroll: Record "Employee Payroll";
        EmpContrBenefit: Decimal;
        DptEmpContrBenefit: Decimal;
        TotEmpContrBenefit: Decimal;
        SpacePos: Integer;
        NetPayLength: Integer;
        AmountText: Text[30];
        DecimalText: Text[30];
        DecimalAMT: Decimal;
        InsuranceRelief: Decimal;
        PayrollCodeunit: Codeunit Payroll;
        IncometaxNew: Decimal;
        NewRelief: Decimal;
        TaxablePayNew: Decimal;
        InsuranceReliefNew: Decimal;
        TaxChargedNew: Decimal;
        finalTax: Decimal;
        NSSFDeduction: Decimal;
        EmpContrBenefit1: Decimal;
        "Employee Payroll": Record "Employee Payroll";
        TerminalDues: Decimal;
        HELBS: Decimal;
        EmployeeLedger: Record "CBSL Employee Ledger Entry";
        OwnOcc: Decimal;
        LowInt: Decimal;
        RoundedAmt: Decimal;
        DeductRounded: Decimal;
        TotDeduct: Decimal;
        Showperbranch: Boolean;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        tax: Decimal;
        endtax: Boolean;
        Amountremaining: Decimal;
    begin
        Amountremaining := TaxableAmount;
        Amountremaining := Amountremaining;
        Amountremaining := ROUND(Amountremaining, 0.01);
        endtax := FALSE;

        TaxTable.SETRANGE("Table Code", TaxCode);

        IF TaxTable.FIND('-') THEN BEGIN
            REPEAT
                IF Amountremaining <= 0 THEN
                    endtax := TRUE
                ELSE BEGIN
                    IF ROUND((TaxableAmount), 0.01) > TaxTable."Upper Limit" THEN
                        tax := TaxTable."Taxable Amount" * TaxTable.Percentage / 100
                    ELSE BEGIN
                        tax := Amountremaining * TaxTable.Percentage / 100;
                        TotalTax := TotalTax + tax;
                        endtax := TRUE;
                    END;
                    IF NOT endtax THEN BEGIN
                        Amountremaining := Amountremaining - TaxTable."Taxable Amount";
                        TotalTax := TotalTax + tax;
                    END;
                END;
            UNTIL (TaxTable.NEXT = 0) OR endtax = TRUE;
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
        IF PayPeriod.FIND('-') THEN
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

