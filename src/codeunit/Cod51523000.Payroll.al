codeunit 51523000 Payroll
{

    trigger OnRun()
    begin
    end;

    var
        AmountRemaining: Decimal;
        TaxableAmount: Decimal;
        TaxCode: Code[20];
        IncomeTax: Decimal;
        GrossTaxCharged: Decimal;
        relief: Decimal;
        PayPeriod: Record "Payroll Period";
        BeginDate: Date;
        BasicSalary: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        Emp: Record "Employee Payroll";
        retirecontribution: Decimal;
        ExcessRetirement: Decimal;
        PAYE: Decimal;
        TaxablePay: Decimal;
        EmpRec: Record "Employee Payroll";
        BfMpr: Decimal;
        CfMpr: Decimal;
        GrossPay: Decimal;
        TotalBenefits: Decimal;
        RetireCont: Decimal;
        TotalQuarters: Decimal;
        LowInterestBenefits: Decimal;
        Netpay: Decimal;
        Earnings: Record Earnings;
        TerminalDues: Decimal;
        Earn: Record Earnings;
        EmployeeLedger: Record "CBSL Employee Ledger Entry";
        incometax2: Decimal;
        Tax2: Decimal;
        TotalTax2: Decimal;
        AssignMatrix: Record "Assignment Matrix";
        NHIFrelief: Decimal;
        HSLevyrelief: Decimal;
        SHArelief: Decimal;
        EmpDeductAmnt: Decimal;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
         AmountRemaining:=TaxableAmount;
          //AmountRemaining:=ROUND(AmountRemaining,0.01,'<');
          EndTax:=FALSE;
        
          TaxTable.SETRANGE("Table Code",TaxCode);
          IF TaxTable.FIND('-') THEN
          BEGIN
            REPEAT
             IF AmountRemaining<=0 THEN
                EndTax:=TRUE
             ELSE
              BEGIN
               IF TaxableAmount>TaxTable."Upper Limit" THEN
                Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
        
                ELSE
               BEGIN
               //Deducted 1 here and got the xact figures just chek incase this may have issues<for NIC>
               //Only the amount in the last Tax band had issues.
               //Tax:=(AmountRemaining-1)*TaxTable.Percentage/100; ---For NIC only
        
               Tax:=(AmountRemaining)*TaxTable.Percentage/100;
               Tax:=ROUND(Tax,1,'<'); //for stima
        
                 TotalTax:=TotalTax+Tax;
                EndTax:=TRUE;
               END;
               IF NOT EndTax THEN
               BEGIN
               AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
               Tax:=ROUND(Tax,1,'<'); //for stima
                TotalTax:=TotalTax+Tax;
               END;
              END;
            UNTIL (TaxTable.NEXT=0) OR EndTax=TRUE;
          END;
        
        
          TotalTax:=TotalTax;
          IncomeTax:=-TotalTax;
        
          AmountRemaining:=TaxableAmount;
          //AmountRemaining:=ROUND(AmountRemaining,0.01,'<');
          EndTax:=FALSE;
        
          TaxTable.SETRANGE("Table Code",TaxCode);
          TaxTable.SETFILTER(TaxTable."Tax Band",'5'); //'4'); Change 29th Aug 2023
           //TaxTable.SETFILTER(TaxTable."Tax Band",'5'); ===>>> Changed on 29th April 2020 JKN
          IF TaxTable.FIND('-') THEN
          BEGIN
               IF AmountRemaining<=0 THEN
                EndTax:=TRUE
             ELSE
               BEGIN
               //Deducted 1 here and got the xact figures just chek incase this may have issues<for NIC>
               //Only the amount in the last Tax band had issues.
               //Tax:=(AmountRemaining-1)*TaxTable.Percentage/100; ---For NIC only
               Tax2:=(AmountRemaining)*TaxTable.Percentage/100;
               Tax2:=ROUND(Tax2,1,'<'); //for stima
               TotalTax2:=0;
               TotalTax2:=TotalTax2+Tax2;
               EndTax:=TRUE;
               END;
                /*
               IF NOT EndTax THEN
               BEGIN
               AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
               Tax2:=ROUND(Tax2,1,'<'); //for stima
               TotalTax2:=TotalTax2+Tax2;
               END;             */
              END;
         //  TotalTax:=ROUND(TotalTax,1,'<');//Rounded for stima
        
            TotalTax2:=TotalTax2;
         // TotalTax:=PayrollRounding(TotalTax);
         //TotalTax:=ROUND(TotalTax,0.1,'<') ;
          incometax2:=-TotalTax2;
          //GrossTaxCharged:=(IncomeTax+(-relief));

    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
         IF PayPeriod.FIND('-') THEN
         BEGIN
          //PayPeriodtext:=PayPeriod.Name;
          BeginDate:=PayPeriod."Starting Date";
         END;
    end;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin
        
        /*
            HRsetup.GET;
            IF HRsetup."Payroll Rounding Precision"=0 THEN
               ERROR('You must specify the rounding precision under HR setup');
        
          IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Nearest THEN
            PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'=');
        
          IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Up THEN
            PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'>');
        
          IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Down THEN
            PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'<');
         */

    end;

    procedure CalculateTaxableAmount(var EmployeePayroll: Record "Employee Payroll";var EmployeeNo: Code[20];var DateSpecified: Date;var ReliefFxn: Decimal;var TaxablePayNew: Decimal;var InsuranceRelief: Decimal;var TaxchargedNew: Decimal;var FinalTax: Decimal) CalculateTaxableAmount: Decimal
    begin
         CfMpr:=0;
         BasicSalary:=0;
         InsuranceRelief:=0;
         //CalculateTaxableAmount:=0;
        
         //Get payroll period
         GetPayPeriod;
         IF DateSpecified=0D THEN
         ERROR('Pay period must be specified for this report');
         EmployeePayroll.RESET;
         EmployeePayroll.SETRANGE(EmployeePayroll."No.",EmployeeNo);
         EmployeePayroll.SETRANGE(EmployeePayroll."HR Status",EmployeePayroll."HR Status"::Normal); //JKN to ignore disabled employees
         EmployeePayroll.SETRANGE(EmployeePayroll."Pay Period Filter",DateSpecified);
        
         IF EmployeePayroll.FIND('-') THEN BEGIN
        
         END;// To be at the end of the report;
        
          EmployeePayroll.CALCFIELDS("Cumm. Basic Pay");
          EmployeePayroll.CALCFIELDS("Taxable Allowance","Tax Deductible Amount");
          EmployeePayroll.CALCFIELDS("Total Allowances","Benefits-Non Cash","Total Deductions");
          EmployeePayroll.CALCFIELDS("Retirement Contribution","Total Savings","Owner Occupier");
        
           IF BeginDate=DateSpecified THEN
            BasicSalary:=EmployeePayroll."Basic Pay"
           ELSE
            BasicSalary:=EmployeePayroll."Cumm. Basic Pay";
        
        //Added by Kimanthi
        //Do not change basic salary to zero used for 707
        /*
         IF EmployeePayroll."Taxable Allowance"<=1 THEN BEGIN
             IF EmployeePayroll."Department Code"<>'Z' THEN
               BasicSalary:=0;
         END;
         */
        //Set here for cases with Terminal dues to set Basic pay to 0
        // Terminal dues calculation
        TerminalDues:=0;
        Earn.RESET;
        Earn.SETRANGE(Code,'009');
        Earn.SETRANGE("Pay Period Filter",DateSpecified);
        Earn.SETRANGE("Employee Filter",EmployeeNo);
        IF Earn.FIND('-') THEN
        Earn.CALCFIELDS(Earn."Total Amount");
        TerminalDues:=Earn."Total Amount";
        IF TerminalDues>0 THEN
           BasicSalary:=0;
        //End of Additional by Kimanthi
        
        TaxableAmount:=BasicSalary+EmployeePayroll."Taxable Allowance"+EmployeePayroll."Basic Sal. Adj.";
        
         // added to cater for Owner occupier Specific to NIC
         IF EmployeePayroll."Home Ownership Status"=EmployeePayroll."Home Ownership Status"::"Owner Occupier"
          THEN BEGIN
         IF BeginDate=DateSpecified THEN
            TaxableAmount:=TaxableAmount-EmployeePayroll."House Rent"
         ELSE
            TaxableAmount:=TaxableAmount-EmployeePayroll."Owner Occupier";
         END;
         // end of addition
         IF EmployeePayroll."Housed by Employer"  THEN
         BEGIN
          CASE EmployeePayroll.Housing OF
            EmployeePayroll.Housing::Ordinary:
              EmployeePayroll."Total Quarters":=0.15*TaxableAmount;
            EmployeePayroll.Housing::Directors:
              EmployeePayroll."Total Quarters":=0.15*TaxableAmount;
            EmployeePayroll.Housing::Agricultural:
              EmployeePayroll."Total Quarters":=0.1*TaxableAmount;
            END;
          END;
        
          CompRec.GET;
          //JKN 1st Feb 2021
        CompRec.GET;
        IF DateSpecified < CompRec."PayeeRates DateChange" THEN
          TaxCode:= 'OLDPAYEE'
        ELSE
        IF (DateSpecified > CompRec."PayeeRates DateChange") AND (DateSpecified < CompRec."PayeeRates DateRevert") THEN
          TaxCode:= 'COPAYEE'
        ELSE
        TaxCode:=CompRec."Tax Table";
        //JKN 1st Feb 2021
          HseLimit:=CompRec."Housing Earned Limit";
          //TaxCode:=CompRec."Tax Table";
        
        //Added for PAYEE 2017 JKN 16thNov 2017
        IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
        TaxCode:='2017PAYEE';
        
        //Added for PAYEE 2021 JKN 16th Aug 2023
        IF (DateSpecified>=20210101D) AND  (DateSpecified<=20230630D) THEN
        TaxCode:='PAYEE21';
        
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
        
         IF BeginDate<>DateSpecified THEN
          BEGIN
           EmployeePayroll.RESET;
           EmployeePayroll.SETRANGE("Pay Period Filter",DateSpecified);
           EmployeePayroll.CALCFIELDS("Cumulative Quarters");
           EmployeePayroll."Total Quarters":=EmployeePayroll."Cumulative Quarters";
          END;
        
          EmployeePayroll."Total Quarters":=ROUND(EmployeePayroll."Total Quarters",0.01);
        
          //TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"+EmployeePayroll."Tax Deductible Amount";
        
         //Change Taxable Amount for Secondary Employees to be inclusive of Deductable Allowance - 29th Aug 2023 JKN
         /*IF EmployeePayroll."KCA Secondary Employer" THEN
         TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"
         ELSE
         TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"+EmployeePayroll."Tax Deductible Amount";*///JKN Changed Dec 24
        
        
        
        //Checking for Pension Limit to allow for tax
         retirecontribution:=0;
         ExcessRetirement:=0;
        
         retirecontribution:=-EmployeePayroll."Retirement Contribution";
        
         //IF "Employee Payroll"."Retirement Contribution" > CompRec."Pension Limit Amount" THEN
         IF retirecontribution > CompRec."Pension Limit Amount" THEN
          BEGIN
            ExcessRetirement:=retirecontribution-CompRec."Pension Limit Amount";
            TaxableAmount:=TaxableAmount+ExcessRetirement
           END;
        
         EmpDeductAmnt:=0;
        
         IF EmployeePayroll."KCA Secondary Employer" THEN BEGIN //Added in JKN Dec 2024
         EmpDeductAmnt:=EmployeePayroll."Tax Deductible Amount"+retirecontribution;
         TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"+EmpDeductAmnt;
         END ELSE BEGIN
         EmpDeductAmnt:=EmployeePayroll."Tax Deductible Amount";
         TaxableAmount:=TaxableAmount+EmployeePayroll."Total Quarters"+EmpDeductAmnt;
         END;
        
        //END----Checking for pension Limit
        
         GrossPay:=BasicSalary+EmployeePayroll."Total Allowances";
        
         TotalBenefits:=EmployeePayroll."Benefits-Non Cash";
         TaxablePay:=BasicSalary+EmployeePayroll."Taxable Allowance";
         RetireCont:=EmployeePayroll."Tax Deductible Amount"+ExcessRetirement;
         TotalQuarters:=EmployeePayroll."Total Quarters";
         // housing
         IF EmployeePayroll."Home Ownership Status"=EmployeePayroll."Home Ownership Status"::"Owner Occupier"
          THEN BEGIN
          IF BeginDate=DateSpecified THEN
            TotalQuarters:=EmployeePayroll."House Rent"
          ELSE
          TotalQuarters:=EmployeePayroll."Owner Occupier";
          END;
         //end of housing
        
        //Low Interest Benefits<Kimanthi>
        IF BeginDate=DateSpecified THEN
        BEGIN
           TaxableAmount:= TaxableAmount + EmployeePayroll."Low Interest Benefits";
           LowInterestBenefits:= EmployeePayroll."Low Interest Benefits";
        END ELSE
        BEGIN
           EmployeeLedger.RESET;
           EmployeeLedger.SETRANGE(EmployeeLedger.Employee,EmployeeNo);
           EmployeeLedger.SETRANGE(EmployeeLedger."Payroll Period",DateSpecified);
            IF EmployeeLedger.FIND('-') THEN BEGIN
              TaxableAmount:=TaxableAmount+EmployeeLedger."Low Interest Benefits";
               IF EmployeePayroll."Home Ownership Status"<>EmployeePayroll."Home Ownership Status"::"Owner Occupier" THEN
                  TaxableAmount:=TaxableAmount-EmployeeLedger."Owner Occupier";
            END;
        END;
        
        
        
         //End of Low Interest benefits
        
         TaxablePayNew:=TaxableAmount;
        
         TaxableAmount:=ROUND(TaxableAmount,0.01,'<');
        
         //JKN 25th April 2020
         CompRec.GET;
        IF DateSpecified < CompRec."PayeeRates DateChange" THEN BEGIN
         GetTaxBracketOLD(TaxableAmount,DateSpecified);
         ReliefFxn:=CompRec."Tax Relief Amount";
         END ELSE BEGIN
        GetTaxBracket(TaxableAmount);
        
          //Insert Tax Relief-25th Sep 2022
          Earn.RESET;
          Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Tax Relief");
          Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
           IF Earn.FIND('-') THEN BEGIN
              AssignMatrix.RESET;
              AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
              AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
              AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
              AssignMatrix.SETRANGE(Code,Earn.Code);
              IF AssignMatrix.FIND('-') THEN
              ReliefFxn:=AssignMatrix.Amount
              ELSE
              ReliefFxn:=EmployeePayroll."Tax Relief Amount";
          END;
        END;
        
        //Added for PAYEE 2017 JKN 16thNov 2017
        IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
        ReliefFxn :=1280;
        
        
        //Added to check whether tax is standard rate for part timers or varied for full time lecturers and staff
        IF EmployeePayroll."KCA Primary Employer" =TRUE THEN
          BEGIN
            IncomeTax:=IncomeTax;
          END
        ELSE IF EmployeePayroll."KCA Secondary Employer" =TRUE THEN
          BEGIN
            IncomeTax:=incometax2;
          END;
         //ELSE IF (( NOT EmployeePayroll."KCA Primary Employer") AND (NOT EmployeePayroll."KCA Secondary Employer" ) AND (EmployeePayroll.Status=EmployeePayroll.Status::Active)) THEN
            //ERROR ('You have not specified whether KCA is your primary or secondary employer for Employee No '+ EmployeePayroll."No.");
        //JKN Sep 2022 to Review this condition
        
        TaxchargedNew:=IncomeTax;
        
        CalculateTaxableAmount:=IncomeTax;
        
        //Calculate insurance relief;
        // Earnings.RESET;
        // Earnings.SETRANGE("Insurance Relief",TRUE);
        // Earnings.SETRANGE("Employee Filter",EmployeePayroll."No.");
        // Earnings.SETRANGE("Pay Period Filter",DateSpecified);
        // IF Earnings.FIND('-') THEN
        // Earnings.CALCFIELDS(Earnings."Insurance Relief Amount");
        // InsuranceRelief:=Earnings."Insurance Relief Amount";
        
         PAYE:=IncomeTax;
        
         //JKN 25th April 2020
        IF DateSpecified < CompRec."PayeeRates DateChange" THEN
         relief:=CompRec."Tax Relief Amount"
         ELSE BEGIN
          //JKN Feb 13th 2023 JKN Tax Relief
          Earn.RESET;
          Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Tax Relief");
          Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
          IF Earn.FIND('-') THEN BEGIN
            AssignMatrix.RESET;
            AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
            AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
            AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
            AssignMatrix.SETRANGE(Code,Earn.Code);
            IF AssignMatrix.FIND('-') THEN
            relief:=AssignMatrix.Amount
            ELSE
            relief:=EmployeePayroll."Tax Relief Amount";
          END;
        END;
        
        
        //Added for PAYEE 2017 JKN 16thNov 2023
        IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
        relief:=1280;
        
        
        //**************************************************************
        //JKN Feb 13th 2023 JKN Insurance Relief
        InsuranceRelief:=0;
        Earn.RESET;
        Earn.SETRANGE("Insurance Relief",TRUE);
        Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
        IF Earn.FIND('-') THEN BEGIN
          AssignMatrix.RESET;
          AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
          AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
          AssignMatrix.SETRANGE(AssignMatrix."Employee No",EmployeePayroll."No.");
          AssignMatrix.SETRANGE(Code,Earn.Code);
          IF AssignMatrix.FIND('-') THEN
          InsuranceRelief:=AssignMatrix.Amount;
        END;
        
        //JKN Feb 13th 2023 JKN NHIF Relief
        NHIFrelief:=0;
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
          NHIFrelief:=AssignMatrix.Amount;
        END;
        
        //JKN Feb 23rd 2024 JKN SHA Relief
        SHArelief:=0;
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
          SHArelief:=AssignMatrix.Amount;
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
        //**********************************************************************
        
         IF (FORMAT(DateSpecified,0,'<month>')) <> '1' THEN
         BEGIN
         EmpRec.RESET;
         EmpRec.SETRANGE(EmpRec."Pay Period Filter",CALCDATE('-1M',DateSpecified));
         EmpRec.GET(EmployeePayroll."No.");
         EmpRec.CALCFIELDS(EmpRec.BfMpr);
        
        IncomeTax:=IncomeTax+relief;//+EmpRec.BfMpr;---Deducting twice BfMpr assigned releif
         BfMpr:=EmpRec.BfMpr;
         END ELSE BEGIN
         GrossTaxCharged:=IncomeTax ;
         IncomeTax:=IncomeTax +relief;
         END;
        
         //IF IncomeTax > 0 THEN
          IncomeTax:= IncomeTax+ABS(InsuranceRelief)+ABS(NHIFrelief)+ABS(HSLevyrelief)+ABS(SHArelief);
         //ELSE IncomeTax:=0;
        
         IF NOT EmployeePayroll."Pays tax?" THEN
         BEGIN
          IncomeTax:=0;
          TaxablePay:=0;
          RetireCont:=0;
          TotalQuarters:=0;
          TaxableAmount:=0;
          relief:=0;
          PAYE:=0;
         END;
        
        //Proper Place---CalculateTaxableAmount:=IncomeTax;
        
        //IF USERID = 'KCAU\DEVELOPER' THEN
        //MESSAGE('Income Tax Final =%1',CalculateTaxableAmount);
        FinalTax:=IncomeTax;

    end;

    procedure GetTaxBracketOLD(var TaxableAmount: Decimal;var DateSpecified: Date)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
         AmountRemaining:=TaxableAmount;
          //AmountRemaining:=ROUND(AmountRemaining,0.01,'<');
          EndTax:=FALSE;
        
        
        //JKN 25th April 2020
        CompRec.GET;
        //IF DateSpecified < CompRec."PayeeRates DateChange" THEN
          //TaxCode:= 'OLDPAYEE'
        //ELSE
        //TaxCode:=CompRec."Tax Table";
        //JKN 25th April 2020
        
        //JKN 1st Feb 2021
        CompRec.GET;
        IF DateSpecified < CompRec."PayeeRates DateChange" THEN
          TaxCode:= 'OLDPAYEE'
        ELSE
        IF (DateSpecified > CompRec."PayeeRates DateChange") AND (DateSpecified < CompRec."PayeeRates DateRevert") THEN
          TaxCode:= 'COPAYEE'
        ELSE
        TaxCode:=CompRec."Tax Table";
        //JKN 1st Feb 2021
        
        //Added for PAYEE 2017 JKN 16thNov 2017
        IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
        TaxCode:='2017PAYEE';
        
        //Added for PAYEE 2021 JKN 16th Aug 2023
        IF (DateSpecified>=20210101D) AND  (DateSpecified<=20230630D) THEN
        TaxCode:='PAYEE21';
        
        
          TaxTable.SETRANGE("Table Code",TaxCode);
          IF TaxTable.FIND('-') THEN
          BEGIN
            REPEAT
             IF AmountRemaining<=0 THEN
                EndTax:=TRUE
             ELSE
              BEGIN
               IF TaxableAmount>TaxTable."Upper Limit" THEN
                Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
        
                ELSE
               BEGIN
               //Deducted 1 here and got the xact figures just chek incase this may have issues<for NIC>
               //Only the amount in the last Tax band had issues.
               //Tax:=(AmountRemaining-1)*TaxTable.Percentage/100; ---For NIC only
        
               Tax:=(AmountRemaining)*TaxTable.Percentage/100;
               Tax:=ROUND(Tax,1,'<'); //for stima
        
                 TotalTax:=TotalTax+Tax;
                EndTax:=TRUE;
               END;
               IF NOT EndTax THEN
               BEGIN
               AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
               Tax:=ROUND(Tax,1,'<'); //for stima
                TotalTax:=TotalTax+Tax;
               END;
              END;
            UNTIL (TaxTable.NEXT=0) OR EndTax=TRUE;
          END;
            //TotalTax:=ROUND(TotalTax,1,'<');//Rounded for stima
        
            TotalTax:=TotalTax;
          //TotalTax:=PayrollRounding(TotalTax);
         // TotalTax:=ROUND(TotalTax,0.1,'<') ;
          IncomeTax:=-TotalTax;
          //GrossTaxCharged:=(IncomeTax+(-relief));
        
        /*
          IF NOT "Employee Payroll"."Pays tax?" THEN
          IncomeTax:=0;
          GrossTaxCharged:=0
         */
        
        
        
          AmountRemaining:=TaxableAmount;
          //AmountRemaining:=ROUND(AmountRemaining,0.01,'<');
          EndTax:=FALSE;
        
          TaxTable.SETRANGE("Table Code",TaxCode);
          TaxTable.SETFILTER(TaxTable."Tax Band",'5');
           //TaxTable.SETFILTER(TaxTable."Tax Band",'5'); ===>>> Changed on 29th April 2020 JKN
          IF TaxTable.FIND('-') THEN
          BEGIN
               IF AmountRemaining<=0 THEN
                EndTax:=TRUE
             ELSE
               BEGIN
               //Deducted 1 here and got the xact figures just chek incase this may have issues<for NIC>
               //Only the amount in the last Tax band had issues.
               //Tax:=(AmountRemaining-1)*TaxTable.Percentage/100; ---For NIC only
               Tax2:=(AmountRemaining)*TaxTable.Percentage/100;
               Tax2:=ROUND(Tax2,1,'<'); //for stima
               TotalTax2:=0;
               TotalTax2:=TotalTax2+Tax2;
               EndTax:=TRUE;
               END;
                /*
               IF NOT EndTax THEN
               BEGIN
               AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
               Tax2:=ROUND(Tax2,1,'<'); //for stima
               TotalTax2:=TotalTax2+Tax2;
               END;             */
              END;
         //  TotalTax:=ROUND(TotalTax,1,'<');//Rounded for stima
        
            TotalTax2:=TotalTax2;
         // TotalTax:=PayrollRounding(TotalTax);
         //TotalTax:=ROUND(TotalTax,0.1,'<') ;
          incometax2:=-TotalTax2;
          //GrossTaxCharged:=(IncomeTax+(-relief));

    end;
}

