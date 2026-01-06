
report 51523202 "Employee Bank Summarized FP"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Bank Summarized FP.rdlc';

    dataset
    {
        dataitem(EmpRecNew; "Employee Payroll")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Posting Group", "Pay Period Filter";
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
            column(No_EmpRecNew; EmpRecNew."No.")
            {
            }
            column(Name; EmpRecNew."First Name" + ' ' + EmpRecNew."Middle Name" + ' ' + EmpRecNew."Last Name")
            {
            }
            column(Period; UPPERCASE(FORMAT(DateSpecified, 0, '<Month Text> <year4>')))
            {
            }
            column(EmployeesBank_EmpRecNew; EmpRecNew."Employee's Bank" + EmpRecNew."Bank Branch")
            {
            }
            column(BankAccountNumber_EmpRecNew; EmpRecNew."Bank Account Number")
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(EmployeBanks; EmpRecNew."Employee's Bank")
            {
            }
            column(BanksBranch; EmpRecNew."Bank Branch")
            {
            }
            column(BankEft; BankEft)
            {
            }

            trigger OnAfterGetRecord()
            begin
                // Users.RESET;
                // Users.SETRANGE(Users."User Name",Registra."User ID");
                // IF Users.FIND('-') THEN
                // Desc:=Users."Full Name"
                // ELSE
                // Desc:='';
                // Desc:=Registra."Registrar Name";
                TransactionType1 := '';
                PaymentType := '';
                IF EmpRecNew."Employee's Bank" = '11' THEN BEGIN
                    TransactionType1 := 'BT';
                    PaymentType := 'IFT';
                END ELSE BEGIN
                    TransactionType1 := 'LBT';
                    PaymentType := 'EFT';
                END;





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
                /*
                IF TerminalDues>0 THEN BEGIN
                   BasicSalary:=0;
                END;
                */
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
                //todo TaxCode := CompRec."Tax Table";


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
                IF OtherAll > 0 THEN BEGIN
                    CLEAR(DecimalAMT);
                    EVALUATE(AmountText, FORMAT(OtherAll));
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));
                END;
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
                InsuranceRelief := 0;
                NHIFRelief := 0;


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


                //JKN 25th April 2020
                /* IF DateSpecified < CompRec."PayeeRates DateChange" THEN
                    relief := CompRec."Tax Relief Amount"
                ELSE BEGIN
                    //JKN Feb 13th 2023 JKN Tax Relief
                    Earn.RESET;
                    Earn.SETRANGE(Earn."Earning Type", Earn."Earning Type"::"Tax Relief");
                    Earn.SETRANGE(Earn."Non-Cash Benefit", TRUE);
                    IF Earn.FIND('-') THEN BEGIN
                        AssignMatrix.RESET;
                        AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                        AssignMatrix.SETRANGE(Type, AssignMatrix.Type::Payment);
                        AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                        AssignMatrix.SETRANGE(Code, Earn.Code);
                        IF AssignMatrix.FIND('-') THEN
                            relief := AssignMatrix.Amount
                        ELSE
                            relief := "Employee Payroll"."Tax Relief Amount";
                    END;
                END; *///TODO

                //Added for PAYEE 2017 JKN 16thNov 2023
                IF (DateSpecified >= 20170101D) AND (DateSpecified <= 20171231D) THEN
                    relief := 1280;

                //JKN Feb 13th 2023 JKN NHIF Relief
                Earn.RESET;
                Earn.SETRANGE(Earn."Earning Type", Earn."Earning Type"::"NHIF Relief");
                Earn.SETRANGE(Earn."Non-Cash Benefit", TRUE);
                IF Earn.FIND('-') THEN BEGIN
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    AssignMatrix.SETRANGE(Type, AssignMatrix.Type::Payment);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(Code, Earn.Code);
                    IF AssignMatrix.FIND('-') THEN
                        NHIFRelief := AssignMatrix.Amount;
                END;

                /*//JKN Feb 13th 2023 JKN Insurance Relief
                InsuranceRelief:=0;
                Earn.RESET;
                Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Insurance Relief");
                Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                IF Earn.FIND('-') THEN BEGIN
                  AssignMatrix.RESET;
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                  AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                  AssignMatrix.SETRANGE(Code,Earn.Code);
                  IF AssignMatrix.FIND('-') THEN
                  InsuranceRelief:=AssignMatrix.Amount;
                END;*/
                //***********************************************************

                relief := "Employee Payroll"."Tax Relief Amount";
                IF IncomeTax >= 0 THEN BEGIN
                    relief := 0;
                    NewRelief := 0;
                END;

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

                IncomeTax := IncomeTax + ABS(InsuranceRelief) + ABS(NHIFRelief); //JKN Feb 2023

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
                                        // StatutoryDed:= StatutoryDed+ABS(EarnAmount.Amount); //Commented to only show Income TAx

                                    END;
                                END;
                            END;
                        END;
                    UNTIL AssignMatrix.NEXT = 0;
                END;

                StatutoryDed := 0;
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
                CLEAR(DecimalAMT);
                CLEAR(AmountText);
                CLEAR(DecimalText);

                IF NetPay > 0 THEN BEGIN

                    EVALUATE(AmountText, FORMAT(NetPay));
                    NetPayLength := STRLEN(AmountText);
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));
                END;

                DecimalAMT := DecimalAMT;
                IF DecimalAMT >= 5 THEN BEGIN
                    NetPay := ROUND(NetPay, 1, '>');
                END;
                IF DecimalAMT < 5 THEN BEGIN
                    NetPay := ROUND(NetPay, 1, '<');
                END;
                //End of changes
                //End of Decimal changes


                //---------->Get Earnings Details in Array Format
                ArrayAssMatrix.RESET;
                ArrayDeductions.RESET;

                ETotals := 0;
                ETotals1 := 0;
                ETotals2 := 0;
                ETotals3 := 0;

                Index := 0;
                ArrayEarnings.RESET;
                ArrayEarnings.SETRANGE(ArrayEarnings.Summary, TRUE);
                IF ArrayEarnings.FIND('-') THEN BEGIN
                    REPEAT
                        Index := Index + 1;
                        CLEAR(AmountArray[1] [Index]);
                        IF Index < 4 THEN BEGIN
                            ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Employee No", "Employee Payroll"."No.");
                            ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Payroll Period", DateSpecified);
                            ArrayAssMatrix.SETRANGE(ArrayAssMatrix.Code, ArrayEarnings.Code);

                            IF ArrayAssMatrix.FIND('-') THEN BEGIN


                                //DenomArray[1][Index]:=ArrayAssMatrix.Description;
                                AmountArray[1] [Index] := ABS(ArrayAssMatrix.Amount);

                                IF Index = 1 THEN BEGIN
                                    ETotals1 := ETotals1 + ABS(ArrayAssMatrix.Amount);
                                    EDptTotals1 := EDptTotals1 + ABS(ArrayAssMatrix.Amount);
                                    EAllTotals1 := EAllTotals1 + ABS(ArrayAssMatrix.Amount);
                                END;

                                IF Index = 2 THEN BEGIN
                                    ETotals2 := ETotals2 + ABS(ArrayAssMatrix.Amount);
                                    EDptTotals2 := EDptTotals2 + ABS(ArrayAssMatrix.Amount);
                                    EAllTotals2 := EAllTotals2 + ABS(ArrayAssMatrix.Amount);
                                END;

                                IF Index = 3 THEN BEGIN
                                    ETotals3 := ETotals3 + ABS(ArrayAssMatrix.Amount);
                                    EDptTotals3 := EDptTotals3 + ABS(ArrayAssMatrix.Amount);
                                    EAllTotals3 := EAllTotals3 + ABS(ArrayAssMatrix.Amount);
                                END;


                                ETotals := ETotals + ABS(ArrayAssMatrix.Amount);
                            END ELSE BEGIN
                                //Index:=Index+1;
                                //DenomArray[1][Index]:=ArrayEarnings.Description;
                                //CLEAR(AmountArray[1][Index]);
                                //AmountArray[1][Index]:=ABS(ArrayAssMatrix.Amount);
                            END;
                        END;
                    UNTIL ArrayEarnings.NEXT = 0;
                END;

                //---------->End Get Earnings using an array


                //---------->Get Deduction Details in Array Format

                ArrayAssMatrix.RESET;
                ArrayDeductions.RESET;

                Totals := 0;
                Totals1 := 0;
                Totals2 := 0;
                Totals3 := 0;

                Index := 3;
                ArrayDeductions.RESET;
                ArrayDeductions.SETRANGE(ArrayDeductions.Summary, TRUE);
                IF ArrayDeductions.FIND('-') THEN BEGIN
                    REPEAT

                        Index := Index + 1;
                        CLEAR(AmountArray[1] [Index]);
                        ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Employee No", "Employee Payroll"."No.");
                        ArrayAssMatrix.SETRANGE(ArrayAssMatrix."Payroll Period", DateSpecified);
                        ArrayAssMatrix.SETRANGE(ArrayAssMatrix.Code, ArrayDeductions.Code);

                        IF ArrayAssMatrix.FIND('-') THEN BEGIN

                            //DenomArray[1][Index]:=ArrayAssMatrix.Description;


                            AmountArray[1] [Index] := ABS(ArrayAssMatrix.Amount);

                            IF Index <= 9 THEN BEGIN

                                IF Index = 4 THEN BEGIN
                                    Totals1 := Totals1 + ABS(ArrayAssMatrix.Amount);
                                    DptTotals1 := DptTotals1 + ABS(ArrayAssMatrix.Amount);
                                    AllTotals1 := AllTotals1 + ABS(ArrayAssMatrix.Amount);
                                END;

                                IF Index = 5 THEN BEGIN
                                    Totals2 := Totals2 + ABS(ArrayAssMatrix.Amount);
                                    DptTotals2 := DptTotals2 + ABS(ArrayAssMatrix.Amount);
                                    AllTotals2 := AllTotals2 + ABS(ArrayAssMatrix.Amount);
                                END;

                                IF Index = 6 THEN BEGIN
                                    Totals3 := Totals3 + ABS(ArrayAssMatrix.Amount);
                                    DptTotals3 := DptTotals3 + ABS(ArrayAssMatrix.Amount);
                                    AllTotals3 := AllTotals3 + ABS(ArrayAssMatrix.Amount);
                                END;

                                IF Index = 7 THEN BEGIN
                                    Totals4 := Totals4 + ABS(ArrayAssMatrix.Amount);
                                    DptTotals4 := DptTotals4 + ABS(ArrayAssMatrix.Amount);
                                    AllTotals4 := AllTotals4 + ABS(ArrayAssMatrix.Amount);
                                END;

                                IF Index = 8 THEN BEGIN
                                    Totals5 := Totals5 + ABS(ArrayAssMatrix.Amount);
                                    DptTotals5 := DptTotals5 + ABS(ArrayAssMatrix.Amount);
                                    AllTotals5 := AllTotals5 + ABS(ArrayAssMatrix.Amount);
                                END;
                                IF Index = 9 THEN BEGIN
                                    Totals6 := Totals6 + ABS(ArrayAssMatrix.Amount);
                                    DptTotals6 := DptTotals6 + ABS(ArrayAssMatrix.Amount);
                                    AllTotals6 := AllTotals6 + ABS(ArrayAssMatrix.Amount);
                                END;

                                Totals := Totals + ABS(ArrayAssMatrix.Amount);
                            END ELSE BEGIN
                                //Index:=Index+1;
                                //DenomArray[1][Index]:=ArrayDeductions.Description;
                                //CLEAR(AmountArray[1][Index]);
                                //AmountArray[1][Index]:=ABS(ArrayAssMatrix.Amount);
                            END;
                        END;
                    UNTIL ArrayDeductions.NEXT = 0;
                END;

                //---------->End Get Deductions using an array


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
                CLEAR(DecimalAMT);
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
                CLEAR(DecimalAMT);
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

                IF PrintToExcel THEN BEGIN
                    MakeExcelDataBody;
                END;

            end;

            trigger OnPostDataItem()
            begin

                IF PrintToExcel THEN BEGIN
                    CreateExcelbook;
                END
            end;

            trigger OnPreDataItem()
            begin

                IF PrintToExcel THEN
                    MakeExcelInfo;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Print to Excel"; PrintToExcel)
                {
                    Caption = 'Print to Excel';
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
        /*  IF UserSetup.GET(DATABASE.USERID) THEN BEGIN
       IF UserSetup."Allow Exemption Entry"=TRUE THEN BEGIN
         END ELSE
         ERROR('this module can only be accessed by HR staff')
       END;*/

    end;

    trigger OnPreReport()
    begin

        GetPayPeriod;
        DateSpecified := EmpRecNew.GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN BEGIN
            PayPeriodText := FORMAT(DATE2DMY(DateSpecified, 3)) + ' ' + PayPeriod.Name;
        END;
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
        TotalTaxDeductDepts: Decimal;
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
        ShowPerBranch: Boolean;
        ControlInfo: Record "Control Information";
        Index: Integer;
        DenomArray: array[3, 11] of Text[50];
        AmountArray: array[3, 50] of Decimal;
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
        UserSetup: Record "User Setup";
        TotalTaxDeductDept: Decimal;
        BankEft: Text;
        BankEft1: Text;
        TransactionType1: Text;
        PaymentType: Text;
        "//*******************": Integer;
        ReliefFxn: Decimal;
        NHIFRelief: Decimal;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed, FALSE);
        IF PayPeriod.FIND('-') THEN
            BeginDate := PayPeriod."Starting Date";
    end;

    procedure MakeExcelInfo()
    begin
        ExcelBuf.SetUseInfoSheet;
        ExcelBuf.ClearNewRow;
        MakeExcelDataHeader;
    end;

    local procedure MakeExcelDataHeader()
    begin
        ExcelBuf.NewRow;

        ExcelBuf.AddColumn('Customer Reference No', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Beneficiary Name', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Beneficiary Bank Code/Swift Code', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn('Branch Code', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn('Beneficiary Account No.', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Payment Amount', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Transaction Type Code', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Purpose Of Payment', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Beneficiary Addr. Line 1', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Charge Type', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Transaction Currency', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Payment Type', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn(EmpRecNew."No.", FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EmpRecNew."First Name" + ' ' + EmpRecNew."Middle Name" + ' ' + EmpRecNew."Last Name", FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EmpRecNew."Employee's Bank", FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EmpRecNew."Bank Branch", FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn(EmpRecNew."Bank Account Number", FALSE, '', FALSE, FALSE, FALSE, '00000000000000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(NetPay, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TransactionType1, FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayPeriodText + ' Pay', FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NAIROBI', FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('OUR', FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('KES', FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PaymentType, FALSE, '', FALSE, FALSE, FALSE, '00000', ExcelBuf."Cell Type"::Text);
    end;

    procedure CreateExcelbook()
    begin
        //ExcelBuf.CreateBookAndOpenExcel('', COMPANYNAME, '', '', USERID);
        //TODO ExcelBuf.GiveUserControl;
        ERROR('');
        /*ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet('KCAU','KCAU',COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('DONE');*/

    end;
}

