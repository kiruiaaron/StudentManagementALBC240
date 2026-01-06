

report 51523066 "Payroll Spread Report-KCA"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Payroll Spread Report-KCA.rdlc';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = SORTING(Code, "Global Dimension No.")
                                ORDER(Ascending)
                                WHERE("Global Dimension No." = CONST(3));
            column(CompanyName_; CompanyNameLbl)
            {
            }
            column(ReportCaption_; ReportLbl)
            {
            }
            column(Period_; UPPERCASE(FORMAT(DateSpecified, 0, '<month text> <year4>')))
            {
            }
            column(PrintDate_; FORMAT(TODAY, 0, 4))
            {
            }
            column(DimenCode_; "Dimension Value"."Dimension Code")
            {
            }
            column(Code_; "Dimension Value".Code)
            {
            }
            column(DimName_; "Dimension Value".Name)
            {
            }
            column(DenomArray_1_1; DenomArray[1, 1])
            {
            }
            column(DenomArray_1_2; DenomArray[1, 2])
            {
            }
            column(DenomArray_1_3; DenomArray[1, 3])
            {
            }
            column(DenomArray_1_4; DenomArray[1, 4])
            {
            }
            column(DenomArray_1_5; DenomArray[1, 5])
            {
            }
            column(DenomArray_1_6; DenomArray[1, 6])
            {
            }
            column(DenomArray_1_7; DenomArray[1, 7])
            {
            }
            column(DenomArray_1_8; DenomArray[1, 8])
            {
            }
            column(DenomArray_1_9; DenomArray[1, 9])
            {
            }
            column(DenomArray_1_10; DenomArray[1, 10])
            {
            }
            column(DenomArray_1_11; DenomArray[1, 11])
            {
            }
            column(DenomArray_1_12; DenomArray[1, 12])
            {
            }
            column(DenomArray_1_13; DenomArray[1, 13])
            {
            }
            column(DenomArray_1_14; DenomArray[1, 14])
            {
            }
            column(DenomArray_1_15; DenomArray[1, 15])
            {
            }
            column(DenomArray_1_16; DenomArray[1, 16])
            {
            }
            column(DenomArray_1_17; DenomArray[1, 17])
            {
            }
            column(DenomArray_1_18; DenomArray[1, 18])
            {
            }
            column(DenomArray_1_19; DenomArray[1, 19])
            {
            }
            column(DenomArray_1_20; DenomArray[1, 20])
            {
            }
            column(DenomArray_1_21; DenomArray[1, 21])
            {
            }
            column(DenomArray_1_22; DenomArray[1, 22])
            {
            }
            column(DenomArray_1_23; DenomArray[1, 23])
            {
            }
            column(DenomArray_1_24; DenomArray[1, 24])
            {
            }
            column(DenomArray_1_25; DenomArray[1, 25])
            {
            }
            column(DenomArray_1_26; DenomArray[1, 26])
            {
            }
            column(DenomArray_1_27; DenomArray[1, 27])
            {
            }
            column(DenomArray_1_28; DenomArray[1, 28])
            {
            }
            dataitem(EmpRecNew; "Employee Payroll")
            {
                DataItemLink = "Department Code" = FIELD(Code);
                DataItemTableView = WHERE(Status = FILTER(Active));
                RequestFilterFields = "Pay Period Filter", "No.", "Department Code", Permanent;
                column(PrintBy; 'PRINTED BY NAME:........................................................................................ SIGNATURE:................................... DESIGNATION:...................................... DATE:.......................................')
                {
                }
                column(CheckedBy; 'CHECKED BY NAME:........................................................................................ SIGNATURE:................................... DESIGNATION:...................................... DATE:.......................................')
                {
                }
                column(VerifiedBy; 'VERIFIED BY NAME:........................................................................................ SIGNATURE:................................... DESIGNATION:...................................... DATE:.......................................')
                {
                }
                column(ApprovedBy; 'APPROVED BY NAME:........................................................................................ SIGNATURE:................................... DESIGNATION:...................................... DATE:.......................................')
                {
                }
                column(BasicPayLbl; 'BASIC PAY')
                {
                }
                column(payelbl; 'PAYE.')
                {
                }
                column(nssflbl; 'NSSF')
                {
                }
                column(nhiflbl; 'NHIF')
                {
                }
                column(Netpaylbl; 'Net Pay')
                {
                }
                column(periods; 'PAYROLL SUMMARY for ')
                {
                }
                column(empName; "First Name" + ' ' + "Middle Name" + ' ' + "Last Name")
                {
                }
                column(EmpNo_; "Employee Payroll"."No.")
                {
                }
                column(FirstName_; "Employee Payroll"."First Name")
                {
                }
                column(MiddleName_; "Employee Payroll"."Last Name")
                {
                }
                column(BasicSalary_; BasicSalary + TerminalDues)
                {
                }
                column(GrossPay_; BasicSalary + BonusArrears + HouseAllNonpens + OtherAll + TerminalDues)
                {
                }
                column(StatutoryDed_; StatutoryDed)
                {
                }
                column(TotalDeductions_; ABS(IncomeTax + "Total Deductions" + "Total Savings"))
                {
                }
                column(NetPay_; NetPay)
                {
                }
                column(OtherAll_; OtherAll)
                {
                }
                column(NonTaxableAmnt_; "Employee Payroll"."House Rent" + EmpContrBenefit1 + NSSFDeduction)
                {
                }
                column(EmpContrBenefit_; EmpContrBenefit)
                {
                }
                column(AmountArray_1_1; AmountArray[1, 1])
                {
                }
                column(AmountArray_1_2; AmountArray[1, 2])
                {
                }
                column(AmountArray_1_3; AmountArray[1, 3])
                {
                }
                column(AmountArray_1_4; AmountArray[1, 4])
                {
                }
                column(AmountArray_1_5; AmountArray[1, 5])
                {
                }
                column(AmountArray_1_6; AmountArray[1, 6])
                {
                }
                column(AmountArray_1_7; AmountArray[1, 7])
                {
                }
                column(AmountArray_1_8; AmountArray[1, 8])
                {
                }
                column(AmountArray_1_9; AmountArray[1, 9])
                {
                }
                column(AmountArray_1_10; AmountArray[1, 10])
                {
                }
                column(AmountArray_1_11; AmountArray[1, 11])
                {
                }
                column(AmountArray_1_12; AmountArray[1, 12])
                {
                }
                column(AmountArray_1_13; AmountArray[1, 13])
                {
                }
                column(AmountArray_1_14; AmountArray[1, 14])
                {
                }
                column(AmountArray_1_15; AmountArray[1, 15])
                {
                }
                column(AmountArray_1_16; AmountArray[1, 16])
                {
                }
                column(AmountArray_1_17; AmountArray[1, 17])
                {
                }
                column(AmountArray_1_18; AmountArray[1, 18])
                {
                }
                column(AmountArray_1_19; AmountArray[1, 19])
                {
                }
                column(AmountArray_1_20; AmountArray[1, 20])
                {
                }
                column(AmountArray_1_21; AmountArray[1, 21])
                {
                }
                column(AmountArray_1_22; AmountArray[1, 22])
                {
                }
                column(AmountArray_1_23; AmountArray[1, 23])
                {
                }
                column(AmountArray_1_24; AmountArray[1, 24])
                {
                }
                column(AmountArray_1_25; AmountArray[1, 25])
                {
                }
                column(AmountArray_1_26; AmountArray[1, 26])
                {
                }
                column(AmountArray_1_27; AmountArray[1, 27])
                {
                }
                column(AmountArray_1_28; AmountArray[1, 28])
                {
                }
                column(Desc_; STRSUBSTNO('TOTAL FOR  %1', ("Dimension Value".Name)))
                {
                }
                column(Counter_; COUNTER)
                {
                }
                column(RNo_; RNo)
                {
                }
                column(TotalAllowance_; "Employee Payroll"."Total Allowances")
                {
                }
                column(TotalDed_; ABS("Employee Payroll"."Tax Deductible Amount"))
                {
                }
                column(DeptTaxableIncome_; ABS(DeptTaxableIncome))
                {
                }
                column(DeptIncomeTax_; ABS(DeptIncomeTax))
                {
                }
                column(DeptTotalDeductions_; ABS(DeptTotalDeductions))
                {
                }
                column(Totals_; ABS(DeptTotalDeductions + DeptIncomeTax + "Employee Payroll"."Total Savings"))
                {
                }
                column(DeptTotBasic_; DeptTotBasic)
                {
                }
                column(EDptTotals1_; EDptTotals1)
                {
                }
                column(EDptTotals2_; EDptTotals2)
                {
                }
                column(EDptTotals3_; EDptTotals3)
                {
                }
                column(DeptGrossPay_; DeptGrossPay)
                {
                }
                column(DptTotals1_; DptTotals1)
                {
                }
                column(DptTotals2_; DptTotals2)
                {
                }
                column(DptTotals3_; DptTotals3)
                {
                }
                column(DptTotals4_; DptTotals4)
                {
                }
                column(DptTotals5_; DptTotals5)
                {
                }
                column(DptTotals6_; DptTotals6)
                {
                }
                column(DeptStatutoryDed_; DeptStatutoryDed)
                {
                }
                column(DeptNetPay_; DeptNetPay)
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

                    /*
                    //Do not change basic salary to zero used for 707 filter also directors
                    IF "Employee Payroll"."Taxable Allowance"<=1 THEN BEGIN
                        IF EmpRecNew."Department Code"<>'Z' THEN
                          BasicSalary:=0;
                    END;
                   //Set here for cases with Terminal dues to set Basic pay to 0
                    */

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
                    AllEmployees := AllEmployees + 1;
                    TotNo := TotNo + 1;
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

                    /* IF retirecontribution > CompRec."Pension Limit Amount" THEN BEGIN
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
                    AssignMatrix.SETRANGE(AssignMatrix.Rounding, FALSE);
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

                    relief := 0;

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

                    TotalNetPay := TotalNetPay + NetPay;




                    //Changed for NIC They do both roundup and rounddown
                    //NetPay:=ROUND(NetPay,1,'>');

                    //Changes from here
                    IF NetPay > 0 THEN //JK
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

                    // IF NetPay>0 THEN
                    // TotalNetPay:=TotalNetPay+NetPay;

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
                    DeptGrossPay := DeptGrossPay + BasicSalary + EmpRecNew."Total Allowances" - ABS(RoundedAmt);//+ABS(BonusArrears);
                    TotGrossPay := TotGrossPay + BasicSalary + EmpRecNew."Total Allowances" - ABS(RoundedAmt);//+ABS(BonusArrears);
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


                    //Round Tot Net
                    //Changes from here
                    EVALUATE(AmountText, FORMAT(TotalNetPay));
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));

                    DecimalAMT := DecimalAMT;
                    IF DecimalAMT >= 5 THEN BEGIN
                        TotalNetPay := ROUND(TotalNetPay, 1, '>');
                    END;
                    IF DecimalAMT < 5 THEN BEGIN
                        TotalNetPay := ROUND(TotalNetPay, 1, '<');
                    END;
                    //End of changes

                    RNo := RNo + 1;
                    COUNTER := 1;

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

            trigger OnPreDataItem()
            begin
                //---------->Get Earnings Details in Array Format
                ETotals := 0;
                ETotals1 := 0;
                ETotals2 := 0;
                ETotals3 := 0;

                Index := 0;
                ArrayEarnings.RESET;
                ArrayEarnings.SETRANGE(ArrayEarnings.Summary, TRUE);
                IF ArrayEarnings.FIND('-') THEN BEGIN
                    REPEAT
                        IF Index < 4 THEN BEGIN
                            Index := Index + 1;
                            DenomArray[1] [Index] := ArrayEarnings.Description;
                        END;
                    UNTIL ArrayEarnings.NEXT = 0;
                END;

                //---------->End Get Earnings using an array


                //---------->Get Deduction Details in Array Format

                ArrayDeductions.RESET;


                ArrayDeductions.RESET;
                ArrayDeductions.SETRANGE(ArrayDeductions.Summary, TRUE);
                IF ArrayDeductions.FIND('-') THEN BEGIN
                    REPEAT
                        IF Index <= 9 THEN BEGIN
                            Index := Index + 1;
                            DenomArray[1] [Index] := ArrayDeductions.Description;
                        END;
                    UNTIL ArrayDeductions.NEXT = 0;
                END;

                //---------->End Get Deductions using an array
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Show Per Cost Centre"; ShowPerBranch)
                {
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        IF user.GET(DATABASE.USERID) THEN BEGIN
            /* IF user."Payroll Access" = TRUE THEN BEGIN
            END ELSE
                ERROR('this module can only be accessed by HR staff') *///TODO
        END;
    end;

    trigger OnPreReport()
    begin
        RNo := 0;

        GetPayPeriod;
        DateSpecified := EmpRecNew.GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN
            PayPeriodText := PayPeriod.Name;

        /*IF PrintToExcel THEN BEGIN
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('Employee No',FALSE,'',TRUE,FALSE,TRUE,'');
        ExcelBuf.AddColumn('Employee Name',FALSE,'',TRUE,FALSE,TRUE,'');
        ExcelBuf.AddColumn('Department',FALSE,'',TRUE,FALSE,TRUE,'');
        
        ExcelBuf.AddColumn('Basic Pay',FALSE,'',TRUE,FALSE,TRUE,'');
        IF ExcelEarnings.FIND('-') THEN BEGIN
         REPEAT
           ExcelBuf.AddColumn(ExcelEarnings.Description,FALSE,'',TRUE,FALSE,TRUE,'');
         UNTIL ExcelEarnings.NEXT=0;
        END;
        ExcelBuf.AddColumn('Gross Amount',FALSE,'',TRUE,FALSE,TRUE,'');
        
        IF ExcelDeductions.FIND('-') THEN BEGIN
         REPEAT
           ExcelBuf.AddColumn(ExcelDeductions.Description,FALSE,'',TRUE,FALSE,TRUE,'');
         UNTIL ExcelDeductions.NEXT=0;
        END;
        ExcelBuf.AddColumn('Tax Deducted',FALSE,'',TRUE,FALSE,TRUE,'');
        ExcelBuf.AddColumn('Total Deduction',FALSE,'',TRUE,FALSE,TRUE,'');
        ExcelBuf.AddColumn('Net Amount',FALSE,'',TRUE,FALSE,TRUE,'');
        END;*/

    end;

    var
        ExcelBuf: Record 370;
        PrintToExcel: Boolean;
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
        EmpRec: Record "Payroll Period";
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
        ShowPerBranch: Boolean;
        ControlInfo: Record "Control Information";
        Index: Integer;
        DenomArray: array[3, 120] of Text[50];
        AmountArray: array[3, 120] of Decimal;
        ArrayAssMatrix: Record "Assignment Matrix";
        ArrayDeductions: Record Deductions;
        Totals: Decimal;
        Totals1: Decimal;
        Totals2: Decimal;
        Totals3: Decimal;
        DptTotals1: Decimal;
        AllTotals1: Decimal;
        DptTotals2: Decimal;
        AllTotals2: Decimal;
        DptTotals3: Decimal;
        AllTotals3: Decimal;
        ArrayEarnings: Record Earnings;
        ETotals: Decimal;
        ETotals1: Decimal;
        ETotals2: Decimal;
        ETotals3: Decimal;
        EDptTotals1: Decimal;
        EAllTotals1: Decimal;
        EDptTotals2: Decimal;
        EAllTotals2: Decimal;
        EDptTotals3: Decimal;
        EAllTotals3: Decimal;
        Totals4: Decimal;
        Totals5: Decimal;
        Totals6: Decimal;
        DptTotals4: Decimal;
        AllTotals4: Decimal;
        DptTotals5: Decimal;
        AllTotals5: Decimal;
        DptTotals6: Decimal;
        AllTotals6: Decimal;
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        ExcelEarnings: Record Earnings;
        ExcelDeductions: Record Deductions;
        ExcelAssigMatr: Record "Assignment Matrix";
        text001: Label 'Company';
        text002: Label 'Payroll Period';
        text003: Label 'Basic Pay';
        text004: Label 'Other All';
        text005: Label 'Gross Taxable Pay';
        text006: Label 'Non Taxable';
        text007: Label 'Statutory';
        text008: Label 'Pension Cont';
        text009: Label 'Total Ded';
        text0010: Label 'Net Salary';
        CompanyNameLbl: Label 'KCA UNIVERSITY';
        ReportLbl: Label 'Company Payroll Summary';
        UserSetup: Record "User Setup";
        AllEmployees: Integer;
        EmpLedger: Record "CBSL Employee Ledger Entry";
        TotNo: Integer;
        RNo: Integer;
        user: Record "User Setup";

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

    procedure MakeExcelInfo()
    begin
        /*ExcelBuf.SetUseInfoSheed;
        ExcelBuf.AddInfoColumn(FORMAT('NO.'),FALSE,'',TRUE,FALSE,FALSE,'');
        ExcelBuf.AddInfoColumn(COMPANYNAME,FALSE,'',FALSE,FALSE,FALSE,'');
        ExcelBuf.NewRow;
        
        ExcelBuf.AddInfoColumn(FORMAT('NO.'),FALSE,'',TRUE,FALSE,FALSE,'');
        ExcelBuf.AddInfoColumn(COMPANYNAME,FALSE,'',FALSE,FALSE,FALSE,'');
        ExcelBuf.NewRow;
        
        ExcelBuf.AddInfoColumn(FORMAT('Basic Pay'),FALSE,'',TRUE,FALSE,FALSE,'');
        ExcelBuf.AddInfoColumn(COMPANYNAME,FALSE,'',FALSE,FALSE,FALSE,'');
        ExcelBuf.NewRow;
        
        ExcelBuf.AddInfoColumn(FORMAT('Other Allo'),FALSE,'',TRUE,FALSE,FALSE,'');
        ExcelBuf.AddInfoColumn(COMPANYNAME,FALSE,'',FALSE,FALSE,FALSE,'');
        ExcelBuf.NewRow;
        
        ExcelBuf.AddInfoColumn(FORMAT('Gross Tax'),FALSE,'',TRUE,FALSE,FALSE,'');
        ExcelBuf.AddInfoColumn(COMPANYNAME,FALSE,'',FALSE,FALSE,FALSE,'');
        ExcelBuf.NewRow;*/

    end;

    procedure MakeExcelDataHeader()
    begin
    end;

    procedure MakeExcelDataBody()
    begin
    end;

    procedure CreateExcelBook()
    begin
        /*ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet(text001,text002,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');*/

    end;
}

