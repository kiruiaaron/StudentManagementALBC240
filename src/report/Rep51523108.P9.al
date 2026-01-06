report 51523108 P9
{
    DefaultLayout = RDLC;
    RDLCLayout = './P9.rdlc';

    dataset
    {
        dataitem(DataItem7528;"Employee Payroll")
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Ascending);
            RequestFilterFields = "No.","Department Code";
            column(First_Name________Middle_Name_;"First Name"+ ' '+"Middle Name")
            {
            }
            column(Employee__Last_Name_;"Last Name")
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(Company_Name;Company.Name)
            {
            }
            column(Company_Pin;Company."Company P.I.N")
            {
            }
            column(V30__;'30%')
            {
            }
            column(Actual_;'Actual')
            {
            }
            column(Fixed_;'Fixed')
            {
            }
            column(Employee__PIN_Number_;"P.I.N")
            {
            }
            column(FORMAT_StringDate_0___year4___;FORMAT(StringDate,0,'<year4>'))
            {
            }
            column(CoPin;CoPin)
            {
            }
            column(Employee_Employee__No__;"No.")
            {
            }
            column(Employers_Name_Caption;Employers_Name_CaptionLbl)
            {
            }
            column(Employee_s_Main_Name_Caption;Employee_s_Main_Name_CaptionLbl)
            {
            }
            column(Employee_s_Other_Names_Caption;Employee_s_Other_Names_CaptionLbl)
            {
            }
            column(Employers_PIN_Caption;Employers_PIN_CaptionLbl)
            {
            }
            column(Employee_s_PIN_Caption;Employee_s_PIN_CaptionLbl)
            {
            }
            column(MonthCaption;MonthCaptionLbl)
            {
            }
            column(Gross_SalaryCaption;Gross_SalaryCaptionLbl)
            {
            }
            column(BenefitsCaption;BenefitsCaptionLbl)
            {
            }
            column(QuartersCaption;QuartersCaptionLbl)
            {
            }
            column(Total_A_B_CCaption;Total_A_B_CCaptionLbl)
            {
            }
            column(Defined_Contribution_Retr__SchemeCaption;Defined_Contribution_Retr__SchemeCaptionLbl)
            {
            }
            column(Taxable_AmountCaption;Taxable_AmountCaptionLbl)
            {
            }
            column(Personal_ReliefCaption;Personal_ReliefCaptionLbl)
            {
            }
            column(P_A_Y_E_TAXCaption;P_A_Y_E_TAXCaptionLbl)
            {
            }
            column(KENYA_REVENUE_AUTHORITYCaption;KENYA_REVENUE_AUTHORITYCaptionLbl)
            {
            }
            column(INCOME_TAX_DEPARTMENTCaption;INCOME_TAX_DEPARTMENTCaptionLbl)
            {
            }
            column(INCOME_TAX_DEDUCTION_CARD_YEAR_Caption;INCOME_TAX_DEDUCTION_CARD_YEAR_CaptionLbl)
            {
            }
            column(Tax_ChargedCaption;Tax_ChargedCaptionLbl)
            {
            }
            column(Owner_OccupiedCaption;Owner_OccupiedCaptionLbl)
            {
            }
            column(Retr__Contribution__Caption;Retr__Contribution__CaptionLbl)
            {
            }
            column(ACaption;ACaptionLbl)
            {
            }
            column(BCaption;BCaptionLbl)
            {
            }
            column(CCaption;CCaptionLbl)
            {
            }
            column(DCaption;DCaptionLbl)
            {
            }
            column(F__Standard_Amount_Caption;F__Standard_Amount_CaptionLbl)
            {
            }
            column(G___Lowest_of_E_F_Caption;G___Lowest_of_E_F_CaptionLbl)
            {
            }
            column(HCaption;HCaptionLbl)
            {
            }
            column(ICaption;ICaptionLbl)
            {
            }
            column(JCaption;JCaptionLbl)
            {
            }
            column(KCaption;KCaptionLbl)
            {
            }
            column(LCaption;LCaptionLbl)
            {
            }
            column(MCaption;MCaptionLbl)
            {
            }
            column(NCaption;NCaptionLbl)
            {
            }
            column(OCaption;OCaptionLbl)
            {
            }
            column(ECaption;ECaptionLbl)
            {
            }
            column(IMPORTANT;IMPORTANT)
            {
            }
            column(UseP9A_a;"UseP9A(a)")
            {
            }
            column(UseP9A_b;"UseP9A(b)")
            {
            }
            column(Two_a;"2(a)")
            {
            }
            column(Two_b;"2(b)")
            {
            }
            column(Two_c;"2(c)")
            {
            }
            column(Two_d;"2(d)")
            {
            }
            column(Two_e;"2(e)")
            {
            }
            column(Two_f;"2(f)")
            {
            }
            column(Two_b_1;"2(b)(i)")
            {
            }
            column(Two_b_2;"2(b)(ii)")
            {
            }
            column(CompletionByEmployerLbl;CompletionByEmployerLbl)
            {
            }
            column(Use_P9A_1;"1_Use_P9A")
            {
            }
            column(b_Attach;b_Attach)
            {
            }
            column(InterestCaption;InterestCaptionLbl)
            {
            }
            column(Column_D_GCaption;Column_D_GCaptionLbl)
            {
            }
            column(Occupied_InterestCaption;Occupied_InterestCaptionLbl)
            {
            }
            column(Non_CashCaption;Non_CashCaptionLbl)
            {
            }
            column(Value_OfCaption;Value_OfCaptionLbl)
            {
            }
            column(Personal_File_No_Caption;Personal_File_No_CaptionLbl)
            {
            }
            column(Insurance_ReliefCaption;Insurance_ReliefCaptionLbl)
            {
            }
            dataitem(DataItem7560;"Payroll Period")
            {
                DataItemTableView = SORTING("Starting Date")
                                    ORDER(Ascending);
                column(Payroll_PeriodX1_Name;Name)
                {
                }
                column(BenefitsVar;BenefitsVar)
                {
                }
                column(QuartersVar;QuartersVar)
                {
                }
                column(Employee__Taxable_Allowance__Employee__Cumm__Basic_Pay__BenefitsVar_QuartersVar;EmployeePayroll."Taxable Allowance"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)
                {
                }
                column(RetirementVar;ABS(RetirementVar))
                {
                }
                column(TaxableAmount;TaxableAmount)
                {
                }
                column(Relief;ROUND(Relief,1))
                {
                }
                column(InsuranceRelief;ROUND(InsTaxReleif,1))
                {
                }
                column(ABS_Employee__Cumm__PAYE__;ABS(PAYE))
                {
                }
                column(PensionLimit;PensionLimit)
                {
                }
                column(Employee__Total_Allowances_;EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Taxable Allowance")
                {
                }
                column(ABS_Employee__Cumm__PAYE___Relief_InsuranceRelief;ROUND((ABS(IncomeTax)),1))
                {
                }
                column(ABS_OccupierVar_;ABS(OccupierVar))
                {
                }
                column(V30PerPension_;ROUND(((EmployeePayroll."Total Allowances"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)*30/100),1))
                {
                }
                column(ABS_DefinedContrMin__ABS_OccupierVar_;ABS(DefinedContrMin)+ABS(OccupierVar))
                {
                }
                column(TotBasic;TotBasic)
                {
                }
                column(TotalBenefits;TotalBenefits)
                {
                }
                column(TotQuarter;TotQuarter)
                {
                }
                column(TotGross;TotGross)
                {
                }
                column(V30PerPension__Control188;InsuranceRelief)
                {
                }
                column(ABS_RetirementVar_;ABS(RetirementVar))
                {
                }
                column(TaxableAmount_Control196;TaxableAmount)
                {
                }
                column(ABS_Employee__Cumm__PAYE___Relief_InsuranceRelief_Control198;ABS(EmployeePayroll."Cumm. PAYE")+Relief+InsuranceRelief)
                {
                }
                column(Relief_Control200;Relief)
                {
                }
                column(InsuranceRelief_Control202;InsuranceRelief)
                {
                }
                column(ABS_Employee__Cumm__PAYE___Control204;ABS(EmployeePayroll."Cumm. PAYE"))
                {
                }
                column(OccupierVar;OccupierVar)
                {
                }
                column(TotRet;TotRet)
                {
                }
                column(ABS_Employee__Cumm__PAYE___Control164;ABS(EmployeePayroll."Cumm. PAYE"))
                {
                }
                column(TaxableAmount_Control166;TaxableAmount)
                {
                }
                column(P9A_s;'P9A')
                {
                }
                column(PensionLimit_Control1000000000;PensionLimit)
                {
                }
                column(TotP_;ABS(TotPound))
                {
                }
                column(TotPAYEE_;ABS(TotPAYE))
                {
                }
                column(CERTIFICATE_OF_PAY_AND_TAXCaption;CERTIFICATE_OF_PAY_AND_TAXCaptionLbl)
                {
                }
                //TODO column(DataItem137;NAME_________________________________________________________________________________________________________________________Lbl)
                // {
                // }
                //TODO column(DataItem138;ADDRESS______________________________________________________________________________________________________________________Lbl)
                // {
                // }
                //TODO column(DataItem139;SIGNATURE____________________________________________________________________________________________________________________Lbl)
                // {
                // }
                //TODO column(DataItem140;DATE___STAMP_________________________________________________________________________________________________________________Lbl)
                // {
                // }
                column(NAMES_OF_MORTGAGE_FINANCIAL_INSTITUTIONCaption;NAMES_OF_MORTGAGE_FINANCIAL_INSTITUTIONCaptionLbl)
                {
                }
                column(EmptyStringCaption;EmptyStringCaptionLbl)
                {
                }
                //TODO column(DataItem146;L_R__NO__OF_OWNER_OCCUPIED_HOUSE__________________________________________________________________________________________CapLbl)
                // {
                // }
                //TODO column(DataItem147;DATE_OF_OCCUPATION________________________________________________________________________________________________________CapLbl)
                // {
                // }
                column(TOTALSCaption;TOTALSCaptionLbl)
                {
                }
                column(V1__Date_employee_commenced_if_during_the_year_______________________________________________Caption;V1__Date_employee_commenced_if_during_the_year_______________________________________________CaptionLbl)
                {
                }
                column(Name_and_address_of_old_employer__________________________________________________________________Caption;Name_and_address_of_old_employer__________________________________________________________________CaptionLbl)
                {
                }
                //TODO column(DataItem33;V2__Date_left_if_during_the_year____________________________________________________________________________________CaptionLbl)
                // {
                // }
                column(Name_and_address_of_new_employer_________________________________________________________________Caption;Name_and_address_of_new_employer_________________________________________________________________CaptionLbl)
                {
                }
                //TODO column(V3__Where_housing_is_provided_State_monthly_rent______________________________________________Caption;V3__Where_housing_is_provided_State_monthly_rent______________________________________________CaptionLbl)
                // {
                // }
                //TODO column(DataItem37;V4__Where_any_of_the_pay_relates_to_a_period_other_than_this_year_e_g_gratuity__give_details___________Lbl)
                // {
                // }
                column(YearCaption;YearCaptionLbl)
                {
                }
                column(Amount_Kenya_Pounds_Caption;Amount_Kenya_Pounds_CaptionLbl)
                {
                }
                column(Tax__Shs_Caption;Tax__Shs_CaptionLbl)
                {
                }
                column(Reference_No________________________________________________________Caption;Reference_No________________________________________________________CaptionLbl)
                {
                }
                column(TOTAL_TAX__COL_M__KshsCaption;TOTAL_TAX__COL_M__KshsCaptionLbl)
                {
                }
                column(TOTAL_CHARGEABLE_PAY__COL_H__KshsCaption;TOTAL_CHARGEABLE_PAY__COL_H__KshsCaptionLbl)
                {
                }
                column(Payroll_PeriodX1_Starting_Date;"Starting Date")
                {
                }
                column(Payroll_PeriodX1_P_A_Y_E;"P.A.Y.E")
                {
                }
                column(M;ROUND(M,1))
                {
                }
                column(ShifAmnt_;ROUND(ABS(SHIFAmnt),1))
                {
                }
                column(HSLevyAmnt_;ROUND(ABS(HSLevyAmnt),1))
                {
                }

                trigger OnAfterGetRecord()
                begin
                    
                     TaxableAmount:=0;
                    
                    
                     IF "Close Pay" THEN
                     BEGIN
                      EmployeePayroll.SETRANGE("Pay Period Filter","Starting Date");
                      EmployeePayroll.CALCFIELDS("Taxable Allowance","Tax Deductible Amount","Total Allowances");
                      EmployeePayroll.CALCFIELDS(EmployeePayroll."Taxable Allowance","Tax Deductible Amount");
                      EmployeePayroll.CALCFIELDS("Total Allowances","Total Deductions");
                      EmployeePayroll.CALCFIELDS("Total Savings",BfMpr);
                      EmployeePayroll.CALCFIELDS("Cumm. Basic Pay","Retirement Contribution","Home Savings");
                      EmployeePayroll.CALCFIELDS("Cumulative Quarters","Benefits-Non Cash","Owner Occupier");
                     END;
                    
                    
                    //JKN 25th April 2020
                    CompRec.GET;
                    IF "Starting Date" < CompRec."PayeeRates DateChange" THEN
                    Relief:=ROUND(CompRec."Tax Relief Amount",0.01)
                    ELSE
                    Relief:=ROUND(EmployeePayroll."Tax Relief Amount",0.01);
                    //JKN 25th April 2020
                     //Relief:=EmployeePayroll."Tax Relief Amount"; //JKN 25th April 2020
                    
                     TaxableAmount:=EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Taxable Allowance";
                     IF EmployeePayroll."Housed by Employer"  THEN
                      BEGIN
                       WITH EmployeePayroll DO
                        CASE Housing OF
                          Housing::Ordinary:
                             EmployeePayroll."Total Quarters":=0.15*TaxableAmount;
                          Housing::Directors:
                             EmployeePayroll."Total Quarters":=0.15*TaxableAmount;
                          Housing::Agricultural:
                             EmployeePayroll."Total Quarters":=0.1*TaxableAmount;
                        END;
                      END;
                      HRSetup.GET;
                      HseLimit:=HRSetup."Housing Earned Limit";
                      IF ((TaxableAmount > HseLimit) AND (EmployeePayroll."Total Quarters">0)) THEN
                      BEGIN
                        IF EmployeePayroll."Employer Rent" THEN
                         IF EmployeePayroll."House Rent" > EmployeePayroll."Total Quarters" THEN
                          EmployeePayroll."Total Quarters":=EmployeePayroll."House Rent"
                         ELSE
                          EmployeePayroll."Total Quarters":=EmployeePayroll."Total Quarters"
                        ELSE
                        EmployeePayroll."Total Quarters":=EmployeePayroll."Total Quarters"-EmployeePayroll."House Rent";
                      END;
                     TaxableAmount:=TaxableAmount+EmployeePayroll."Cumulative Quarters"+EmployeePayroll."Tax Deductible Amount";
                     HRSetup.GET;
                    
                    IF "Starting Date" < 20241201D THEN
                      PensionLimit:=20000 ELSE
                     PensionLimit:=HRSetup."Pension Limit Amount";
                    
                    //JKN 25th April 2020
                    //IF EndDate < HRSetup."PayeeRates DateChange" THEN
                      //TaxCode:= 'OLDPAYEE'
                    //ELSE
                    //TaxCode:=HRSetup."Tax Table";
                    //JKN 25th April 2020
                    
                     //TaxCode:=HRSetup."Tax Table";//JKN 25th April 2020
                    
                    
                    //JKN 1st Feb 2021
                    IF "Starting Date" < HRSetup."PayeeRates DateChange" THEN
                      TaxCode:= 'OLDPAYEE'
                    ELSE
                    IF ("Starting Date" > HRSetup."PayeeRates DateChange") AND ("Starting Date" < CompRec."PayeeRates DateRevert") THEN
                      TaxCode:= 'COPAYEE'
                    ELSE
                    TaxCode:=HRSetup."Tax Table";
                    //JKN 1st Feb 2021
                    
                    //Added for PAYEE 2017 JKN 16thNov 2017
                    DateSpecified:="Starting Date";
                    IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
                    TaxCode:='2017PAYEE';
                    
                    //Added for PAYEE 2021 JKN 16th Aug 2023
                    IF (DateSpecified>=20210101D) AND  (DateSpecified<=20230630D) THEN
                    TaxCode:='PAYEE21';
                    
                    
                     EmployeePayroll."Total Quarters":=ROUND(EmployeePayroll."Total Quarters",0.1,'>');
                    //Checking for Pension Limit to allow for tax
                     retirecontribution:=0;
                     retirecontribution:=-EmployeePayroll."Retirement Contribution";
                     IF EmployeePayroll."Retirement Contribution" > CompRec."Pension Limit Amount" THEN
                      BEGIN
                        ExcessRetirement:=retirecontribution-CompRec."Pension Limit Amount";
                        TaxableAmount:=TaxableAmount+ExcessRetirement
                      END;
                    
                    //END----Checking for pension Limit
                    
                    IF "Close Pay" THEN
                     BEGIN
                      QuartersVar:=ROUND(EmployeePayroll."Cumulative Quarters",0.1,'>');
                      BenefitsVar:=EmployeePayroll."Benefits-Non Cash";
                      OccupierVar:=EmployeePayroll."Owner Occupier";
                      RetirementVar:=EmployeePayroll."Retirement Contribution";
                     END
                    ELSE
                     BEGIN
                      QuartersVar:=0;
                      BenefitsVar:=0;
                      OccupierVar:=0;
                      RetirementVar:=0;
                      EmployeePayroll."Cumm. Basic Pay":=0;
                      EmployeePayroll."Total Allowances":=0;
                      TaxableAmount:=0;
                      TaxablePound:=0;
                      PensionLimit:=0;
                      Relief:=0;
                     END;
                    
                    //JKN 25th April 2020
                    CompRec.GET;
                    IF "Starting Date" < CompRec."PayeeRates DateChange" THEN
                    Relief:=ROUND(CompRec."Tax Relief Amount",0.01)
                    ELSE BEGIN
                      AssignMatrix.RESET; //JKN 13th Jan 2023
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                      AssignMatrix.SETRANGE(AssignMatrix."Tax Relief",TRUE);
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",StringDate,EndDate);
                      IF AssignMatrix.FIND('-') THEN
                      Relief:=AssignMatrix.Amount
                      ELSE
                       Relief:=ROUND(EmployeePayroll."Tax Relief Amount",0.01);
                       //JKN 25th April 2020
                    END;
                    //Relief:=ROUND("Employee Payroll"."Tax Relief Amount",0.01);
                    //JKN 25th April 2020
                    
                    //Added for PAYEE 2017 JKN 16thNov 2017
                    IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
                    Relief:=1280;
                    
                    
                     //Relief:="Employee Payroll"."Tax Relief Amount"; //JKN 25th April 2020
                     TaxableAmount:=ROUND(TaxableAmount,1,'>');
                     IF TaxableAmount=0 THEN
                     BEGIN
                      Relief:=0;
                      PensionLimit:=0;
                     END;
                    
                    /*Jack touched here again*/
                    /*Essence ensure that the amount to be deducted is the correct amount*/
                     //*********************************
                    /*Jack has made changes from this point*/
                    /*variables added E1 E2 E3*/
                    E1:=(EmployeePayroll."Total Allowances"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)*30/100;
                    E2:=ABS(RetirementVar);
                    E3:=PensionLimit;
                    /*Check amongst the values which one is the lowest*/
                    IF E1>E2 THEN/*E1 is greater than E2 then check E2 and E3*/
                     BEGIN
                       IF E2 > E3 THEN/*Take E3 to be the lowest*/
                         BEGIN
                           /*E3 is the lowest*/
                           DefinedContrMin:=E3;
                         END
                       ELSE /*E2 is lesser than E3 an lesser than E1*/
                         BEGIN
                            /*Take E2*/
                            DefinedContrMin:=E2;
                         END;
                     END
                    ELSE IF E1<E2 THEN /*Check E1 Against E3*/
                     BEGIN
                       /*Check if E1 is lesser than E3*/
                        IF E1 <> E3 THEN
                          BEGIN
                            /*Take E1*/
                            DefinedContrMin:=E1;
                          END;
                     END;
                    //***********************************
                    TaxableAmount:=(EmployeePayroll."Taxable Allowance"+EmployeePayroll."Cumm. Basic Pay") ;
                    TaxableAmount:=TaxableAmount +(BenefitsVar+QuartersVar);
                    
                    /*IF "Employee Payroll"."KCA Secondary Employer"=TRUE THEN
                    TaxableAmount:=TaxableAmount
                    ELSE
                    TaxableAmount:=TaxableAmount- DefinedContrMin;*///Removed May 2025
                    
                    
                     //Change Taxable Amount for Secondary Employees to be inclusive of Deductable Allowance - 29th Aug 2023 JKN //Changed again in Dec 2024
                     IF EmployeePayroll."KCA Secondary Employer" THEN BEGIN
                     EmpDeductAmnt:=EmployeePayroll."Tax Deductible Amount"+retirecontribution;
                     TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"+EmpDeductAmnt;
                     END ELSE BEGIN
                     EmpDeductAmnt:=EmployeePayroll."Tax Deductible Amount";
                     TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"+EmpDeductAmnt;
                     END;
                    
                    
                    GetTaxBracket(TaxableAmount);
                    
                    //Define Earnin  InsTaxReleif
                          InsTaxReleif:=0;
                          /*AssignMatrix.RESET;
                          AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                          AssignMatrix.SETRANGE(AssignMatrix."Payroll Period","Starting Date");
                          IF AssignMatrix.FIND('-') THEN BEGIN
                            REPEAT
                              Earnin.RESET;
                              Earnin.SETRANGE(Earnin.Code,AssignMatrix.Code);
                               IF Earnin.FIND('-') THEN BEGIN
                               IF Earnin."Insurance Relief"=TRUE THEN BEGIN
                                InsTaxReleif:=InsTaxReleif+ABS(AssignMatrix.Amount);
                               END;
                              END;
                            UNTIL AssignMatrix.NEXT=0;
                          END;*/
                             //JKN May 24
                            Earn.RESET;
                            Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Insurance Relief");
                            Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                            IF Earn.FIND('-') THEN BEGIN
                              AssignMatrix.RESET;
                              AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                              AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                              AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                              AssignMatrix.SETRANGE(Code,Earn.Code);
                              IF AssignMatrix.FIND('-') THEN
                              InsTaxReleif:=AssignMatrix.Amount;
                            END;
                    
                            NHIFRelief:=0;
                            Earn.RESET;
                            Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"NHIF Relief");
                            Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                            IF Earn.FIND('-') THEN BEGIN
                              AssignMatrix.RESET;
                              AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                              AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                              AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                              AssignMatrix.SETRANGE(Code,Earn.Code);
                              IF AssignMatrix.FIND('-') THEN
                              NHIFRelief:=AssignMatrix.Amount;
                            END;
                    
                            SHARelief:=0;
                            Earn.RESET;
                            Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"SHIF Relief");
                            Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                            IF Earn.FIND('-') THEN BEGIN
                              AssignMatrix.RESET;
                              AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                              AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                              AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                              AssignMatrix.SETRANGE(Code,Earn.Code);
                              IF AssignMatrix.FIND('-') THEN
                             SHARelief:=AssignMatrix.Amount;
                            END;
                    
                          //JKN May 24th 2024 JKN HSLevy Relief
                          HSLevyrelief:=0;
                          Earn.RESET;
                          Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"HSLevy Relief");
                          Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                          IF Earn.FIND('-') THEN BEGIN
                            AssignMatrix.RESET;
                            AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                            AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                            AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                            AssignMatrix.SETRANGE(Code,Earn.Code);
                            IF AssignMatrix.FIND('-') THEN
                            HSLevyrelief:=AssignMatrix.Amount;
                          END;
                    
                        //JKN May 24th 2025 JKN SHIFAmnt
                            SHIFAmnt:=0;
                            Deduct.RESET;
                            Deduct.SETRANGE(Code,'902');
                            IF Deduct.FIND('-') THEN BEGIN
                              AssignMatrix.RESET;
                              AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                              AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Deduction);
                              AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                              AssignMatrix.SETRANGE(Code,Deduct.Code);
                              IF AssignMatrix.FIND('-') THEN
                             SHIFAmnt:=AssignMatrix.Amount;
                            END;
                    
                          //JKN May 24th 2024 JKN HSLevyAmnt
                          HSLevyAmnt:=0;
                          Deduct.RESET;
                          Deduct.SETRANGE(Code,'899');
                          IF Deduct.FIND('-') THEN BEGIN
                            AssignMatrix.RESET;
                            AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                            AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Deduction);
                            AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
                            AssignMatrix.SETRANGE(Code,Deduct.Code);
                            IF AssignMatrix.FIND('-') THEN
                            HSLevyAmnt:=AssignMatrix.Amount;
                          END;
                    
                     IF (FORMAT("Starting Date",0,'<month>')) <> '1' THEN
                     BEGIN
                     EmployeePayroll.SETRANGE("Pay Period Filter",CALCDATE('-1M',"Starting Date"));
                     EmployeePayroll.CALCFIELDS(BfMpr);
                     PAYE:=IncomeTax+Relief+InsTaxReleif+NHIFRelief;//+EmployeePayroll.BfMpr; ---Kimanthi Added Insurance Tax releif and commented BfMpr
                     EmployeePayroll.SETRANGE("Pay Period Filter","Starting Date");
                     END
                     ELSE
                     PAYE:=IncomeTax+Relief+InsTaxReleif+NHIFRelief;
                      PAYE:= IncomeTax+ABS(InsuranceRelief)+ABS(NHIFRelief)+ABS(HSLevyrelief)+ABS(SHARelief); //JKN Feb 2023 Removed 8th Aug 2024
                    
                    
                     IF PAYE > 0 THEN
                     PAYE:=0;
                     // PARTTIME
                     IF ((EmployeePayroll."Posting Group"='PARTTIME STAFF') AND ("Starting Date" <= 20230601D)) THEN
                      PAYE:=(EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Taxable Allowance"+QuartersVar+BenefitsVar)*0.3;
                       IF (EmployeePayroll."Posting Group"='PARTTIME STAFF') THEN
                      PAYE:=(EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Taxable Allowance"+QuartersVar+BenefitsVar)*0.35;
                    
                    /*****Calculate the totals*******************************/
                    TotBasic:=TotBasic+EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Taxable Allowance";
                     TotNonQuarter:=TotQuarter+EmployeePayroll."Total Allowances";
                     TotQuarter:=TotQuarter+QuartersVar;
                     TotGross:=TotGross+EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Taxable Allowance"+QuartersVar+BenefitsVar;
                     TotPercentage:=TotPercentage + ((30/100)* (EmployeePayroll."Cumm. Basic Pay"+EmployeePayroll."Total Allowances"+
                    QuartersVar
                       +BenefitsVar));
                     TotActual:=TotActual+RetirementVar;
                     TotFixed:=TotFixed+PensionLimit;
                     TotTaxable:=TotTaxable+TaxableAmount;
                     TotTax:=TotTax+IncomeTax;
                     TotRelief:=TotRelief+Relief;
                     TotPAYE:=TotPAYE+PAYE;
                     grandPAYE:=grandPAYE+PAYE;
                     TotOcc:=TotOcc+ABS(OccupierVar);
                     //TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                     TaxablePound:=TaxableAmount/20;
                     TaxablePound:=ROUND(TaxablePound,1,'<');
                     TotPound:=TotPound+TaxablePound;
                     TotalBenefits:=TotalBenefits+BenefitsVar;
                     DefinedContrMin:=RetirementVar;
                     NoOfMonths:=NoOfMonths+1;
                    //Changed By Jack Just remove comments TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                     TotInsReleif:=TotInsReleif+InsTaxReleif;
                    /*Jack has made changes from this point*/
                    /*variables added E1 E2 E3*/
                    E1:=(EmployeePayroll."Total Allowances"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)*30/100;
                    E2:=ABS(RetirementVar);
                    E3:=PensionLimit;
                    /*Check amongst the values which one is the lowest*/
                    IF E1>E2 THEN/*E1 is greater than E2 then check E2 and E3*/
                     BEGIN
                       IF E2 > E3 THEN/*Take E3 to be the lowest*/
                         BEGIN
                           /*E3 is the lowest*/
                           DefinedContrMin:=E3;
                         END
                       ELSE /*E2 is lesser than E3 an lesser than E1*/
                         BEGIN
                            /*Take E2*/
                            DefinedContrMin:=E2;
                         END;
                     END
                    ELSE IF E1<E2 THEN /*Check E1 Against E3*/
                     BEGIN
                       /*Check if E1 is lesser than E3*/
                        IF E1 <> E3 THEN
                          BEGIN
                            /*Take E1*/
                            DefinedContrMin:=E1;
                          END;
                     END;
                    
                    InsTaxReleif:=InsTaxReleif+NHIFRelief+SHARelief+HSLevyrelief;
                    
                    TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                    M:=ABS(IncomeTax)-Relief-InsTaxReleif;
                    
                    V30PerPen:=(EmployeePayroll."Total Allowances"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)*30/100;

                end;

                trigger OnPreDataItem()
                begin
                    SETRANGE("Starting Date",StringDate,EndDate);
                    CurrReport.CREATETOTALS(EmployeePayroll."Total Allowances",BenefitsVar,QuartersVar,PensionLimit,RetirementVar,OccupierVar);
                    CurrReport.CREATETOTALS(TaxableAmount,EmployeePayroll."Cumm. PAYE",Relief);
                end;
            }
            dataitem(DataItem7169;Earnings)
            {
                DataItemLink = "Employee Filter"=FIELD("No.");
                DataItemTableView = SORTING(Code);
                column(EarningsX1_Description;Description)
                {
                }
                column(EarningsX1__Total_Amount_;"Total Amount")
                {
                }
                column(EarningsX1_Counter;Counter)
                {
                }
                column(EarningsX1__Flat_Amount_;"Flat Amount")
                {
                }
                column(Numb;Numb)
                {
                }
                column(EmployeeBenefits;EmployeeBenefits)
                {
                }
                column(P9A__Control113;'P9A')
                {
                }
                column(ITEMCaption;ITEMCaptionLbl)
                {
                }
                column(NO_Caption;NO_CaptionLbl)
                {
                }
                column(RATECaption;RATECaptionLbl)
                {
                }
                column(NO__OF_MONTHSCaption;NO__OF_MONTHSCaptionLbl)
                {
                }
                column(TOTAL_AMOUNT_K__shs_Caption;TOTAL_AMOUNT_K__shs_CaptionLbl)
                {
                }
                column(CALCULATION_OF_BENEFITSCaption;CALCULATION_OF_BENEFITSCaptionLbl)
                {
                }
                column(XCaption;XCaptionLbl)
                {
                }
                column(TOTAL_BENEFIT_IN_YEARCaption;TOTAL_BENEFIT_IN_YEARCaptionLbl)
                {
                }
                //TODO column(DataItem171;Where_actual_cost_is_higher_than_given_monthly_rates_of_benefits_then_the_actual_cost_is_brought_to_charge_in_fullCaptionLbl)
                // {
                // }
                column(LOW_INTERES_RATE_BELOW_PRESCRIBED_RATE_OF__15___PER_CENT_Caption;LOW_INTERES_RATE_BELOW_PRESCRIBED_RATE_OF__15___PER_CENT_CaptionLbl)
                {
                }
                // TODO column(DataItem173;EMPLOYERS_LOAN__Kshs____RATE____RATE_DIFFERENCE___PRESCRIBED_RARE___EMPLOYERS_Lbl)
                // {
                // }
                //TODO column(DataItem174;MONTHLY_BENEFIT_____________RATE_DIFFERENCE_X_LOAN__12__________________________________________________X________Kshs________Lbl)
                // {
                // }
                column(MOTOR_CARSCaption;MOTOR_CARSCaptionLbl)
                {
                }
                column(Upto_1500cCaption;Upto_1500cCaptionLbl)
                {
                }
                column(V1501cc_1750ccCaption;V1501cc_1750ccCaptionLbl)
                {
                }
                column(V1751cc_2000cCaption;V1751cc_2000cCaptionLbl)
                {
                }
                column(Over_3000cCaption;Over_3000cCaptionLbl)
                {
                }
                column(EmptyStringCaption_Control209;EmptyStringCaption_Control209Lbl)
                {
                }
                column(EmptyStringCaption_Control210;EmptyStringCaption_Control210Lbl)
                {
                }
                column(EmptyStringCaption_Control211;EmptyStringCaption_Control211Lbl)
                {
                }
                column(EmptyStringCaption_Control213;EmptyStringCaption_Control213Lbl)
                {
                }
                column(If_this_amount_does_not_agree_with_total_of_Col__b_overleaf__attach_explanation_Caption;If_this_amount_does_not_agree_with_total_of_Col__b_overleaf__attach_explanation_CaptionLbl)
                {
                }
                column(FOR_PICK_UPS__PANEL_VANS_AND_LAND_ROVERS_REFER_TO_APPENDIX_5_OF_EMPLOYERS_GUIDE_Caption;FOR_PICK_UPS__PANEL_VANS_AND_LAND_ROVERS_REFER_TO_APPENDIX_5_OF_EMPLOYERS_GUIDE_CaptionLbl)
                {
                }
             //TODO   column(DataItem216;CAR_BENEFIT___The_higher_the_amount_of_the_monthly_rate_or_the_prescribed__rate_of_benefits_is_to_be_brought_to_charge__CaptiLbl)
                // {
                // }
                column(PRESCRIBED_RATE___1996___1__per_month_of_the_initial_cost_of_the_vehicle___Caption;PRESCRIBED_RATE___1996___1__per_month_of_the_initial_cost_of_the_vehicle___CaptionLbl)
                {
                }
                column(V2001cc_3000ccCaption;V2001cc_3000ccCaptionLbl)
                {
                }
                column(V1997___1_5__per_month_of_the_initial_cost_of_the_vehicle___Caption;V1997___1_5__per_month_of_the_initial_cost_of_the_vehicle___CaptionLbl)
                {
                }
                column(V1998_et_seq____2_0__per_month_of_the_initial_cost_of_the_vehicle___Caption;V1998_et_seq____2_0__per_month_of_the_initial_cost_of_the_vehicle___CaptionLbl)
                {
                }
                column(EmptyStringCaption_Control224;EmptyStringCaption_Control224Lbl)
                {
                }
                column(KshsCaption;KshsCaptionLbl)
                {
                }
                column(EarningsX1_Code;Code)
                {
                }
                column(EarningsX1_Employee_Filter;"Employee Filter")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    CALCFIELDS("Total Amount",Counter,NoOfUnits);
                    EmployeeBenefits:=EmployeeBenefits+"Total Amount";

                    IF Counter<>0 THEN
                    Numb:=NoOfUnits/Counter;
                end;

                trigger OnPostDataItem()
                begin
                    EmployeeBenefits:=0;
                end;

                trigger OnPreDataItem()
                begin
                    SETRANGE("Non-Cash Benefit",TRUE);
                    SETRANGE(Taxable,TRUE);
                    SETRANGE("Pay Period Filter",StringDate,EndDate);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                   TotBasic:=0;
                   TotNonQuarter:=0;
                   TotQuarter:=0;
                   TotGross:=0;
                   TotPercentage:=0;
                   TotActual:=0;
                   TotFixed:=0;
                   TotTaxable:=0;
                   TotTax:=0;
                   TotRelief:=0;
                   TotPAYE:=0;
                   NoOfMonths:=0;
                   TotalBenefits:=0;
                   TotOcc:=0;
                   TotRet:=0;
                   TotPound:=0;
                   grandPAYE:=0;
                   "Total Quarters":=0;
                   Company.GET;
                   CoPin:=Company."Company P.I.N";
            end;

            trigger OnPreDataItem()
            begin
                  IF (StringDate=0D) OR (EndDate=0D) THEN
                  ERROR('Please specify the correct period on the option of the request form');

                  SETFILTER("Home Ownership Status",'<>%1', "Home Ownership Status"::"Home Savings");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Period)
                {
                }
                field("Month StartDate";StringDate)
                {
                    StyleExpr = FALSE;
                    TableRelation = "Payroll Period";
                }
                field("Month EndDate";EndDate)
                {
                    StyleExpr = FALSE;
                    TableRelation = "Payroll Period";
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
        /*IF NOT (USERID IN ['KCAU\DEVELOPER','KCAU\MILDRED']) THEN
        ERROR('This report is under maintenance');*/

    end;

    var
        Employers_Name_CaptionLbl: Label 'Employers Name:';
        Employee_s_Main_Name_CaptionLbl: Label 'Employee''s Main Name:';
        Employee_s_Other_Names_CaptionLbl: Label 'Employee''s Other Names:';
        Employers_PIN_CaptionLbl: Label 'Employers PIN:';
        Employee_s_PIN_CaptionLbl: Label 'Employee''s PIN:';
        MonthCaptionLbl: Label 'Month';
        Gross_SalaryCaptionLbl: Label 'Gross Salary';
        BenefitsCaptionLbl: Label 'Benefits';
        QuartersCaptionLbl: Label 'Quarters';
        Total_A_B_CCaptionLbl: Label 'Total A+B+C';
        Defined_Contribution_Retr__SchemeCaptionLbl: Label 'Defined Contribution Retr. Scheme';
        Taxable_AmountCaptionLbl: Label 'Taxable Amount';
        Personal_ReliefCaptionLbl: Label 'Personal Relief';
        P_A_Y_E_TAXCaptionLbl: Label 'P.A.Y.E TAX';
        KENYA_REVENUE_AUTHORITYCaptionLbl: Label 'KENYA REVENUE AUTHORITY';
        INCOME_TAX_DEPARTMENTCaptionLbl: Label 'INCOME TAX DEPARTMENT';
        INCOME_TAX_DEDUCTION_CARD_YEAR_CaptionLbl: Label 'INCOME TAX DEDUCTION CARD YEAR:';
        Tax_ChargedCaptionLbl: Label 'Tax Charged';
        Owner_OccupiedCaptionLbl: Label 'Owner Occupied';
        Retr__Contribution__CaptionLbl: Label 'Retr. Contribution &';
        ACaptionLbl: Label 'A';
        BCaptionLbl: Label 'B';
        CCaptionLbl: Label 'C';
        DCaptionLbl: Label 'D';
        F__Standard_Amount_CaptionLbl: Label 'F';
        G___Lowest_of_E_F_CaptionLbl: Label 'G';
        HCaptionLbl: Label 'H';
        ICaptionLbl: Label 'I';
        JCaptionLbl: Label 'J (Lowest of E+G+H+I)';
        KCaptionLbl: Label 'K';
        LCaptionLbl: Label 'L';
        MCaptionLbl: Label 'M';
        NCaptionLbl: Label 'N';
        OCaptionLbl: Label 'O';
        ECaptionLbl: Label 'E';
        InterestCaptionLbl: Label ' Interest';
        Column_D_GCaptionLbl: Label 'Column D-J';
        Occupied_InterestCaptionLbl: Label ' Occupied Interest';
        Non_CashCaptionLbl: Label 'Non-Cash';
        Value_OfCaptionLbl: Label 'Value Of';
        Personal_File_No_CaptionLbl: Label 'Personal File No.';
        Insurance_ReliefCaptionLbl: Label 'Insurance Relief';
        CERTIFICATE_OF_PAY_AND_TAXCaptionLbl: Label 'CERTIFICATE OF PAY AND TAX';
        NAME_______________________________________________________________________________________________________________Lbl: Label 'NAME            ....................................................................................................................................';
        ADDRESS_____________________________________________________________________________________________________________Lbl: Label 'ADDRESS     .....................................................................................................................................';
        SIGNATURE_________________________________________________________________________________________________________Lbl: Label 'SIGNATURE   ....................................................................................................................................';
        DATE___STAMP______________________________________________________________________________________________________Lbl: Label 'DATE & STAMP   ....................................................................................................................................';
        NAMES_OF_MORTGAGE_FINANCIAL_INSTITUTIONCaptionLbl: Label 'NAMES OF MORTGAGE FINANCIAL INSTITUTION ADVANCING MORTGAGE LOAN';
        EmptyStringCaptionLbl: Label '.....................................................................................................................................................';
        L_R__NO__OF_OWNER_OCCUPIED_HOUSE________________________________________________________________________________CapLbl: Label 'L.R. NO. OF OWNER OCCUPIED PROPERTY ............................................';
        DATE_OF_OCCUPATION________________________________________________________________________________________CapLbl: Label 'DATE OF OCCUPATION OF HOUSE ...............................';
        TOTALSCaptionLbl: Label 'TOTALS';
        V1__Date_employee_commenced_if_during_the_year_______________________________________________CaptionLbl: Label '(1) Date employee commenced if during the year...............................................';
        Name_and_address_of_old_employer__________________________________________________________________CaptionLbl: Label '      Name and address of old employer..................................................................';
        V2__Date_left_if_during_the_year____________________________CaptionLbl: Label '(2) Date left if during the year....................................................................................';
        Name_and_address_of_new_employer_________________________________________________________________CaptionLbl: Label '     Name and address of new employer.................................................................';
        V3__Where_housing_is_provided_State_monthly_rent____________________________________________CaptionLbl: Label '(3) Where housing is provided,State monthly rent..............................................';
        V4__Where_any_of_the_pay_relates_to_a_period_other_than_this_year_e_g_gratuity__give_details__Lbl: Label '(4) Where any of the pay relates to a period other than this year e.g gratuity, give details....................................................................';
        YearCaptionLbl: Label 'Year';
        Amount_Kenya_Pounds_CaptionLbl: Label 'Amount(Kenya Pounds)';
        Tax__Shs_CaptionLbl: Label 'Tax (Shs)';
        Reference_No________________________________________________________CaptionLbl: Label 'Reference No:  .....................................................';
        TOTAL_TAX__COL_M__KshsCaptionLbl: Label 'TOTAL TAX (COL O) Kshs';
        TOTAL_CHARGEABLE_PAY__COL_H__KshsCaptionLbl: Label 'TOTAL CHARGEABLE PAY (COL K) Kshs';
        ITEMCaptionLbl: Label 'ITEM';
        NO_CaptionLbl: Label 'NO.';
        RATECaptionLbl: Label 'RATE';
        NO__OF_MONTHSCaptionLbl: Label 'NO. OF MONTHS';
        TOTAL_AMOUNT_K__shs_CaptionLbl: Label 'TOTAL AMOUNT K. shs.';
        CALCULATION_OF_BENEFITSCaptionLbl: Label 'CALCULATION OF BENEFITS';
        XCaptionLbl: Label 'X';
        TOTAL_BENEFIT_IN_YEARCaptionLbl: Label 'TOTAL BENEFIT IN YEAR';
      //TODO  Where_actual_cost_is_higher_than_given_monthly_rates_of_benefits_then_the_actual_cost_is_brought_to_charge_in_fullCaptionLbl: Label '* Where actual cost is higher than given monthly rates of benefits then the actual cost is brought to charge in full';
        LOW_INTERES_RATE_BELOW_PRESCRIBED_RATE_OF__15___PER_CENT_CaptionLbl: Label 'LOW INTERES RATE BELOW PRESCRIBED RATE OF (15%) PER CENT.';
        EMPLOYERS_LOAN____Kshs_______RATE__________RATE_DIFFERENCE_____PRESCRIBED_RARE___EMPLOYERS_Lbl: Label 'EMPLOYERS LOAN   =Kshs..........................@............% RATE          RATE DIFFERENCE    (PRESCRIBED RARE - EMPLOYERS RATE)  =    15%  -   ..........%  =   ........%';
        MONTHLY_BENEFIT_____RATE_DIFFERENCE_X_LOAN__12__________________________________________________X________Kshs____Lbl: Label 'MONTHLY BENEFIT            (RATE DIFFERENCE X LOAN)/12    =      .................................%     X        Kshs. ......................../12   = Kshs...............................';
        MOTOR_CARSCaptionLbl: Label 'MOTOR CARS';
        Upto_1500cCaptionLbl: Label 'Upto 1500c';
        V1501cc_1750ccCaptionLbl: Label '1501cc-1750cc';
        V1751cc_2000cCaptionLbl: Label '1751cc-2000c';
        Over_3000cCaptionLbl: Label 'Over 3000c';
        EmptyStringCaption_Control209Lbl: Label '=';
        EmptyStringCaption_Control210Lbl: Label '=';
        EmptyStringCaption_Control211Lbl: Label '=';
        EmptyStringCaption_Control213Lbl: Label '=';
        If_this_amount_does_not_agree_with_total_of_Col__b_overleaf__attach_explanation_CaptionLbl: Label 'If this amount does not agree with total of Col. b overleaf, attach explanation.';
        FOR_PICK_UPS__PANEL_VANS_AND_LAND_ROVERS_REFER_TO_APPENDIX_5_OF_EMPLOYERS_GUIDE_CaptionLbl: Label 'FOR PICK-UPS, PANEL VANS AND LAND-ROVERS REFER TO APPENDIX 5 OF EMPLOYERS GUIDE.';
      //TODO  CAR_BENEFIT___The_higher_the_amount_of_the_monthly_rate_or_the_prescribed__rate_of_benefits_is_to_be_brought_to_charge__CaptiLbl: Label 'CAR BENEFIT - The higher the amount of the monthly rate or the prescribed  rate of benefits is to be brought to charge:-';
        PRESCRIBED_RATE___1996___1__per_month_of_the_initial_cost_of_the_vehicle___CaptionLbl: Label 'PRESCRIBED RATE : 1996 - 1% per month of the initial cost of the vehicle   ';
        V2001cc_3000ccCaptionLbl: Label '2001cc-3000cc';
        V1997___1_5__per_month_of_the_initial_cost_of_the_vehicle___CaptionLbl: Label '1997 - 1.5% per month of the initial cost of the vehicle   ';
        V1998_et_seq____2_0__per_month_of_the_initial_cost_of_the_vehicle___CaptionLbl: Label '1998 et seq. - 2.0% per month of the initial cost of the vehicle   ';
        EmptyStringCaption_Control224Lbl: Label '=';
        KshsCaptionLbl: Label 'Kshs';
        IMPORTANT: Label 'IMPORTANT';
        "UseP9A(a)": Label '(a)  For all liable Employees and where director/ employees receives benefits in addition to cash emoluments.';
        "UseP9A(b)": Label '(b)  Where an Employee is eligible to deduction on owner occupier interest and the total interest payable in the year is K.shs. 150,000/= and above.';
        "2(a)": Label '2 (a) Deductible interest in respect of any month prior to December 2024 must not exceed Kshs. 25,000/= and commencing December 2024 must not exceed 30,000/=';
        "2(b)": Label '(b) Deductible pension contribution in respect of any month prior to December 2024 must not exceed Kshs. 20,000/= and commencing December 2024 must not exceed 30,000/=';
        "2(c)": Label '(c) Deductible contribution to a post retirement medical fund in respect of any month is effective from December 2024, must not exceed Kshs.15,000/=';
        "2(d)": Label '(d) Deductible Contribution to the Social Health Insurance Fund (SHIF) and deductions made towards Affrodable Housing Levy (AHL) are effective December 2024';
        "2(e)": Label '(e) Personal Relief is Kshs. 2400 per Month or 28,800 per year';
        "2(f)": Label '(f) Insurance Relief is 15% of the Premium up to a Maximum of Kshs. 5,000 per month or Kshs. 60,000 per year';
        "2(b)(i)": Label '(i) Photostat copy of preceding year''s certificate or confirmation of current Year''s borrowing. If applicable form financial institution.';
        "2(b)(ii)": Label '(ii) The DECLARATION duly signed by the Employees to form P9A';
        CompletionByEmployerLbl: Label 'To be completed by Employer at end of year';
        "1_Use_P9A": Label '1. Use P9A ';
        b_Attach: Label '(b) Attach ';
        TaxableAmount: Decimal;
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        TotBasic: Decimal;
        TotNonQuarter: Decimal;
        TotQuarter: Decimal;
        TotGross: Decimal;
        TotPercentage: Decimal;
        TotActual: Decimal;
        TotFixed: Decimal;
        TotTaxable: Decimal;
        TotTax: Decimal;
        TotRelief: Decimal;
        TotPAYE: Decimal;
        TaxablePound: Decimal;
        TotPound: Decimal;
        TotalBenefits: Decimal;
        EmployeeBenefits: Decimal;
        NoOfMonths: Integer;
        NoOfUnits: Integer;
        Numb: Decimal;
        DefinedContrMin: Decimal;
        HRSetup: Record "Human Resources Setup";
        ExcessRetirement: Decimal;
        HseLimit: Decimal;
        BenefitsVar: Decimal;
        QuartersVar: Decimal;
        OccupierVar: Decimal;
        RetirementVar: Decimal;
        PensionLimit: Decimal;
        Relief: Decimal;
        PAYE: Decimal;
        StringDate: Date;
        EndDate: Date;
        TotOcc: Decimal;
        TotRet: Decimal;
        Company: Record "Control Information";
        CoPin: Text[30];
        grandPAYE: Decimal;
        TaxCode: Code[10];
        retirecontribution: Decimal;
        CompRec: Record "Human Resources Setup";
        TotInsReleif: Decimal;
        InsTaxReleif: Decimal;
        NHIFRelief: Decimal;
        SHARelief: Decimal;
        AssignMatrix: Record "Assignment Matrix";
        Earnin: Record Earnings;
        Earn: Record Earnings;
        E1: Decimal;
        E2: Decimal;
        E3: Decimal;
        "/////////////////*****************8": Integer;
        InsuranceRelief: Decimal;
        M: Decimal;
        DateSpecified: Date;
        HSLevyrelief: Decimal;
        V30PerPen: Decimal;
        Deduct: Record Deductions;
        HSLevyAmnt: Decimal;
        SHIFAmnt: Decimal;
        EmpDeductAmnt: Decimal;
        EmployeePayroll: Record "Employee Payroll";
        PayrollPeriod : Record "Payroll Period";

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
          AmountRemaining:=TaxableAmount;
          AmountRemaining:=ROUND(AmountRemaining,0.01);
          EndTax:=FALSE;

          TaxTable.SETRANGE("Table Code",TaxCode);

          IF TaxTable.FIND('-') THEN
          BEGIN
            REPEAT
             IF AmountRemaining<=0 THEN
                EndTax:=TRUE
             ELSE
              BEGIN
               IF ROUND((TaxableAmount),0.01)>TaxTable."Upper Limit" THEN
                Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
               ELSE
               BEGIN
                Tax:=AmountRemaining*TaxTable.Percentage/100;
                TotalTax:=TotalTax+Tax;
                EndTax:=TRUE;
               END;
               IF NOT EndTax THEN
               BEGIN
               AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
               TotalTax:=TotalTax+Tax;
               END;
              END;
            UNTIL (TaxTable.NEXT=0) OR EndTax=TRUE;
          END;
          TotalTax:=TotalTax;
          TotalTax:=PayrollRounding(TotalTax);
          IF EmployeePayroll."KCA Secondary Employer"=TRUE THEN BEGIN
            IF (PayrollPeriod."Starting Date" <= 20230601D) THEN
            IncomeTax:=-(EmployeePayroll."Taxable Allowance"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)*0.3
            ELSE
            IncomeTax:=-(EmployeePayroll."Taxable Allowance"+EmployeePayroll."Cumm. Basic Pay"+BenefitsVar+QuartersVar)*0.35;
         END ELSE
          IncomeTax:=-TotalTax;
          IF NOT EmployeePayroll."Pays tax?" THEN
          IncomeTax:=0;
    end;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

            HRsetup.GET;
            IF HRsetup."Payroll Rounding Precision"=0 THEN
               ERROR('You must specify the rounding precision under HR setup');

          IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Nearest THEN
            PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'=');

          IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Up THEN
            PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'>');

          IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Down THEN
            PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'<');
    end;

    procedure SetStringDate(StringDateParam: Date)
    begin
        StringDate := StringDateParam;
    end;

    procedure SetEndDate(EndDateParam: Date)
    begin
        EndDate := EndDateParam;
    end;
}

