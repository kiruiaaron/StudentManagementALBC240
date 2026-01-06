report 51523113 "One Page PaySlip"
{
    DefaultLayout = RDLC;
    RDLCLayout = './One Page PaySlip.rdlc';

    dataset
    {
        dataitem(EmployeeNew;"Employee Payroll")
        {
            DataItemTableView = SORTING("Department Code")
                                ORDER(Ascending);
            RequestFilterFields = "Pay Period Filter","No.","Department Code";
            column(PayPeriodtext;UPPERCASE(PeriodDateFilterText))
            {
            }
            column(EmployeeNo_;Addr[1][1])
            {
            }
            column(Name;Addr[1][2])
            {
            }
            column(Dept;DeptArr[1,1])
            {
            }
            column(BasicPay;BasicPay[1,1])
            {
            }
            column(EmpArray;EmpArray[1,1])
            {
            }
            column(ArrEanings1;ArrEarnings[1,1])
            {
            }
            column(ArrEanings2;ArrEarnings[1,2])
            {
            }
            column(ArrEanings3;ArrEarnings[1,3])
            {
            }
            column(ArrEanings4;ArrEarnings[1,4])
            {
            }
            column(ArrEanings5;ArrEarnings[1,5])
            {
            }
            column(ArrEanings6;ArrEarnings[1,6])
            {
            }
            column(ArrEanings7;ArrEarnings[1,7])
            {
            }
            column(ArrEanings8;ArrEarnings[1,8])
            {
            }
            column(ArrEanings9;ArrEarnings[1,9])
            {
            }
            column(ArrEanings10;ArrEarnings[1,10])
            {
            }
            column(ArrEanings11;ArrEarnings[1,11])
            {
            }
            column(ArrEanings12;ArrEarnings[1,12])
            {
            }
            column(ArrEanings13;ArrEarnings[1,13])
            {
            }
            column(ArrEanings14;ArrEarnings[1,14])
            {
            }
            column(ArrEanings15;ArrEarnings[1,15])
            {
            }
            column(ArrEanings16;ArrEarnings[1,16])
            {
            }
            column(ArrEanings17;ArrEarnings[1,17])
            {
            }
            column(ArrEanings18;ArrEarnings[1,18])
            {
            }
            column(ArrEanings19;ArrEarnings[1,19])
            {
            }
            column(ArrEanings20;ArrEarnings[1,20])
            {
            }
            column(ArrEanings21;ArrEarnings[1,21])
            {
            }
            column(ArrEanings22;ArrEarnings[1,22])
            {
            }
            column(ArrEanings23;ArrEarnings[1,23])
            {
            }
            column(ArrEanings24;ArrEarnings[1,24])
            {
            }
            column(ArrEanings25;ArrEarnings[1,25])
            {
            }
            column(ArrEanings26;ArrEarnings[1,26])
            {
            }
            column(ArrEanings27;ArrEarnings[1,27])
            {
            }
            column(ArrEanings28;ArrEarnings[1,28])
            {
            }
            column(ArrEanings29;ArrEarnings[1,29])
            {
            }
            column(ArrEanings30;ArrEarnings[1,30])
            {
            }
            column(ArrEanings31;ArrEarnings[1,31])
            {
            }
            column(ArrEanings32;ArrEarnings[1,32])
            {
            }
            column(ArrEanings33;ArrEarnings[1,33])
            {
            }
            column(ArrEanings34;ArrEarnings[1,34])
            {
            }
            column(ArrEanings35;ArrEarnings[1,35])
            {
            }
            column(ArrEanings36;ArrEarnings[1,36])
            {
            }
            column(ArrEanings37;ArrEarnings[1,37])
            {
            }
            column(ArrEanings38;ArrEarnings[1,38])
            {
            }
            column(ArrEanings39;ArrEarnings[1,39])
            {
            }
            column(ArrEanings40;ArrEarnings[1,40])
            {
            }
            column(ArrEanings41;ArrEarnings[1,41])
            {
            }
            column(ArrEanings42;ArrEarnings[1,42])
            {
            }
            column(ArrEanings43;ArrEarnings[1,43])
            {
            }
            column(ArrEanings44;ArrEarnings[1,44])
            {
            }
            column(ArrEanings45;ArrEarnings[1,45])
            {
            }
            column(ArrEanings46;ArrEarnings[1,46])
            {
            }
            column(ArrEanings47;ArrEarnings[1,47])
            {
            }
            column(ArrEanings48;ArrEarnings[1,48])
            {
            }
            column(ArrEanings49;ArrEarnings[1,49])
            {
            }
            column(ArrEanings50;ArrEarnings[1,50])
            {
            }
            column(ArrEanings51;ArrEarnings[1,51])
            {
            }
            column(ArrEanings52;ArrEarnings[1,52])
            {
            }
            column(ArrEanings53;ArrEarnings[1,53])
            {
            }
            column(ArrEanings54;ArrEarnings[1,54])
            {
            }
            column(ArrEanings55;ArrEarnings[1,55])
            {
            }
            column(ArrEanings56;ArrEarnings[1,56])
            {
            }
            column(ArrEanings57;ArrEarnings[1,57])
            {
            }
            column(ArrEanings58;ArrEarnings[1,58])
            {
            }
            column(ArrEanings59;ArrEarnings[1,59])
            {
            }
            column(ArrEanings60;ArrEarnings[1,60])
            {
            }
            column(ArrEanings61;ArrEarnings[1,61])
            {
            }
            column(ArrEanings62;ArrEarnings[1,62])
            {
            }
            column(ArrEanings63;ArrEarnings[1,63])
            {
            }
            column(ArrEaningsAmt1;ArrEarningsAmt[1,1])
            {
            }
            column(ArrEaningsAmt2;ArrEarningsAmt[1,2])
            {
            }
            column(ArrEaningsAmt3;ArrEarningsAmt[1,3])
            {
            }
            column(ArrEaningsAmt4;ArrEarningsAmt[1,4])
            {
            }
            column(ArrEaningsAmt5;ArrEarningsAmt[1,5])
            {
            }
            column(ArrEaningsAmt6;ArrEarningsAmt[1,6])
            {
            }
            column(ArrEaningsAmt7;ArrEarningsAmt[1,7])
            {
            }
            column(ArrEaningsAmt8;ArrEarningsAmt[1,8])
            {
            }
            column(ArrEaningsAmt9;ArrEarningsAmt[1,9])
            {
            }
            column(ArrEaningsAmt10;ArrEarningsAmt[1,10])
            {
            }
            column(ArrEaningsAmt11;ArrEarningsAmt[1,11])
            {
            }
            column(ArrEaningsAmt12;ArrEarningsAmt[1,12])
            {
            }
            column(ArrEaningsAmt13;ArrEarningsAmt[1,13])
            {
            }
            column(ArrEaningsAmt14;ArrEarningsAmt[1,14])
            {
            }
            column(ArrEaningsAmt15;ArrEarningsAmt[1,15])
            {
            }
            column(ArrEaningsAmt16;ArrEarningsAmt[1,16])
            {
            }
            column(ArrEaningsAmt17;ArrEarningsAmt[1,17])
            {
            }
            column(ArrEaningsAmt18;ArrEarningsAmt[1,18])
            {
            }
            column(ArrEaningsAmt19;ArrEarningsAmt[1,19])
            {
            }
            column(ArrEaningsAmt20;ArrEarningsAmt[1,20])
            {
            }
            column(ArrEaningsAmt21;ArrEarningsAmt[1,21])
            {
            }
            column(ArrEaningsAmt22;ArrEarningsAmt[1,22])
            {
            }
            column(ArrEaningsAmt23;ArrEarningsAmt[1,23])
            {
            }
            column(ArrEaningsAmt24;ArrEarningsAmt[1,24])
            {
            }
            column(ArrEaningsAmt25;ArrEarningsAmt[1,25])
            {
            }
            column(ArrEaningsAmt26;ArrEarningsAmt[1,26])
            {
            }
            column(ArrEaningsAmt27;ArrEarningsAmt[1,27])
            {
            }
            column(ArrEaningsAmt28;ArrEarningsAmt[1,28])
            {
            }
            column(ArrEaningsAmt29;ArrEarningsAmt[1,29])
            {
            }
            column(ArrEaningsAmt30;ArrEarningsAmt[1,30])
            {
            }
            column(ArrEaningsAmt31;ArrEarningsAmt[1,31])
            {
            }
            column(ArrEaningsAmt32;ArrEarningsAmt[1,32])
            {
            }
            column(ArrEaningsAmt33;ArrEarningsAmt[1,33])
            {
            }
            column(ArrEaningsAmt34;ArrEarningsAmt[1,34])
            {
            }
            column(ArrEaningsAmt35;ArrEarningsAmt[1,35])
            {
            }
            column(ArrEaningsAmt36;ArrEarningsAmt[1,36])
            {
            }
            column(ArrEaningsAmt37;ArrEarningsAmt[1,37])
            {
            }
            column(ArrEaningsAmt38;ArrEarningsAmt[1,38])
            {
            }
            column(ArrEaningsAmt39;ArrEarningsAmt[1,39])
            {
            }
            column(ArrEaningsAmt40;ArrEarningsAmt[1,40])
            {
            }
            column(ArrEaningsAmt41;ArrEarningsAmt[1,41])
            {
            }
            column(ArrEaningsAmt42;ArrEarningsAmt[1,42])
            {
            }
            column(ArrEaningsAmt43;ArrEarningsAmt[1,43])
            {
            }
            column(ArrEaningsAmt44;ArrEarningsAmt[1,44])
            {
            }
            column(ArrEaningsAmt45;ArrEarningsAmt[1,45])
            {
            }
            column(ArrEaningsAmt46;ArrEarningsAmt[1,46])
            {
            }
            column(ArrEaningsAmt47;ArrEarningsAmt[1,47])
            {
            }
            column(ArrEaningsAmt48;ArrEarningsAmt[1,48])
            {
            }
            column(ArrEaningsAmt49;ArrEarningsAmt[1,49])
            {
            }
            column(ArrEaningsAmt50;ArrEarningsAmt[1,50])
            {
            }
            column(ArrEaningsAmt51;ArrEarningsAmt[1,51])
            {
            }
            column(ArrEaningsAmt52;ArrEarningsAmt[1,52])
            {
            }
            column(ArrEaningsAmt53;ArrEarningsAmt[1,53])
            {
            }
            column(ArrEaningsAmt54;ArrEarningsAmt[1,54])
            {
            }
            column(ArrEaningsAmt55;ArrEarningsAmt[1,55])
            {
            }
            column(ArrEaningsAmt56;ArrEarningsAmt[1,56])
            {
            }
            column(ArrEaningsAmt57;ArrEarningsAmt[1,57])
            {
            }
            column(ArrEaningsAmt58;ArrEarningsAmt[1,58])
            {
            }
            column(ArrEaningsAmt59;ArrEarningsAmt[1,59])
            {
            }
            column(ArrEaningsAmt60;ArrEarningsAmt[1,60])
            {
            }
            column(ArrEaningsAmt61;ArrEarningsAmt[1,61])
            {
            }
            column(ArrEaningsAmt62;ArrEarningsAmt[1,62])
            {
            }
            column(ArrEaningsAmt63;ArrEarningsAmt[1,63])
            {
            }

            trigger OnAfterGetRecord()
            begin
                BankName:='';
                BankBranch:='';
                IsEmployeesPAmt:=FALSE;
                "Employee Payroll".RESET;
                "Employee Payroll".COPY(EmployeeNew);
                
                //Put here Kimanthi
                AllLoansIntr:=0;
                TotalInterest:=0;
                TotSaccoLnInt:=0;
                
                
                TerminalDues:=0;
                /*
                Earn.RESET;
                Earn.SETRANGE(Code,'009');
                Earn.SETRANGE("Pay Period Filter",DateSpecified);
                Earn.SETRANGE("Employee Filter",EmployeeNew."No.");
                IF Earn.FIND('-') THEN
                Earn.CALCFIELDS(Earn."Total Amount");
                TerminalDues:=Earn."Total Amount";
                */
                IF (EmployeeNew."Basic Pay">=0) OR (TerminalDues>0)  THEN BEGIN
                CfMpr:=0;
                RecordNo := RecordNo + 1;
                ColumnNo := ColumnNo + 1;
                
                FOR j:=1  TO 65 DO
                BEGIN
                  ArrDeductionsAmt[ColumnNo,j]:=0;
                  ArrDeductions[ColumnNo,j]:='';
                  HoursArrayD[ColumnNo,j]:=0;
                END;
                FOR j:=1  TO 65 DO
                BEGIN
                  ArrEarnings[ColumnNo,j]:='';
                  ArrEarningsAmt[ColumnNo,j]:='';
                  CLEAR(HoursArray);
                END;
                
                
                Index:=0;
                Index1:=0;
                Addr[ColumnNo][1] := FORMAT("No.");
                Addr[ColumnNo][2] := FORMAT("First Name")+ ' '+FORMAT("Middle Name")+' '+FORMAT("Last Name");
                Addr[ColumnNo][3] := FORMAT("Middle Name");
                Addr[ColumnNo][4] := FORMAT("Last Name");
                Addr[ColumnNo][5] := FORMAT("Job Title");
                Addr[ColumnNo][6] := FORMAT("Department Code");
                Addr[ColumnNo][7] := FORMAT("Project Code");
                Addr[ColumnNo][8] := FORMAT("Basic Pay");
                Addr[ColumnNo][14] :=FORMAT("Employee Payroll"."P.I.N");
                Addr[ColumnNo][15] :=FORMAT("Employee Payroll"."Bank Account Number");
                
                IF EmpBank.GET("Employee's Bank","Bank Branch") THEN
                BEGIN
                     BankName:=EmpBank.Name;
                     BankBranch:=EmpBank."Name 2";
                END;
                
                 //GrossTaxCharged Added for NIC so that they be able to see the Gross Tax and DepartmentCode
                 IF HREmp.GET("No.") THEN
                 DeptCode:=HREmp."Department Code";
                
                 DimVal.RESET;
                 DimVal.SETRANGE(DimVal.Code,DeptCode);
                 DimVal.SETRANGE(DimVal."Global Dimension No.",3);
                 IF DimVal.FIND('-') THEN BEGIN
                    Department :=DimVal.Name;
                 END;
                
                //Department --Kimanthi
                DeptArr[ColumnNo,1]:=Department;
                
                
                Addr[ColumnNo][16] :=BankBranch;
                Addr[ColumnNo][17] :=BankName;
                
                IF ("Employee Payroll"."Cumm. Basic Pay"=0) AND (BeginDate<>DateSpecified) THEN
                    BEGIN
                     "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter",DateSpecified);
                     "Employee Payroll".CALCFIELDS("Cumm. Basic Pay");
                     EmpArray[ColumnNo][1]:="Employee Payroll"."Cumm. Basic Pay";
                    END;
                  IF EmpBank.GET("Employee's Bank","Bank Branch") THEN
                     BankName:=EmpBank.Name;
                
                 "Employee Payroll".CALCFIELDS("Taxable Allowance","Tax Deductible Amount");
                 "Employee Payroll".CALCFIELDS("Total Allowances","Total Deductions");
                 "Employee Payroll".CALCFIELDS("Benefits-Non Cash","Total Savings","Retirement Contribution");
                   IF BeginDate=DateSpecified THEN
                     BasicSalary:="Employee Payroll"."Basic Pay"+"Employee Payroll"."Basic Sal. Adj."
                   ELSE
                    BasicSalary:="Employee Payroll"."Cumm. Basic Pay";
                
                IF BasicSalary>0 THEN BEGIN
                /*
                IF "Employee Payroll"."Days Worked">0 THEN
                 EmpArray[ColumnNo][1]:=ROUND("Employee Payroll"."Actual Basic Salary",0.01)
                ELSE
                  EmpArray[ColumnNo][1]:=ROUND("Employee Payroll"."Basic Pay",0.01);
                */
                    IF BeginDate=DateSpecified THEN
                       EmpArray[ColumnNo][1]:=ROUND(EmployeeNew."Basic Pay",0.01);
                
                IF EmployeeNew.Pensionable=TRUE THEN BEGIN
                BasicPay[ColumnNo][1]:='Pensionable Pay';
                END ELSE
                 BasicPay[ColumnNo][1]:='Basic Pay';
                
                END;
                
                // Terminal dues calculation
                TerminalDues:=0;
                Earn.RESET;
                Earn.SETRANGE(Code,'009');
                Earn.SETRANGE("Pay Period Filter",DateSpecified);
                Earn.SETRANGE("Employee Filter",EmployeeNew."No.");
                IF Earn.FIND('-') THEN
                Earn.CALCFIELDS(Earn."Total Amount");
                TerminalDues:=Earn."Total Amount";
                IF TerminalDues>0 THEN BEGIN
                   BasicSalary:=0;
                END;
                
                
                
                 TaxableAmount:=BasicSalary+"Employee Payroll"."Taxable Allowance";
                
                 // added to cater for Owner occupier Specific to NIC
                 IF "Employee Payroll"."Home Ownership Status"="Employee Payroll"."Home Ownership Status"::"Owner Occupier"
                  THEN BEGIN
                 IF BeginDate=DateSpecified THEN
                    TaxableAmount:=TaxableAmount-"Employee Payroll"."House Rent"
                 ELSE
                    TaxableAmount:=TaxableAmount-"Employee Payroll"."Owner Occupier";
                 END;
                 // end of addition
                
                 IF "Employee Payroll"."Housed by Employer"  THEN
                 BEGIN
                    CASE Housing OF
                      Housing::Ordinary:
                         "Employee Payroll"."Total Quarters":=0.15*TaxableAmount;
                      Housing::Directors:
                         "Employee Payroll"."Total Quarters":=0.15*TaxableAmount;
                      Housing::Agricultural:
                         "Employee Payroll"."Total Quarters":=0.1*TaxableAmount;
                    END;
                  END;
                
                
                Addr[ColumnNo][9] := FORMAT(TaxableAmount);
                  RightBracket:=FALSE;
                  CompRec.GET;
                  HseLimit:=CompRec."Housing Earned Limit";
                
                
                //JKN 1st Feb 2021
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
                
                IF ((TaxableAmount > HseLimit) AND ("Employee Payroll"."Total Quarters">0)) THEN
                 BEGIN
                    IF "Employee Payroll"."Employer Rent" THEN
                     IF "Employee Payroll"."House Rent" > "Employee Payroll"."Total Quarters" THEN
                      "Employee Payroll"."Total Quarters":="Employee Payroll"."House Rent"
                     ELSE
                      "Employee Payroll"."Total Quarters":="Employee Payroll"."Total Quarters"
                    ELSE
                    "Employee Payroll"."Total Quarters":="Employee Payroll"."Total Quarters"-"Employee Payroll"."House Rent";
                 END;
                
                 IF (BeginDate<>DateSpecified) THEN
                  BEGIN
                  "Employee Payroll".SETRANGE("Pay Period Filter",DateSpecified);
                  "Employee Payroll".CALCFIELDS("Cumulative Quarters");
                  "Employee Payroll"."Total Quarters":="Employee Payroll"."Cumulative Quarters";
                  END;
                 "Employee Payroll"."Total Quarters":=ROUND("Employee Payroll"."Total Quarters",1,'<');
                
                
                 CompRec.GET;
                
                //Checking for Pension Limit to allow for tax
                 retirecontribution:=0;
                 ExcessRetirement:=0;
                 EmpDeductAmnt:=0;
                 retirecontribution:=-"Employee Payroll"."Retirement Contribution";
                 IF retirecontribution > CompRec."Pension Limit Amount" THEN
                  BEGIN
                    ExcessRetirement:=retirecontribution-CompRec."Pension Limit Amount";
                    TaxableAmount:=TaxableAmount+ExcessRetirement
                  END;
                
                
                 //Change Taxable Amount for Secondary Employees to be inclusive of Deductable Allowance - 29th Aug 2023 JKN //Changed again in Dec 2024
                 IF "Employee Payroll"."KCA Secondary Employer" THEN BEGIN
                 EmpDeductAmnt:="Employee Payroll"."Tax Deductible Amount"+retirecontribution;
                 TaxableAmount:=TaxableAmount+"Employee Payroll"."Total Quarters"+EmpDeductAmnt;
                 END ELSE BEGIN
                 EmpDeductAmnt:="Employee Payroll"."Tax Deductible Amount";
                 TaxableAmount:=TaxableAmount+"Employee Payroll"."Total Quarters"+EmpDeductAmnt;
                 END;
                
                //IF USERID = 'KCAU\DEVELOPER' THEN
                //MESSAGE('Tax Deductable =%1, Retirement Contribution =%2',"Employee Payroll"."Tax Deductible Amount",retirecontribution);
                
                //END----Checking for pension Limit
                 ///
                TotalBenefits:=0;
                RetireCont:=0;
                LowInterestBenefits:=0;
                 TotalBenefits:="Employee Payroll"."Benefits-Non Cash";
                 RetireCont:="Employee Payroll"."Tax Deductible Amount"+ExcessRetirement;
                
                 TotalQuarters:="Employee Payroll"."Total Quarters";
                 // housing
                 IF "Employee Payroll"."Home Ownership Status"="Employee Payroll"."Home Ownership Status"::"Owner Occupier"
                  THEN BEGIN
                  IF BeginDate=DateSpecified THEN
                    TotalQuarters:="Employee Payroll"."House Rent"
                  ELSE
                  TotalQuarters:="Employee Payroll"."Owner Occupier";
                  END;
                 //end of housing
                
                //Low Interest Benefits<Kimanthi>
                   TaxableAmount:= TaxableAmount + "Employee Payroll"."Low Interest Benefits";
                   LowInterestBenefits:= "Employee Payroll"."Low Interest Benefits";
                
                 //End of Low Interest benefits
                
                TaxableAmount:=ROUND(TaxableAmount,0.01,'<');
                
                
                //GetTaxBracket(TaxableAmount);
                //IF USERID = 'KCAU\DEVELOPER' THEN
                //MESSAGE('Taxable Amount One =%1',(TaxableAmount));
                
                IncomeTax:=PayrollCodeunit.CalculateTaxableAmount("Employee Payroll","Employee Payroll"."No.",DateSpecified,
                NewRelief,TaxablePayNew,InsuranceReliefNew,TaxChargedNew,finalTax);
                
                TaxableAmount:=TaxablePayNew;
                
                //TaxableAmount:=ROUND(TaxableAmount,1,'>');
                 //GetTaxBracket(TaxableAmount);
                
                 EmpArray[ColumnNo][10]:=IncomeTax;
                
                //JKN 25th April 2020
                IF DateSpecified < CompRec."PayeeRates DateChange" THEN
                relief:=CompRec."Tax Relief Amount"
                ELSE BEGIN
                
                  AssignMatrix.RESET; //KN 13th Jan 2023
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                  AssignMatrix.SETRANGE(AssignMatrix."Tax Relief",TRUE);
                  IF AssignMatrix.FIND('-') THEN
                  relief:=AssignMatrix.Amount
                  ELSE
                   relief:="Employee Payroll"."Tax Relief Amount";
                   //JKN 25th April 2020
                  END;
                
                //Added for PAYEE 2017 JKN 16thNov 2017
                IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
                relief:=1280;
                
                
                
                IF (FORMAT(DateSpecified,0,'<month>')) <> '1' THEN
                 BEGIN
                 EmpRec.RESET;
                 EmpRec.SETRANGE(EmpRec."Pay Period Filter",CALCDATE('-1M',DateSpecified));
                 EmpRec.GET("Employee Payroll"."No.");
                 EmpRec.CALCFIELDS(EmpRec.BfMpr);
                 IF EmpRec."Deduct Relief"=TRUE THEN
                  IncomeTax:=IncomeTax+relief;//+EmpRec.BfMpr;
                
                  EmpArray[ColumnNo][12]:=EmpRec.BfMpr;
                 END
                ELSE
                  IF EmpRec."Deduct Relief"=TRUE THEN
                   IncomeTax:=IncomeTax+relief;    //Added for PAYEE 2017 JKN 16thNov 2017//"Employee Payroll"."Tax Relief Amount";
                
                
                IncomeTax:=ROUND(finalTax,0.01);
                IF IncomeTax > 0 THEN
                 BEGIN
                  CfMpr:=IncomeTax;
                  IncomeTax:=0;
                 END;
                
                RoundedAmt:=0;
                EmployeePAmt:=0;
                AssignMatrix.RESET;
                AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                AssignMatrix.SETRANGE(AssignMatrix.Rounding,TRUE);
                IF AssignMatrix.FIND('-') THEN BEGIN
                RoundedAmt:=AssignMatrix.Amount;
                RoundingDesc:=AssignMatrix.Description;
                END;
                
                //Add Employee pension Amount-------To be part of gross//Kimanthi for KREP
                DefinedContri:=0;
                PayDeduct.RESET;
                PayDeduct.SETCURRENTKEY(PayDeduct.Sorting);
                PayDeduct.SETRANGE(PayDeduct."Employee No","Employee Payroll"."No.");
                PayDeduct.SETRANGE(PayDeduct."Payroll Period",DateSpecified);
                PayDeduct.SETRANGE(Type,PayDeduct.Type::Deduction);
                PayDeduct.SETRANGE(PayDeduct.Retirement,TRUE);
                PayDeduct.SETRANGE(PayDeduct."Tax Deductible",TRUE);
                IF PayDeduct.FIND('-') THEN BEGIN
                REPEAT                    //-----Repeat added
                //EmployeePAmt:=EmployeePAmt+ABS(PayDeduct.Amount);
                UNTIL PayDeduct.NEXT=0;
                END;
                
                //
                NetPay:=BasicSalary+"Employee Payroll"."Total Allowances"+EmployeePAmt
                +"Employee Payroll"."Total Deductions"+IncomeTax+"Employee Payroll"."Total Savings";
                
                NetPay:=NetPay+RoundedAmt;
                
                 //Changed by kimanthi to cater for either up or
                 CLEAR(DecimalAMT);
                 IF NetPay > 0 THEN BEGIN
                    EVALUATE(AmountText,FORMAT(NetPay));
                    NetPayLength:=STRLEN(AmountText);
                    SpacePos:=STRPOS(AmountText,'.');
                    DecimalText:=COPYSTR(AmountText,SpacePos+1,1);
                    EVALUATE(DecimalAMT,FORMAT(DecimalText));
                END;
                
                    DecimalAMT:=DecimalAMT;
                    IF DecimalAMT>=5 THEN BEGIN
                       RoundedNetPay:=ROUND(NetPay,1,'>');
                       diff:=NetPay-RoundedNetPay;
                       NetPay:= RoundedNetPay;
                    END;
                    IF DecimalAMT<5 THEN BEGIN
                       RoundedNetPay:=ROUND(NetPay,1,'<');
                       diff:=NetPay-RoundedNetPay;
                       NetPay:= RoundedNetPay;
                    END;
                  //End of Rounding Change.
                Addr[ColumnNo][10] := FORMAT(IncomeTax);
                Addr[ColumnNo][11] := FORMAT(ROUND(NetPay));
                Addr[ColumnNo][12] := FORMAT(ROUND("Employee Payroll"."Total Deductions"+IncomeTax+"Employee Payroll"."Total Savings"));
                Addr[ColumnNo][13] := FORMAT(BasicSalary+"Employee Payroll"."Total Allowances");
                
                EmpArray[ColumnNo][2]:=IncomeTax;
                EmpArray[ColumnNo][3]:=NetPay;
                EmpArray[ColumnNo][4]:="Employee Payroll"."Total Deductions"+IncomeTax+"Employee Payroll"."Total Savings";
                
                EmpArray[ColumnNo][5]:= ROUND(BasicSalary,0.01)+ROUND("Employee Payroll"."Total Allowances",0.01)+EmployeePAmt;
                
                EmpArray[ColumnNo][6]:="Employee Payroll"."Benefits-Non Cash";
                EmpArray[ColumnNo][7]:=BasicSalary+"Employee Payroll"."Taxable Allowance";
                
                EmpArray[ColumnNo][8]:="Employee Payroll"."Tax Deductible Amount"+ExcessRetirement;
                
                EmpArray[ColumnNo][9]:="Employee Payroll"."Total Quarters";
                
                //JKN 25th April 2020
                IF DateSpecified < CompRec."PayeeRates DateChange" THEN
                EmpArray[ColumnNo][11]:=ROUND(CompRec."Tax Relief Amount",0.01)
                ELSE
                EmpArray[ColumnNo][11]:=ROUND(relief,0.01);//JKN 13th Feb 2023
                //JKN 25th April 2020
                
                //Added for PAYEE 2017 JKN 16thNov 2017
                IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
                EmpArray[ColumnNo][11]:=ROUND(1280,0.01);
                
                //MESSAGE(FORMAT(EmpArray[ColumnNo][11]));
                
                
                EmpArray[ColumnNo][13]:=CfMpr;
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Tax Deductible to Date","Employee Payroll"."SSF Employer to Date");
                
                IF NOT "Employee Payroll"."Pays tax?" THEN
                 BEGIN
                 EmpArray[ColumnNo][7]:=0;
                 EmpArray[ColumnNo][8]:=0;
                 EmpArray[ColumnNo][9]:=0;
                 EmpArray[ColumnNo][10]:=0;
                 EmpArray[ColumnNo][11]:=0;
                 EmpArray[ColumnNo][12]:=0;
                 EmpArray[ColumnNo][13]:=0;
                 END;
                
                //************************************************************************//JKN Feb 2023
                EarngingCount:=0;
                PayDeduct.RESET;
                PayDeduct.SETCURRENTKEY(PayDeduct.Sorting);
                PayDeduct.SETRANGE(PayDeduct."Employee No","Employee Payroll"."No.");
                PayDeduct.SETRANGE(PayDeduct."Payroll Period",DateSpecified);
                PayDeduct.SETRANGE(Type,PayDeduct.Type::Payment);
                PayDeduct.SETRANGE(PayDeduct.Rounding,FALSE);
                PayDeduct.SETRANGE(PayDeduct."Tax Relief",FALSE);
                PayDeduct.SETRANGE(PayDeduct."Non-Cash Benefit",TRUE); //JKN 2023
                EarngingCount:=PayDeduct.COUNT;
                
                Index:=1;
                IF PayDeduct.FIND('-') THEN
                    REPEAT
                    HoursBal:=0;
                      IF Pay.GET(PayDeduct.Code) THEN
                       BEGIN
                       IF Pay."Insurance Relief"=TRUE THEN BEGIN
                         HasInsurance:=TRUE;
                         InsurEARN:=PayDeduct.Amount;
                         EarngingCount:=EarngingCount-1;
                       END;
                
                       IF Pay."Earning Type"=Pay."Earning Type"::"NHIF Relief" THEN BEGIN // JKN 2023
                       HasNHIFInsurance:=TRUE;
                       NHIFInsurEARN:=PayDeduct.Amount;
                       END;
                
                       IF Pay."Earning Type"=Pay."Earning Type"::"HSLevy Relief" THEN BEGIN // JKN 2023
                       HSLevy:=TRUE;
                       HSLevyEARN:=PayDeduct.Amount;
                       END;
                
                       IF Pay."Earning Type"=Pay."Earning Type"::"SHIF Relief" THEN BEGIN // JKN 2023
                       HasSHAInsurance:=TRUE;
                       SHAInsurEARN:=PayDeduct.Amount;
                       END;
                
                       IF Pay."Show Balance"  THEN
                        BEGIN
                         Pay.SETRANGE("Employee Filter","Employee Payroll"."No.");
                         Pay.SETRANGE("Pay Period Filter",0D,DateSpecified);
                         Pay.CALCFIELDS("Total Amount");
                         IF Pay."Overtime Factor" >0 THEN
                          HoursBal:=PayDeduct."No. of Units"
                         ELSE BEGIN
                          HoursBal:=Pay."Total Amount";
                         Pay.RESET;
                         Pay.SETRANGE("Employee Filter","Employee Payroll"."No.");
                         Pay.CALCFIELDS("Opening Balance");
                         HoursBal:=HoursBal+Pay."Opening Balance";
                
                       END;
                     END;
                    END;
                
                   IF Pay."Insurance Relief"=FALSE THEN BEGIN
                
                    ArrEarnings[ColumnNo,Index]:=PayDeduct.Description;
                    EVALUATE(ArrEarningsAmt[ColumnNo,Index],FORMAT(PayDeduct.Amount));
                
                    //Chek Decimal Places--Set them to two
                    ArrEarningsAmt[ColumnNo,Index]:=ChckRound(ArrEarningsAmt[ColumnNo,Index]);
                
                    HoursArray[ColumnNo,Index]:=ABS(HoursBal);
                    Index:=Index+1;
                
                  END;
                
                  UNTIL PayDeduct.NEXT=0;
                
                //***************************************************************************
                EarngingCount:=0;
                PayDeduct.RESET;
                PayDeduct.SETCURRENTKEY(PayDeduct.Sorting);
                PayDeduct.SETRANGE(PayDeduct."Employee No","Employee Payroll"."No.");
                PayDeduct.SETRANGE(PayDeduct."Payroll Period",DateSpecified);
                PayDeduct.SETRANGE(Type,PayDeduct.Type::Payment);
                PayDeduct.SETRANGE(PayDeduct.Rounding,FALSE);
                PayDeduct.SETRANGE(PayDeduct."Tax Relief",FALSE);
                PayDeduct.SETRANGE(PayDeduct."Non-Cash Benefit",FALSE); //JKN 2023
                EarngingCount:=PayDeduct.COUNT;
                
                Index:=1;
                IF PayDeduct.FIND('-') THEN
                    REPEAT
                
                    HoursBal:=0;
                      IF Pay.GET(PayDeduct.Code) THEN
                       BEGIN
                
                       IF Pay."Show Balance"  THEN
                        BEGIN
                         Pay.SETRANGE("Employee Filter","Employee Payroll"."No.");
                         Pay.SETRANGE("Pay Period Filter",0D,DateSpecified);
                         Pay.CALCFIELDS("Total Amount");
                         IF Pay."Overtime Factor" >0 THEN
                          HoursBal:=PayDeduct."No. of Units"
                         ELSE BEGIN
                          HoursBal:=Pay."Total Amount";
                         Pay.RESET;
                         Pay.SETRANGE("Employee Filter","Employee Payroll"."No.");
                         Pay.CALCFIELDS("Opening Balance");
                         HoursBal:=HoursBal+Pay."Opening Balance";
                
                       END;
                     END;
                    END;
                
                   //IF Pay."Insurance Relief"=FALSE THEN BEGIN
                
                    ArrEarnings[ColumnNo,Index]:=PayDeduct.Description;
                    EVALUATE(ArrEarningsAmt[ColumnNo,Index],FORMAT(PayDeduct.Amount));
                
                    //Chek Decimal Places--Set them to two
                    ArrEarningsAmt[ColumnNo,Index]:=ChckRound(ArrEarningsAmt[ColumnNo,Index]);
                
                    HoursArray[ColumnNo,Index]:=ABS(HoursBal);
                    Index:=Index+1;
                
                  //END;
                
                  UNTIL PayDeduct.NEXT=0;
                
                
                //************************************************************************** JKN Feb 2023
                
                //Added to Sort Out Lost days worked
                IF "Employee Payroll"."Days Worked">0 THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Lost Days Amount';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(-("Employee Payroll"."Actual Basic Salary"-"Employee Payroll"."Basic Pay")));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                /*
                //Add Pension here -employees amount--------------------------------------------------------------------------
                EmployeePAmt:=0;
                PayDeduct.RESET;
                PayDeduct.SETCURRENTKEY(PayDeduct.Sorting);
                PayDeduct.SETRANGE(PayDeduct."Employee No","Employee Payroll"."No.");
                PayDeduct.SETRANGE(PayDeduct."Payroll Period",DateSpecified);
                PayDeduct.SETRANGE(Type,PayDeduct.Type::Deduction);
                PayDeduct.SETRANGE(PayDeduct.Retirement,TRUE);
                PayDeduct.SETRANGE(PayDeduct."Tax Deductible",FALSE);
                IF PayDeduct.FIND('-') THEN BEGIN
                REPEAT
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:=PayDeduct.Description;
                EmployeePAmt:=EmployeePAmt+ABS(PayDeduct.Amount);
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(PayDeduct.Amount)));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                UNTIL PayDeduct.NEXT=0;
                END;
                */
                // Line before Gross Pay
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='GROSS PAY';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(EmpArray[ColumnNo,5]));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                
                //
                //*********************************
                //Tax Details
                EarngingCount:=EarngingCount+2;
                ArrEarnings[ColumnNo,EarngingCount]:='Tax Computation';
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                
                
                //Loop to get and post Details
                
                GetTaxDeductible.RESET;
                GetTaxDeductible.SETRANGE(GetTaxDeductible."Employee No","Employee Payroll"."No.");
                GetTaxDeductible.SETRANGE(GetTaxDeductible."Tax Deductible",TRUE);
                GetTaxDeductible.SETRANGE(GetTaxDeductible.Retirement,TRUE);
                IF GetTaxDeductible.FIND('-') THEN BEGIN
                 DefinedContri:=0;
                REPEAT
                /*
                 EarngingCount:=EarngingCount+1;
                 ArrEarnings[ColumnNo,EarngingCount]:='    '+GetTaxDeductible.Description;
                 EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(GetTaxDeductible.Amount)));
                 ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                 */
                //DefinedContri:=DefinedContri+ABS(GetTaxDeductible.Amount);
                UNTIL GetTaxDeductible.NEXT=0;
                
                
                  //Pension Contribution
                 //IF DefinedContri>0 THEN BEGIN
                
                 EarngingCount:=EarngingCount+1;
                 ArrEarnings[ColumnNo,EarngingCount]:='Less Defined Contribution';
                
                 EarngingCount:=EarngingCount+1;
                 ArrEarnings[ColumnNo,EarngingCount]:='    '+'Tax Deductible Contribution';
                 //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmployeePAmt+DefinedContri)));
                
                 //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS("Employee Payroll"."Tax Deductible Amount")-ExcessRetirement)); //+ExcessRetirement JKN added Dec 2024
                  EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpDeductAmnt)-ExcessRetirement)); //+ExcessRetirement JKN added Dec 2024
                 ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                 END;
                //END;
                
                
                //Just to Make sure that if low interest income is less or equal to Zero its not written--Kimanthi
                
                IF LowInterestBenefits>0 THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Benefits';
                //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(EmpArray[ColumnNo,8]));
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(LowInterestBenefits));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                //Just to Make sure that if Owner occupier  is less or equal to Zero its not written--Kimanthi
                IF "Employee Payroll"."Home Ownership Status"="Employee Payroll"."Home Ownership Status"::"Owner Occupier" THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Owner Occupier Interest';
                //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(EmpArray[ColumnNo,8]));
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT("Employee Payroll"."House Rent"));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Chargeable Amount';
                //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,7])));---Kimanthi Was showing wrong Taxable amount
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(TaxableAmount));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Taxed Charged';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,10])));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                //IF EmpRec."Deduct Relief"=TRUE THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Personal Relief';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,11])));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                //END;
                
                //insurance tax relief
                IF HasInsurance THEN BEGIN
                HasInsurance:=FALSE;
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Insurance Tax Relief';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(InsurEARN)));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                IF HasNHIFInsurance THEN BEGIN //JKN 13th Feb 2023
                HasNHIFInsurance:=FALSE;
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='NHIF Relief';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(NHIFInsurEARN)));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                IF HasSHAInsurance THEN BEGIN //JKN 23rd Oct 2024
                HasSHAInsurance:=FALSE;
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='SHIF Relief';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(SHAInsurEARN)));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                IF HSLevy THEN BEGIN //JKN 20th May 2024
                HSLevy:=FALSE;
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='HSLevy Relief';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(HSLevyEARN)));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                
                //Tax Charged
                EarngingCount:=EarngingCount+1;
                
                ArrEarnings[ColumnNo,EarngingCount]:='Tax Payable';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,2])));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                //End Tax Charged
                
                EarngingCount:=EarngingCount+2;
                ArrEarnings[ColumnNo,EarngingCount]:='Deductions';
                //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(EmpArray[ColumnNo,8]));
                
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                
                //Just skip one line before  writing PAYE --Kimanthi
                   //EarngingCount:=EarngingCount+2;
                    EarngingCount:=EarngingCount+1;
                
                ArrEarnings[ColumnNo,EarngingCount]:='PAYE';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,2])));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                EarngingCount:=EarngingCount+1;
                
                //Reset Helb loans
                OriginalLoan:=0;
                LoanBalance:=0;
                
                //************************************************************************
                DeductionCount:=0;
                PayDeduct.RESET;
                PayDeduct.SETCURRENTKEY(PayDeduct.Sorting);
                PayDeduct.SETRANGE(PayDeduct."Employee No","Employee Payroll"."No.");
                PayDeduct.SETRANGE(PayDeduct."Payroll Period",DateSpecified);
                PayDeduct.SETRANGE(Type,PayDeduct.Type::Deduction);
                PayDeduct.SETRANGE(PayDeduct.Rounding,FALSE);
                DeductionCount:=PayDeduct.COUNT;
                
                DeductionCount:=DeductionCount+EarngingCount;
                
                Index1:=EarngingCount;
                  IF Index1=0 THEN
                     Index1:=1;
                
                IF PayDeduct.FIND('-') THEN
                   REPEAT
                     IsEmployeesPAmt:=FALSE;
                    HoursBal:=0;
                    IF Ded.GET(PayDeduct.Code) THEN
                     BEGIN
                      IF Ded."Show Balance" THEN
                       BEGIN
                        Ded.SETRANGE("Employee Filter","Employee Payroll"."No.");
                        Ded.SETRANGE("Pay Period Filter",0D,DateSpecified);
                        Ded.CALCFIELDS("Total Amount");
                        IF PayDeduct."Loan Repay" THEN
                         BEGIN
                         IF Loans1.GET(PayDeduct.Code,"Employee Payroll"."No.") THEN
                          BEGIN
                           Loans1.SETRANGE("Date Filter",0D,DateSpecified);
                           Loans1.CALCFIELDS("Amount Paid","Interest Repaid to Date","Amount Paid","Cumm. Period Repayments");
                           //HoursBal:=Loans1."Loan Amount"-Loans1."Cumm. Period Repayments";
                           HoursBal:=(Loans1."Loan Amount"-ABS(Loans1."Amount Paid"));
                           HoursArrayD[ColumnNo,Index1]:=HoursBal;
                          END;
                        END
                       ELSE
                       BEGIN
                        HoursBal:=Ded."Total Amount";
                        Ded.RESET;
                        Ded.SETRANGE("Employee Filter","Employee Payroll"."No.");
                        Ded.CALCFIELDS("Opening Balance");
                        HoursBal:=HoursBal+Ded."Opening Balance";
                        HoursArrayD[ColumnNo,Index1]:=ABS(HoursBal);
                       END;
                      END;
                    END;
                     IF PayDeduct.Code='590' THEN BEGIN
                      Nssfcomp:=ABS(PayDeduct."Employer Amount");
                      Nssfcomptext:='NSSF(Company)';
                     END;
                    IF Loans2.GET(PayDeduct.Code,PayDeduct."Employee No") THEN BEGIN
                     IF Loans2."HELB LOAN"=TRUE THEN BEGIN
                      LoanDesc:='';
                      LoanDesc1:='';
                      OriginalLoan:=0;
                      LoanBalance:=0;
                      LoanDesc:='HELB Loan Balance';
                      LoanDesc1:='HELB Loan-Principal';
                      OriginalLoan:=Loans2."Original Loan Amount";
                     LoanBalance:=HoursBal;
                 END;
                 END;
                
                 IF PayDeduct.Retirement=TRUE THEN BEGIN
                    IF PayDeduct."Tax Deductible"=FALSE THEN
                    IsEmployeesPAmt:=TRUE
                
                 END;
                 IF IsEmployeesPAmt=FALSE THEN BEGIN
                
                
                    ArrDeductions[ColumnNo,Index1]:=PayDeduct.Description;
                    ArrDeductionsAmt[ColumnNo,Index1]:=PayDeduct.Amount;
                    //New
                    ArrEarnings[ColumnNo,Index1]:=PayDeduct.Description;
                    EVALUATE(ArrEarningsAmt[ColumnNo,Index1],FORMAT(ABS(PayDeduct.Amount)));
                
                     //Check Decimal Places--Set to two
                     ArrEarningsAmt[ColumnNo,Index1]:=ChckRound(ArrEarningsAmt[ColumnNo,Index1]);
                
                    HoursArray[ColumnNo,Index1]:=ABS(HoursBal);
                   Index1:=Index1+1;
                
                //Show Interest on Payslip
                IF PayDeduct."Interest Amount">0 THEN BEGIN
                    ArrEarnings[ColumnNo,Index1]:=PayDeduct.Description+' '+'Intr.';
                    EVALUATE(ArrEarningsAmt[ColumnNo,Index1],FORMAT(ABS(ROUND(PayDeduct."Interest Amount",0.05,'>'))));
                    ArrEarningsAmt[ColumnNo,Index1]:=ChckRound(ArrEarningsAmt[ColumnNo,Index1]);
                    TotalInterest:= TotalInterest+ROUND(PayDeduct."Interest Amount",0.05,'>');
                
                    Index1:=Index1+1;
                END;
                
                
                END;
                //
                UNTIL PayDeduct.NEXT=0;
                 //Add Interest to deductible amounts here and deduct from the net amount.
                AllLoansIntr:=TotalInterest+TotSaccoLnInt;
                EmpArray[ColumnNo][4]:="Employee Payroll"."Total Deductions"+IncomeTax+"Employee Payroll"."Total Savings"-AllLoansIntr;
                //Net Pay will also be affected by Interest
                EmpArray[ColumnNo][3]:=NetPay-AllLoansIntr;
                 //
                
                
                
                //EarngingCount:=Index1+1; //Had large Space after listing deductions--Kimanthi
                
                EarngingCount:=Index1-1;
                /*
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                */
                
                EarngingCount:=EarngingCount+2;
                ArrEarnings[ColumnNo,EarngingCount]:='TOTAL DEDUCTIONS';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,4])));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                /*This was creating Large space---Kimanthi
                EarngingCount:=EarngingCount+2;
                ArrEarnings[ColumnNo,EarngingCount]:='Net Pay';
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                 */
                //Rounded Amt
                //Net pay
                /*
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:=RoundingDesc;
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(RoundedAmt));
                */
                //Net pay
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='NET PAYABLE TO BANK';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(EmpArray[ColumnNo,3])));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                //Add two lines after net pay
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                //bANK DETAILS BROUGHT HERE
                //BANK
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='EMPLOYEE BANK';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],BankName);
                
                
                //BANK
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='BANK BRANCH';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],BankBranch);
                
                //Account No.
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='ACCOUNT NO.';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],EmployeeNew."Bank Account Number");
                
                //eND BANK DETAILS
                
                // Information---------------------------Comment Out Information not needed  JK
                EarngingCount:=EarngingCount+2;
                /*
                ArrEarnings[ColumnNo,EarngingCount]:='Information';
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                
                //NSSF
                IF Nssfcomp>0 THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:=Nssfcomptext;
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(Nssfcomp));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                //Low Interest benefit
                IF LowInterestBenefits>0 THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Low Interest Benefits';
                //EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(EmpArray[ColumnNo,8]));
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(LowInterestBenefits));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                //Make sure that Helb is written only if it exists
                IF OriginalLoan>0 THEN BEGIN
                //helb
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:=LoanDesc;
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(LoanBalance));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                //helb
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:=LoanDesc1;
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(OriginalLoan));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                
                //Rounding
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='Rounding Effect C/F';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(diff));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                
                {
                //Loop through Company Loans
                CompLoans.RESET;
                CompLoans.SETRANGE(CompLoans.Employee,"Employee Payroll"."No.");
                CompLoans.SETRANGE(CompLoans."HELB LOAN",FALSE);
                IF CompLoans.FIND('-') THEN BEGIN
                
                REPEAT
                TotCompLNBal:=0;
                CompLoans.CALCFIELDS(CompLoans."Amount Paid",CompLoans."Interest Repaid to Date");
                
                IF Ded.GET(CompLoans.Code) THEN
                LnAmtRepaid:=ABS(CompLoans."Amount Paid");
                //TotCompLNBal:=CompLoans."Loan Amount"-LnAmtRepaid;
                LoansAssMatrix.RESET;
                LoansAssMatrix.SETRANGE(LoansAssMatrix."Employee No",CompLoans.Employee);
                LoansAssMatrix.SETRANGE(LoansAssMatrix."Payroll Period",DateSpecified);
                LoansAssMatrix.SETRANGE(LoansAssMatrix.Code,CompLoans.Code);
                IF LoansAssMatrix.FIND('-') THEN
                   TotCompLNBal:=CompLoans."Outstanding Amount"-ABS(LoansAssMatrix.Amount);
                IF TotCompLNBal>0 THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:=Ded.Description+' Bal';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(TotCompLNBal));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                UNTIL CompLoans.NEXT=0;
                END;
                }
                
                //Show Balances
                HoursBal:=0;
                Ded.RESET;
                Ded.SETRANGE("Employee Filter","Employee Payroll"."No.");
                Ded.SETRANGE("Pay Period Filter",0D,DateSpecified);
                Ded.SETRANGE(Ded."Show Balance",TRUE);
                IF Ded.FIND('-') THEN BEGIN
                REPEAT
                Ded.CALCFIELDS("Opening Balance");
                Ded.CALCFIELDS("Total Amount");
                HoursBal:=Ded."Total Amount";
                HoursBal:=ABS(HoursBal)+ABS(Ded."Opening Balance");
                IF Ded."Pension Scheme"=TRUE THEN BEGIN
                   HoursBal:=HoursBal+ABS(Ded."Total Amount");
                //Check whether Employee has voluntary Contribution
                   AssignMatrix.RESET;
                   AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                   AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                   AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                   IF AssignMatrix.FIND('-') THEN BEGIN
                      Deduct.RESET;
                      //Deduct.SETRANGE(Deduct.Code,Ded.Code);
                      Deduct.SETRANGE(Deduct."Voluntary Pension",TRUE);
                      IF Deduct.FIND('-') THEN
                         AssignMatrix.SETRANGE(AssignMatrix.Code,Deduct.Code);
                         IF AssignMatrix.FIND('-') THEN
                         HoursBal:=HoursBal+ABS(AssignMatrix.Amount);
                   END;
                END;
                
                IF HoursBal>0 THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:= Ded.Description+' '+'Balance';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(HoursBal));
                ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                UNTIL Ded.NEXT=0;
                END;
                
                {ADDED BY TONY TO SHOW LOAN BALANCES}
                PayDeduct.RESET;
                PayDeduct.SETRANGE(PayDeduct."Employee No","Employee Payroll"."No.");
                PayDeduct.SETRANGE(PayDeduct."Payroll Period",DateSpecified);
                PayDeduct.SETRANGE(Type,PayDeduct.Type::Deduction);
                IF PayDeduct.FIND('-') THEN
                REPEAT
                IF PayDeduct."Outstanding Amount" <> 0 THEN BEGIN
                 EarngingCount:=EarngingCount+1;
                 ArrEarnings[ColumnNo,EarngingCount]:='-'+PayDeduct.Description+' '+'Balance';
                 EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],FORMAT(ABS(ROUND(PayDeduct."Outstanding Amount",0.05,'>'))));
                 ArrEarningsAmt[ColumnNo,EarngingCount]:=ChckRound(ArrEarningsAmt[ColumnNo,EarngingCount]);
                END;
                UNTIL PayDeduct.NEXT = 0;
                {END TONY LOAN BALANCE}
                
                *///----------------------------------------------- Comment Out Information not needed  JK
                
                // Other Information--Another column for other informationsss---kimanthi
                EarngingCount:=EarngingCount+2;
                ArrEarnings[ColumnNo,EarngingCount]:='Employee Details';
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                
                //PIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='P.I.N NUMBER';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],EmployeeNew."P.I.N");
                /*
                //BANK
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='EMPLOYEE BANK';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],BankName);
                
                
                //BANK
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='BANK BRANCH';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],BankBranch);
                
                //Account No.
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='ACCOUNT NO.';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],EmployeeNew."Bank Account Number");
                */
                //NSSF No
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='NSSF No.';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],EmployeeNew."Social Security No.");
                
                
                //NHIF No.
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='NHIF No.';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],EmployeeNew."N.H.I.F No");
                
                //Kenya Bankers Sacco No.
                HREmp.RESET;
                IF HREmp.GET(EmployeeNew."No.") THEN BEGIN
                IF HREmp."Co-Operative No"<>'' THEN BEGIN
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='KENYA BANKERS SACCO No.';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],HREmp."Co-Operative No");
                END;
                END;
                
                
                EarngingCount:=EarngingCount+1;
                ArrEarningsAmt[ColumnNo,EarngingCount]:='************************************';
                ArrEarnings[ColumnNo,EarngingCount]:='************************************';
                
                 IF CompRec.GET THEN
                 PayMessage:=CompRec."Payroll Message";
                
                //Payslip Message
                EarngingCount:=EarngingCount+1;
                //----JK  ArrEarnings[ColumnNo,EarngingCount]:='PAYSLIP MESSAGE';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],PayMessage);
                
                
                //End of Payslip
                EarngingCount:=EarngingCount+1;
                ArrEarnings[ColumnNo,EarngingCount]:='*************************END OF';
                EVALUATE(ArrEarningsAmt[ColumnNo,EarngingCount],'PAYSLIP*************************');
                
                
                
                //Messages
                CompRec.GET;
                Message1:=CompRec."General Payslip Message";
                
                Message2[ColumnNo,1]:=EmployeeNew."Payslip Message";
                
                
                CoinageAnalysis(NetPay,ColumnNo);
                IF (RecordNo = NoOfRecords) AND (ColumnNo<3) THEN BEGIN
                 FOR i :=ColumnNo+1 TO NoOfColumns DO
                 BEGIN
                  CLEAR(Addr[i]);
                  CLEAR(EmpArray[i]);
                  CLEAR(DenomArray[i]);
                  CLEAR(NoOfUnitsArray[i]);
                  CLEAR(PayModeArray[i]);
                  BankName:='';
                  BankBranch:='';
                  CLEAR(ArrDeductionsAmt[i]);
                  CLEAR(ArrEarningsAmt[i]);
                  CLEAR(ArrEarnings[i]);
                  CLEAR(ArrDeductions[i]);
                  CLEAR(HoursArray[i]);
                  CLEAR(HoursArrayD[i]);
                 END;
                  ColumnNo := 0;
                END ELSE
                BEGIN
                 IF ColumnNo = NoOfColumns THEN
                    ColumnNo := 0;
                END;
                
                END;  //End filtering basic pay =0

            end;

            trigger OnPreDataItem()
            begin
                CoRec.GET;
                CoName:=CoRec.Name;

                PeriodDateFilterText:= EmployeeNew.GETFILTER("Pay Period Filter");
                EVALUATE(DateSpecified,FORMAT(PeriodDateFilterText));

                IF BeginDate=DateSpecified THEN
                "Employee Payroll".SETRANGE(Status,"Employee Payroll".Status::Active);
                NoOfRecords := COUNT;
                NoOfColumns := 1;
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
          PayPeriodtext:=EmployeeNew.GETFILTER("Pay Period Filter");
          IF PayPeriodtext='' THEN
          ERROR('Pay period must be specified for this report');


          DateSpecified:=EmployeeNew.GETRANGEMIN("Pay Period Filter");
          HoldDate:=EmployeeNew.GETRANGEMIN("Pay Period Filter");
           IF PayPeriod.GET(DateSpecified) THEN
          PayPeriodtext:=PayPeriod.Name;
          Year:=DATE2DMY(HoldDate,3);

          PayPeriodtext:= PayPeriodtext+'-'+ FORMAT(Year);

          EndDate:=CALCDATE('1M',DateSpecified-1);
    end;

    var
        Addr: array [10,30] of Text[250];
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
        ArrEarnings: array [3,65] of Text[250];
        ArrDeductions: array [3,65] of Text[250];
        Index: Integer;
        Index1: Integer;
        j: Integer;
        ArrEarningsAmt: array [3,65] of Text[60];
        ArrDeductionsAmt: array [3,65] of Decimal;
        PayMessage: Text[250];
        Year: Integer;
        EmpArray: array [10,15] of Decimal;
        HoldDate: Date;
        DenomArray: array [3,12] of Text[50];
        NoOfUnitsArray: array [3,12] of Integer;
        AmountArray: array [3,12] of Decimal;
        PayModeArray: array [3] of Text[30];
        HoursArray: array [3,65] of Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        TaxCode: Code[10];
        HoursBal: Decimal;
        Pay: Record Earnings;
        Ded: Record Deductions;
        Loans1: Record "Loans transactions";
        HoursArrayD: array [3,65] of Decimal;
        BankBranch: Text[30];
        CoRec: Record "Control Information";
        CoName: Text[30];
        retirecontribution: Decimal;
        EarngingCount: Integer;
        DeductionCount: Integer;
        EarnAmount: Decimal;
        GrossTaxCharged: Decimal;
        DimVal: Record "Dimension Value";
        Department: Text[60];
        LowInterestBenefits: Decimal;
        SpacePos: Integer;
        NetPayLength: Integer;
        AmountText: Text[30];
        DecimalText: Text[30];
        DecimalAMT: Decimal;
        InsuranceRelief: Decimal;
        InsuranceReliefText: Text[30];
        PayrollCodeunit: Codeunit Payroll;
        IncometaxNew: Decimal;
        NewRelief: Decimal;
        TaxablePayNew: Decimal;
        InsuranceReliefNew: Decimal;
        TaxChargedNew: Decimal;
        finalTax: Decimal;
        TotalBenefits: Decimal;
        RetireCont: Decimal;
        TotalQuarters: Decimal;
        "Employee Payroll": Record "Employee Payroll";
        PayMode: Text[30];
        Intex: Integer;
        NetPay1: Decimal;
        Principal: Decimal;
        Interest: Decimal;
        Desc: Text[50];
        dedrec: Record Deductions;
        RoundedNetPay: Decimal;
        diff: Decimal;
        CFWD: Decimal;
        Nssfcomptext: Text[30];
        Nssfcomp: Decimal;
        LoanDesc: Text[60];
        LoanDesc1: Text[60];
        Deduct: Record Deductions;
        Loans2: Record "Loans transactions";
        OriginalLoan: Decimal;
        LoanBalance: Decimal;
        Message1: Text[250];
        Message2: array [3,1] of Text[250];
        DeptArr: array [3,1] of Text[60];
        BasicPay: array [3,1] of Text[250];
        InsurEARN: Decimal;
        NHIFInsurEARN: Decimal;
        HasInsurance: Boolean;
        HREmp: Record "HR Employee";
        RoundedAmt: Decimal;
        TerminalDues: Decimal;
        Earn: Record Earnings;
        AssignMatrix: Record "Assignment Matrix";
        RoundingDesc: Text[60];
        TotalInterest: Decimal;
        SaccoLoans: Record "Store Requistion Lines";
        SaccoLnInt: Decimal;
        TotSaccoLnInt: Decimal;
        AllLoansIntr: Decimal;
        GetTaxDeductible: Record "Assignment Matrix";
        TotSaccoLNs: Decimal;
        CompLoans: Record "Loans transactions";
        TotCompLNBal: Decimal;
        EmpstimaSavings: Record Customer;
        StimaInvBal: Decimal;
        PensionBal: Decimal;
        InsuranceBal: Decimal;
        IsEmployeesPAmt: Boolean;
        EmployeePAmt: Decimal;
        LnAmtRepaid: Decimal;
        LoansAssMatrix: Record "Assignment Matrix";
        DefinedContri: Decimal;
        LoanBal: Decimal;
        PeriodDateFilterText: Text;
        DeptCode: Code[20];
        HasNHIFInsurance: Boolean;
        HasSHAInsurance: Boolean;
        HSLevy: Boolean;
        HSLevyEARN: Decimal;
        SHAInsurEARN: Decimal;
        BracketTable: Record "51523172";
        EmpDeductAmnt: Decimal;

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
          IncomeTax:=-TotalTax;
          IF NOT "Employee Payroll"."Pays tax?" THEN
          IncomeTax:=0;
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
        IF PayPeriod.FIND('-') THEN
        BEGIN
        PayPeriodtext:=PayPeriod.Name;
        BeginDate:=PayPeriod."Starting Date";
        END;
    end;

    procedure GetTaxBracket1(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
                 AmountRemaining:=TaxableAmount;
                     TaxTable.FIND('-');
                   REPEAT
                  IF AmountRemaining<=0 THEN
                  EndTax:=TRUE
                  ELSE
                  BEGIN
                  IF AmountRemaining>=TaxTable."Taxable Amount" THEN
                  Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
                  ELSE
                  BEGIN
                  Tax:=AmountRemaining*TaxTable.Percentage/100;
                  EndTax:=TRUE;
                  END;
                  AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
                  //IF EndTax=FALSE THEN
                  TotalTax:=TotalTax+Tax;
                  END;
                  UNTIL (TaxTable.NEXT=0);
                 PAYE:=-TotalTax;
    end;

    procedure CoinageAnalysis(var NetPay: Decimal;var ColNo: Integer)
    var
        Index: Integer;
        Intex: Integer;
    begin
        /*Index:=1;
        Intex:=1;
        FOR Intex:=1 TO 12 DO
        BEGIN
        REPEAT
        CLEAR(NoOfUnitsArray[ColNo][Intex]);
        CLEAR(DenomArray[ColNo][Index]);
        Index:=Index+1;
        Intex:=Intex+1;
        UNTIL Index > 12;
        END;
        */
        
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::Cash THEN
           PayModeArray[ColNo]:='Cash';
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::Bank THEN
           PayModeArray[ColNo]:='Bank';
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::"Bank Transfer" THEN
            PayModeArray[ColNo]:='Bank Transfer';
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::Cheque THEN
            PayModeArray[ColNo]:='Cheque';
        Index:=12;
        /*IF CoinageTable.FIND('-') THEN
        BEGIN
        REPEAT
        
        DenomArray[ColNo][Index]:=CoinageTable."Amount Description";
        AmountArray[ColNo][Index]:=CoinageTable.Amount;
        Index:=Index-1;
        UNTIL CoinageTable.NEXT=0;
        END;
        //COMPRESSARRAY(DenomArray);
        
        */
        FOR Intex:=1 TO 12 DO
        BEGIN
        IF ((NetPay >= AmountArray[ColNo][Intex]) AND (AmountArray[ColNo][Intex]<>0)) THEN
        NoOfUnitsArray[ColNo][Intex]:=NetPay DIV AmountArray[ColNo][Intex];
        NetPay:=NetPay-NoOfUnitsArray[ColNo][Intex]*AmountArray[ColNo][Intex];
        END;
        Index:=1;
        Intex:=1;
        IF PayModeArray[ColNo]<>'Cash' THEN
        FOR Intex:=1 TO 12 DO
        BEGIN
        REPEAT
        CLEAR(NoOfUnitsArray[ColNo][Intex]);
        CLEAR(DenomArray[ColNo][Index]);
        Index:=Index+1;
        Intex:=Intex+1;
        UNTIL Index > 12;
        END;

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

    procedure ChckRound(var AmtText: Text[30]) ChckRound: Text[30]
    var
        LenthOfText: Integer;
        DecimalPos: Integer;
        AmtWithoutDec: Text[30];
        DecimalAmt: Text[30];
        Decimalstrlen: Integer;
    begin
        LenthOfText:=STRLEN(AmtText);
        DecimalPos:=STRPOS(AmtText,'.');
        IF DecimalPos=0 THEN BEGIN
         AmtWithoutDec:=AmtText;
         DecimalAmt:='.00';
        END ELSE BEGIN
         AmtWithoutDec:=COPYSTR(AmtText,1,DecimalPos-1);
         DecimalAmt:=COPYSTR(AmtText,DecimalPos+1,2);
         Decimalstrlen:=STRLEN(DecimalAmt);
        IF Decimalstrlen<2 THEN BEGIN
          DecimalAmt:='.' +DecimalAmt+'0';
         END ELSE
           DecimalAmt:='.' +DecimalAmt
        END;
        ChckRound:=AmtWithoutDec+DecimalAmt;
    end;
}

