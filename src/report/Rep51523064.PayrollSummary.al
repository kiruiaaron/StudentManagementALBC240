

report 51523064 "Payroll Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Payroll Summary.rdlc';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = SORTING(Code, "Global Dimension No.") ORDER(Ascending) WHERE("Global Dimension No." = CONST(3));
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
                DataItemTableView = SORTING("No.") WHERE(Status = CONST(Active));
                RequestFilterFields = "No.", "Department Code", Permanent, "Posting Group", "Pay Period Filter";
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
                column(empName; "No." + ': ' + "First Name" + ' ' + "Middle Name" + ' ' + "Last Name")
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
                column(Counter_; counter)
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

                trigger OnAfterGetRecord()
                begin
                    //counter:=counter+1;
                    //NetPay:="Employee Payroll"."Total Allowances"+"Employee Payroll"."Total Deductions";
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

                    FOR i := 1 TO NoOfDeductions DO BEGIN
                        CLEAR(Allowances[i]);
                        CLEAR(Deductions[i]);
                    END;
                    OtherEarn := 0;
                    OtherDeduct := 0;
                    Totallowances := 0;
                    OtherDeduct := 0;
                    TotalDeductions := 0;
                    ReliefFxn := 0;
                    InsuranceRelief := 0;
                    NHIFRelief := 0;

                    FOR i := 1 TO NoOfEarnings DO BEGIN
                        Assignmat.RESET;
                        Assignmat.SETRANGE(Assignmat."Employee No", "Employee Payroll"."No.");
                        Assignmat.SETRANGE(Assignmat.Type, Assignmat.Type::Payment);
                        Assignmat.SETRANGE(Assignmat.Code, Earncode[i]);
                        Assignmat.SETRANGE(Assignmat."Payroll Period", DateSpecified);
                        IF Assignmat.FIND('-') THEN BEGIN
                            Assignmat.CALCSUMS(Amount);
                            Allowances[i] := Assignmat.Amount;
                            Totallowances := Totallowances + Allowances[i];
                            //AmountArray[i]:=Assignmat.Amount;
                        END;

                        /*IF Totallowances = 0 THEN
                        CurrReport.SKIP;*/

                    END;
                    OtherEarn := "Employee Payroll"."Total Allowances" - Totallowances;

                    FOR i := 1 TO NoOfDeductions DO BEGIN
                        Assignmat.RESET;
                        Assignmat.SETRANGE(Assignmat."Employee No", "Employee Payroll"."No.");
                        Assignmat.SETRANGE(Assignmat.Type, Assignmat.Type::Deduction);
                        Assignmat.SETRANGE(Assignmat.Code, deductcode[i]);
                        Assignmat.SETRANGE(Assignmat."Payroll Period", DateSpecified);
                        IF Assignmat.FIND('-') THEN BEGIN
                            Length := STRLEN(DedDesc[i]);
                            IF (Length - 13) >= 0 THEN BEGIN
                                Deductions[i] := ABS(Assignmat.Amount);
                                TotalDeductions := TotalDeductions + Deductions[i];
                            END
                            ELSE BEGIN
                                Deductions[i] := ABS(Assignmat.Amount);
                                TotalDeductions := TotalDeductions + Deductions[i];
                            END;
                        END;

                        /*IF TotalDeductions = 0 THEN
                        CurrReport.SKIP;*/
                    END;
                    OtherDeduct := ABS("Employee Payroll"."Total Deductions" + TotalDeductions);
                    //**************************************End of Excel Code




                    TerminalDues := 0;
                    //COUNTER:=COUNTER+1;
                    /*"Employee Payroll".RESET;
                    //"Employee Payroll".COPY(EmpRecNew);JK
                    "Employee Payroll".CALCFIELDS("Taxable Allowance","Tax Deductible Amount");
                    "Employee Payroll".CALCFIELDS("Total Allowances","Total Deductions");
                    "Employee Payroll".CALCFIELDS("Employee Payroll"."Total Savings");
                    "Employee Payroll".CALCFIELDS("Employee Payroll"."Cumm. Basic Pay");

                  //
                    {EmpRecNew.CALCFIELDS("Taxable Allowance","Tax Deductible Amount");
                    EmpRecNew.CALCFIELDS("Total Allowances","Total Deductions");
                    EmpRecNew.CALCFIELDS("Total Savings");
                    EmpRecNew.CALCFIELDS("Cumm. Basic Pay");}//JK
                  */
                    //MESSAGE('BeginDate =%1 DateSpecified =%2 ',BeginDate,DateSpecified);

                    IF BeginDate = DateSpecified THEN BEGIN
                        BasicSalary := "Employee Payroll"."Basic Pay";
                        // MESSAGE(FORMAT(BasicSalary));
                    END ELSE
                        BasicSalary := "Employee Payroll"."Cumm. Basic Pay";


                    // Terminal dues calculation
                    TerminalDues := 0;
                    Earn.RESET;
                    Earn.SETRANGE(Code, '009');
                    Earn.SETRANGE("Pay Period Filter", DateSpecified);
                    Earn.SETRANGE("Employee Filter", "No.");
                    //Earn.SETRANGE("Employee Filter",EmpRecNew."No."); JK
                    IF Earn.FIND('-') THEN
                        Earn.CALCFIELDS(Earn."Total Amount");
                    TerminalDues := Earn."Total Amount";

                    TaxableAmount := BasicSalary + "Employee Payroll"."Taxable Allowance";

                    IF (TaxableAmount = 0) THEN
                        CurrReport.SKIP;

                    counter := counter + 1;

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

                    // added to take care of pension limit

                    /* IF (ABS(EmpContrBenefit1) + ABS(NSSFDeduction)) > CompRec."Pension Limit Amount" THEN BEGIN
                        EmpContrBenefit1 := CompRec."Pension Limit Amount";
                        NSSFDeduction := 0;
                    END; *///TODO

                    //House Allowance and OtherAllowances
                    /*AssignMatrix.RESET;
                    Earn.RESET;
                    EarnAmount.RESET;
                    OtherAll:=0;
                    HouseAllNonpens:=0;
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     //IF AssignMatrix.Type=AssignMatrix.Type::Payment THEN BEGIN
                     Earn.SETRANGE(Earn.Code,AssignMatrix.Code);
                     Earn.SETRANGE("Non-Cash Benefit",FALSE); //JKN MARCH 2023
                      IF Earn.FIND('-') THEN BEGIN
                        EarnAmount.SETRANGE(EarnAmount."Employee No","Employee Payroll"."No.");
                        EarnAmount.SETRANGE(EarnAmount."Payroll Period",DateSpecified);
                        EarnAmount.SETRANGE(EarnAmount.Code,AssignMatrix.Code);
                        IF EarnAmount.FIND('-') THEN BEGIN
                         IF Earn."Is HouseAll/NonPensionable" = TRUE THEN BEGIN
                              HouseAllNonpens:= HouseAllNonpens+EarnAmount.Amount;
                         END;
                         IF Earn."Is HouseAll/NonPensionable" = FALSE THEN BEGIN
                          IF Earn.Arrear=FALSE THEN BEGIN
                           //IF Earn."Non-Cash Benefit"=FALSE THEN BEGIN
                             OtherAll:=OtherAll+EarnAmount.Amount;
                           END;
                          END;
                         END;
                        //END;
                      END;
                     //END;
                     UNTIL AssignMatrix.NEXT=0;
                    END;*/

                    //************************************* JKN MARCH 27 2023
                    OtherAll := 0;
                    HouseAllNonpens := 0;

                    //OtherAll
                    Earn.RESET;
                    Earn.SETRANGE(Earn."Non-Cash Benefit", FALSE);
                    Earn.SETRANGE(Earn."Is HouseAll/NonPensionable", FALSE);
                    IF Earn.FIND('-') THEN BEGIN
                        REPEAT
                            AssignMatrix.RESET;
                            AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                            AssignMatrix.SETRANGE(Type, AssignMatrix.Type::Payment);
                            AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                            AssignMatrix.SETRANGE(Code, Earn.Code);
                            IF AssignMatrix.FIND('-') THEN
                                REPEAT
                                    OtherAll := OtherAll + AssignMatrix.Amount;
                                UNTIL AssignMatrix.NEXT = 0;
                        UNTIL Earn.NEXT = 0;
                    END;

                    //House Allowance
                    Earn.RESET;
                    Earn.SETRANGE(Earn."Non-Cash Benefit", FALSE);
                    Earn.SETRANGE(Earn."Is HouseAll/NonPensionable", TRUE);
                    IF Earn.FIND('-') THEN BEGIN
                        REPEAT
                            AssignMatrix.RESET;
                            AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                            AssignMatrix.SETRANGE(Type, AssignMatrix.Type::Payment);
                            AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                            AssignMatrix.SETRANGE(Code, Earn.Code);
                            IF AssignMatrix.FIND('-') THEN
                                REPEAT
                                    HouseAllNonpens := HouseAllNonpens + AssignMatrix.Amount;
                                UNTIL AssignMatrix.NEXT = 0;
                        UNTIL Earn.NEXT = 0;
                    END;

                    //*************************************

                    //MESSAGE('Other Benefits =%1, House Pension =%2',OtherAll, HouseAllNonpens);

                    //Round Other allowances
                    //Changes from here
                    IF OtherAll > 0 THEN BEGIN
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


                    //End House Allowances and Other Allowances
                    // Terminal dues calculation
                    Earn.RESET;
                    Earn.SETRANGE(Code, '009');
                    Earn.SETRANGE("Pay Period Filter", DateSpecified);
                    //Earn.SETRANGE("Employee Filter",EmpRecNew."No."); JK
                    Earn.SETRANGE("Employee Filter", "No.");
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
                    //MESSAGE('Other Benefits =%1',OtherAll);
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

                    //Insert Tax Relief-25th Sep 2022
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
                            ReliefFxn := AssignMatrix.Amount
                        ELSE
                            ReliefFxn := "Employee Payroll"."Tax Relief Amount";
                    END;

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
                    //***********************************************************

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

                    //relief:=NewRelief+InsuranceReliefNew; // new modification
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

                    //TotalDeductions:=TotalDeductions+IncomeTax+EmpRecNew."Total Deductions"+DeductRounded; JK
                    TotalDeductions := TotalDeductions + IncomeTax + "Total Deductions" + DeductRounded;

                    TotalBasicDept := TotalBasicDept + "Basic Pay";
                    TotalBasic := TotalBasic + BasicSalary + TerminalDues;
                    DeptTotBasic := DeptTotBasic + BasicSalary + TerminalDues;
                    TotalAllowance := TotalAllowance + "Total Allowances";
                    TotalTaxDeduct := TotalTaxDeduct + ABS("Tax Deductible Amount");
                    TotalTaxDeductDept := TotalTaxDeductDept + "Tax Deductible Amount";
                    DeptIncomeTax := DeptIncomeTax + IncomeTax;
                    //DeptTotalDeductions:=DeptTotalDeductions+EmpRecNew."Total Deductions";

                    DeptTotalDeductions := DeptTotalDeductions + IncomeTax + "Total Deductions" + DeductRounded;

                    DeptNetPay := DeptNetPay + NetPay;
                    DeptTaxableIncome := DeptTaxableIncome + TaxableAmount;
                    TotalSavings := TotalSavings + "Total Savings";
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
                    DeptGrossPay := DeptGrossPay + BasicSalary + "Total Allowances";//+ABS(BonusArrears);
                    TotGrossPay := TotGrossPay + BasicSalary + "Total Allowances";//+ABS(BonusArrears);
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


                    counter := 1;


                    IF PrintToExcel THEN
                        MakeExcelDataBody;

                end;

                trigger OnPostDataItem()
                begin
                    IF PrintToExcel THEN BEGIN
                        MakeExcelFooter;
                        CreateExcelbook;
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    LastFieldNo := FIELDNO("No.");
                    IF DateSpecified = BeginDate THEN
                        EmpRecNew.SETRANGE(Status, EmpRecNew.Status::Active);

                    //EmpRecNew.RESET;
                    PermanentPayroll := FALSE;
                    ContractPayroll := FALSE;

                    IF UserSetup.GET(USERID) THEN BEGIN
                        /* IF UserSetup."Permanent Payroll" = TRUE THEN
                            PermanentPayroll := TRUE;
                        IF UserSetup."Contract Payroll" = TRUE THEN
                            ContractPayroll := TRUE; *///TODO
                    END ELSE
                        ERROR('Invalid Login for Payroll');

                    IF (PermanentPayroll = FALSE) AND (ContractPayroll = FALSE) THEN
                        ERROR('You Are NOT Allowed to Access the Payroll');
                    IF (PermanentPayroll = TRUE) AND (ContractPayroll = TRUE) THEN BEGIN
                        Both := TRUE;
                    END ELSE BEGIN
                        IF PermanentPayroll = TRUE THEN
                            SETRANGE(Permanent, TRUE);
                        IF ContractPayroll = TRUE THEN
                            SETRANGE(Permanent, FALSE);
                    END;

                    //TODO CurrReport.CREATETOTALS(Allowances, Deductions, OtherEarn, OtherDeduct, NetPay, "Employee Payroll"."Total Deductions");
                    HRSetup.GET;
                    MakeExcelHeader;
                end;
            }

            trigger OnPreDataItem()
            begin
                //---------->Get Earnings Details in Array Format
                ETotals := 0;
                ETotals1 := 0;
                ETotals2 := 0;
                ETotals3 := 0;
                //MESSAGE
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

    trigger OnPreReport()
    begin
        GetPayPeriod;
        DateSpecified := EmpRecNew.GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN
            PayPeriodText := PayPeriod.Name;

        EarnRec.RESET;
        //EarnRec.SETRANGE("Show on Report",TRUE);
        NoOfEarnings := EarnRec.COUNT;
        IF EarnRec.FIND('-') THEN
            REPEAT
                i := i + 1;
                Earncode[i] := EarnRec.Code;
                EarnDesc[i] := EarnRec.Description;
            UNTIL EarnRec.NEXT = 0;


        DedRec.RESET;
        //DedRec.SETRANGE("Show on report",TRUE);
        NoOfDeductions := DedRec.COUNT;
        IF DedRec.FIND('-') THEN
            REPEAT
                j := j + 1;
                deductcode[j] := DedRec.Code;
                DedDesc[j] := DedRec.Description;
            UNTIL DedRec.NEXT = 0;
    end;

    var
        Allowances: array[500] of Decimal;
        Deductions: array[500] of Decimal;
        EarnRec: Record Earnings;
        DedRec: Record Deductions;
        Earncode: array[500] of Code[10];
        deductcode: array[100] of Code[10];
        EarnDesc: array[500] of Text[150];
        DedDesc: array[500] of Text[150];
        i: Integer;
        j: Integer;
        Assignmat: Record "Assignment Matrix";
        DateSpecified: Date;
        Totallowances: Decimal;
        TotalDeductions: Decimal;
        OtherEarn: Decimal;
        OtherDeduct: Decimal;
        counter: Integer;
        HRSetup: Record "Human Resources Setup";
        NetPay: Decimal;
        Payroll: Codeunit Payroll;
        ExcelBuf: Record 370 temporary;
        PrintToExcel: Boolean;
        NoOfEarnings: Integer;
        NoOfDeductions: Integer;
        Length: Integer;
        PG: Code[20];
        Dpt: Code[20];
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
        "////////**************************": Integer;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TaxableAmount: Decimal;
        IncomeTax: Decimal;
        RightBracket: Boolean;
        TotalTaxable: Decimal;
        TotalTax: Decimal;
        TotalNetPay: Decimal;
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
        UserSetup: Record "User Setup";
        Code1: Code[10];
        Desc: Text;
        "//*******************": Integer;
        ReliefFxn: Decimal;
        NHIFRelief: Decimal;

    procedure CreateExcelbook()
    begin
        //ExcelBuf.CreateBookAndOpenExcel('', text001, '', '', USERID);
        //TODO  ExcelBuf.GiveUserControl;
        ERROR('');
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('Employee No', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employee Name', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Basic Pay', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        FOR i := 1 TO NoOfEarnings DO BEGIN
            ExcelBuf.AddColumn(EarnDesc[i], FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        END;
        ExcelBuf.AddColumn('Gross Amount', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        FOR i := 1 TO NoOfDeductions DO BEGIN
            ExcelBuf.AddColumn(DedDesc[i], FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        END;
        ExcelBuf.AddColumn('Statutory Deductions', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Deductions', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Net Pay', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ', MAXSTRLEN(BlankFiller), ' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn("Employee Payroll"."No.", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Employee Payroll"."First Name" + ' ' + "Employee Payroll"."Middle Name" + ' ' + "Employee Payroll"."Last Name", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(BasicSalary + TerminalDues, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        FOR i := 1 TO NoOfEarnings DO BEGIN
            ExcelBuf.AddColumn(Allowances[i], FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        END;
        ExcelBuf.AddColumn(BasicSalary + BonusArrears + HouseAllNonpens + OtherAll + TerminalDues, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        FOR i := 1 TO NoOfDeductions DO BEGIN
            ExcelBuf.AddColumn(Deductions[i], FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        END;
        ExcelBuf.AddColumn(StatutoryDed, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ABS(IncomeTax + "Employee Payroll"."Total Deductions" + "Employee Payroll"."Total Savings"), FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(NetPay, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuf."Cell Type"::Number);
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN
            PayPeriodText := PayPeriod.Name;
        BeginDate := PayPeriod."Starting Date";
    end;
}

