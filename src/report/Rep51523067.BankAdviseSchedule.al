

report 51523067 "Bank Advise Schedule"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Bank Advise Schedule.rdlc';

    dataset
    {
        dataitem("Employee Bank Account"; "Employee Bank Account")
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Pay Period Filter", "Code", "Bank Branch No.";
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
            column(Code_EmployeeBankAccount; "Employee Bank Account".Code)
            {
            }
            column(BankBranchNo_EmployeeBankAccount; "Employee Bank Account"."Bank Branch No.")
            {
            }
            column(Name_EmployeeBankAccount; "Employee Bank Account".Name)
            {
            }
            column(Name2_EmployeeBankAccount; "Employee Bank Account"."Name 2")
            {
            }
            column(Address_EmployeeBankAccount; "Employee Bank Account".Address)
            {
            }
            column(Address2_EmployeeBankAccount; "Employee Bank Account"."Address 2")
            {
            }
            column(Period; UPPERCASE(FORMAT(Datespecified, 0, '<Month Text> <year4>')))
            {
            }
            dataitem(EmpRecNew; "Employee Payroll")
            {
                DataItemLink = "Employee's Bank" = FIELD(Code),
                               "Bank Branch" = FIELD("Bank Branch No.");
                DataItemTableView = SORTING("No.");
                column(No_EmpRecNew; EmpRecNew."No.")
                {
                }
                column(Name; EmpRecNew."First Name" + ' ' + EmpRecNew."Middle Name" + ' ' + EmpRecNew."Last Name")
                {
                }
                column(BankAccountNumber_EmpRecNew; EmpRecNew."Bank Account Number")
                {
                }
                column(NetPay; NetPay)
                {
                }
                column(Counter; Counter)
                {
                }
                column(AllCounter; AllCounter)
                {
                }
                column(AllTotalNet; AllTotalNet)
                {
                }
                column(TotalNet; TotalNet)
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

                    //
                    //IF ("Employee Payroll"."Cumm. Basic Pay"=0) AND (BeginDate<>Datespecified) THEN
                    // CurrReport.SKIP;


                    IF BeginDate = Datespecified THEN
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
                    Earn.SETRANGE("Pay Period Filter", Datespecified);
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

                    IF (BeginDate <> Datespecified) THEN BEGIN
                        "Employee Payroll".SETRANGE("Pay Period Filter", Datespecified);
                        "Employee Payroll".CALCFIELDS("Employee Payroll"."Cumulative Quarters");
                        "Employee Payroll"."Total Quarters" := "Employee Payroll"."Cumulative Quarters";
                    END;

                    "Employee Payroll"."Total Quarters" := "Employee Payroll"."Total Quarters";

                    TaxableAmount := TaxableAmount + "Employee Payroll"."Total Quarters" + "Employee Payroll"."Tax Deductible Amount";
                    CompRec.GET;
                    //TODO  TaxCode := CompRec."Tax Table";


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
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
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

                    /*  IF (ABS(EmpContrBenefit1) + ABS(NSSFDeduction)) > CompRec."Pension Limit Amount" THEN BEGIN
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
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Payment THEN BEGIN
                                Earn.SETRANGE(Earn.Code, AssignMatrix.Code);
                                IF Earn.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", Datespecified);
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
                    Earn.SETRANGE("Pay Period Filter", Datespecified);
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
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Deduction THEN BEGIN
                                Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                                IF Deduct.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", Datespecified);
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
                        AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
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
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Deduction THEN BEGIN
                                Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                                IF Deduct.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", Datespecified);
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
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Payment THEN BEGIN
                                Earn.SETRANGE(Earn.Code, AssignMatrix.Code);
                                IF Earn.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", Datespecified);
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
                    IF BeginDate = Datespecified THEN BEGIN
                        TaxableAmount := TaxableAmount - "Employee Payroll"."House Rent";
                        TaxableAmount := TaxableAmount + "Employee Payroll"."Low Interest Benefits";
                        OwnOcc := "Employee Payroll"."House Rent";
                        LowInt := "Employee Payroll"."Low Interest Benefits";
                    END ELSE BEGIN
                        //Get Details from Employee Ledger
                        EmployeeLedger.RESET;
                        EmployeeLedger.SETRANGE(EmployeeLedger.Employee, "Employee Payroll"."No.");
                        EmployeeLedger.SETRANGE(EmployeeLedger."Payroll Period", Datespecified);
                        IF EmployeeLedger.FIND('-') THEN BEGIN
                            TaxableAmount := TaxableAmount + EmployeeLedger."Low Interest Benefits";
                            TaxableAmount := TaxableAmount - EmployeeLedger."Owner Occupier";
                            OwnOcc := EmployeeLedger."Owner Occupier";
                            LowInt := EmployeeLedger."Low Interest Benefits";

                        END;
                    END;


                    TaxableAmount := TaxableAmount;
                    //GetTaxBracket(TaxableAmount);

                    //New Tax calculation
                    IncomeTax := 0;
                    TaxablePayNew := 0;
                    InsuranceReliefNew := 0;
                    TaxChargedNew := 0;
                    finalTax := 0;
                    IncomeTax := PayrollCodeunit.CalculateTaxableAmount("Employee Payroll", "Employee Payroll"."No.", Datespecified,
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

                    IF (FORMAT(Datespecified, 0, '<month>')) <> '1' THEN BEGIN
                        "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", CALCDATE('-1M', Datespecified));
                        "Employee Payroll".CALCFIELDS("Employee Payroll".BfMpr);
                        relief := NewRelief + InsuranceReliefNew; //Added Kimanthi  ---cater for insurance tax releif
                        IncomeTax := IncomeTax + relief;//+"Employee Payroll".BfMpr; ---Deducting twice--BfMpr assigned Releif Kimanthi
                        "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", Datespecified);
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
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                        REPEAT
                            IF AssignMatrix.Type = AssignMatrix.Type::Deduction THEN BEGIN
                                Deduct.SETRANGE(Deduct.Code, AssignMatrix.Code);
                                IF Deduct.FIND('-') THEN BEGIN
                                    EarnAmount.SETRANGE(EarnAmount."Employee No", "Employee Payroll"."No.");
                                    EarnAmount.SETRANGE(EarnAmount."Payroll Period", Datespecified);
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
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", Datespecified);
                    AssignMatrix.SETRANGE(AssignMatrix.Rounding, TRUE);
                    IF AssignMatrix.FIND('-') THEN
                        RoundedAmt := AssignMatrix.Amount;



                    NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                    + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings";
                    NetPay := ROUND(NetPay, 1, '>');


                    NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                    + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings";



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




                    IF EmployeeBank.GET("Employee Payroll"."Employee's Bank", "Employee Payroll"."No.") THEN BEGIN
                        BankName := EmployeeBank.Name;
                        Address := EmployeeBank.Address;
                        City1 := EmployeeBank.City;
                        AccNo := EmployeeBank."Bank Account No.";
                        BranchNo := EmployeeBank."Bank Branch No.";
                    END;



                    IF NetPay > 0 THEN BEGIN
                        Counter := Counter + 1;
                        TotalNet := TotalNet + NetPay;
                        TotalBank := TotalBank + NetPay;
                        AllTotalNet := AllTotalNet + NetPay;
                        AllCounter := AllCounter + 1;

                    END ELSE
                        CurrReport.SKIP;

                end;

                trigger OnPreDataItem()
                begin

                    LastFieldNo := FIELDNO("No.");
                    TotalNet := 0;

                    //"Employee Payroll".SETRANGE("Pay Mode","Employee Payroll"."Pay Mode"::Bank);

                    IF BeginDate = Datespecified THEN
                        "Employee Payroll".SETRANGE(Status, "Employee Payroll".Status::Active);
                    EmpRecNew.SETRANGE("Pay Period Filter", Datespecified);
                    Counter := 0;
                    CoRec.GET;
                    CoName := CoRec.Name;


                    //EmpRecNew.RESET;
                    PermanentPayroll := TRUE;
                    ContractPayroll := TRUE;

                    /*Memberof.RESET;
                    Memberof.SETRANGE(Memberof."User ID",USERID);
                    IF Memberof.FIND('-') THEN BEGIN
                      REPEAT
                        UserRoles.RESET;
                        UserRoles.SETRANGE(UserRoles."Role ID",Memberof."Role ID");
                        IF UserRoles.FIND('-') THEN BEGIN
                           IF UserRoles."Permanent Payroll"=TRUE THEN
                              PermanentPayroll:=TRUE;
                           IF UserRoles."Contract Payroll"=TRUE THEN
                              ContractPayroll:=TRUE;
                        END;
                      UNTIL Memberof.NEXT=0;
                    END ELSE
                      ERROR('Invalid Login for Payroll');
                    IF  (PermanentPayroll=FALSE) AND (ContractPayroll=FALSE) THEN
                        ERROR('You Are NOT Allowed to Access the Payroll');*/
                    IF (PermanentPayroll = TRUE) AND (ContractPayroll = TRUE) THEN BEGIN
                        Both := TRUE;
                    END ELSE BEGIN
                        IF PermanentPayroll = TRUE THEN
                            EmpRecNew.SETRANGE(EmpRecNew.Permanent, TRUE);
                        IF ContractPayroll = TRUE THEN
                            EmpRecNew.SETRANGE(EmpRecNew.Permanent, FALSE);
                    END;

                end;
            }

            trigger OnAfterGetRecord()
            begin

                //EmpRecNew.RESET;
                PermanentPayroll := TRUE;
                ContractPayroll := TRUE;

                /*Memberof.RESET;
                Memberof.SETRANGE(Memberof."User ID",USERID);
                IF Memberof.FIND('-') THEN BEGIN
                  REPEAT
                    UserRoles.RESET;
                    UserRoles.SETRANGE(UserRoles."Role ID",Memberof."Role ID");
                    IF UserRoles.FIND('-') THEN BEGIN
                       IF UserRoles."Permanent Payroll"=TRUE THEN
                          PermanentPayroll:=TRUE;
                       IF UserRoles."Contract Payroll"=TRUE THEN
                          ContractPayroll:=TRUE;
                    END;
                  UNTIL Memberof.NEXT=0;
                END ELSE
                  ERROR('Invalid Login for Payroll');*/

                BankExists.RESET;
                IF PermanentPayroll = TRUE THEN
                    BankExists.SETRANGE(BankExists.Permanent, TRUE);

                IF ContractPayroll = TRUE THEN
                    BankExists.SETRANGE(BankExists.Permanent, FALSE);

                BankExists.SETRANGE(BankExists."Employee's Bank", "Employee Bank Account".Code);

                BankExists.SETRANGE(BankExists."Bank Branch", "Employee Bank Account"."Bank Branch No.");
                IF BankExists.FIND('-') THEN BEGIN
                    BankE := TRUE;
                END ELSE BEGIN
                    CurrReport.SKIP;
                END;

            end;

            trigger OnPreDataItem()
            begin

                PayPeriodText := "Employee Bank Account".GETFILTER("Pay Period Filter");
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

    trigger OnInitReport()
    begin
        IF user.GET(DATABASE.USERID) THEN BEGIN
            /* IF user."Allow Exemption Entry" = TRUE THEN BEGIN
            END ELSE
                ERROR('this module can only be accessed by HR staff') *///TODO
        END;
    end;

    trigger OnPreReport()
    begin
        GetPayPeriod;


        PayPeriodText1 := "Employee Bank Account".GETFILTER("Pay Period Filter");

        Datespecified := "Employee Bank Account".GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(Datespecified) THEN
            PayPeriodText := PayPeriod.Name;
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TaxableAmount: Decimal;
        IncomeTax: Decimal;
        NetPay: Decimal;
        RightBracket: Boolean;
        AccNo: Code[20];
        BankName: Text[50];
        Address: Text[40];
        City1: Text[30];
        EmployeeBank: Record "Employee Bank Account";
        BranchNo: Code[20];
        TotalNet: Decimal;
        TotalBank: Decimal;
        PayPeriodText: Text[30];
        PayPeriod: Record "Payroll Period";
        Datespecified: Date;
        PayPeriodText1: Text[30];
        BasicSalary: Decimal;
        BeginDate: Date;
        CoRec: Record "Control Information";
        CoName: Text[30];
        CompRec: Record "Human Resources Setup";
        ExcessRetirement: Decimal;
        relief: Decimal;
        CfMpr: Decimal;
        Counter: Integer;
        HseLimit: Decimal;
        TaxCode: Code[10];
        RetireCont: Decimal;
        retirecontribution: Decimal;
        InsuranceRelief: Decimal;
        InsuranceReliefText: Text[30];
        PayrollCodeunit: Codeunit Payroll;
        IncometaxNew: Decimal;
        NewRelief: Decimal;
        TaxablePayNew: Decimal;
        InsuranceReliefNew: Decimal;
        TaxChargedNew: Decimal;
        finalTax: Decimal;
        GrossPay: Decimal;
        TotalBenefits: Decimal;
        TaxablePay: Decimal;
        TotalQuarters: Decimal;
        "Employee Payroll": Record "Employee Payroll";
        AllCounter: Integer;
        AllTotalNet: Decimal;
        TerminalDues: Decimal;
        SpacePos: Integer;
        NetPayLength: Integer;
        AmountText: Text[30];
        DecimalText: Text[30];
        DecimalAMT: Decimal;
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
        NSSFDeduction: Decimal;
        EmpContrBenefit1: Decimal;
        OwnOcc: Decimal;
        LowInt: Decimal;
        EmployeeLedger: Record "CBSL Employee Ledger Entry";
        RoundedAmt: Decimal;
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        BankExists: Record "Employee Payroll";
        BankE: Boolean;
        Bank_ScheduleCaptionLbl: Label 'Bank Schedule';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        KBA_Branch_CodeCaptionLbl: Label 'KBA Branch Code';
        Period_TotalCaptionLbl: Label 'Period Total';
        Full_NamesCaptionLbl: Label 'Full Names';
        Net_PayCaptionLbl: Label 'Net Pay';
        TotalCaptionLbl: Label 'Total';
        user: Record "User Setup";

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
        /*  IF HRsetup."Payroll Rounding Precision" = 0 THEN
             ERROR('You must specify the rounding precision under HR setup');

         IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Nearest THEN
             PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '=');

         IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Up THEN
             PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '>');

         IF HRsetup."Payroll Rounding Type" = HRsetup."Payroll Rounding Type"::Down THEN
             PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '<'); *///TODO
    end;
}

