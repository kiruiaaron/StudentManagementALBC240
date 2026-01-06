report 51523072 "Monthly PAYE Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Monthly PAYE Report.rdlc';

    dataset
    {
        dataitem(EmployeeNew;"Employee Payroll")
        {
            DataItemTableView = SORTING("No.")
                                WHERE("HR Status"=FILTER(Normal));
            RequestFilterFields = "Pay Period Filter","No.","Department Code","Project Code","Section/Location";
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(USERID;USERID)
            {
            }
            column(Period;UPPERCASE(FORMAT(DateSpecified,0,'<Month Text> <year4>')))
            {
            }
            column(No_EmployeeNew;EmployeeNew."No.")
            {
            }
            column(Name;EmployeeName)
            {
            }
            column(PIN_EmployeeNew;KRAPIN)
            {
            }
            column(IncomeTax;ABS(IncomeTax))
            {
            }

            trigger OnAfterGetRecord()
            begin
                CfMpr:=0;
                RecordNo := RecordNo + 1;
                EmployeeName:='';
                "Employee Payroll".RESET;
                "Employee Payroll".COPY(EmployeeNew);
                EmployeeName:="Employee Payroll"."Last Name"+ ' '+"Employee Payroll"."Middle Name"+ ' ' +"Employee Payroll"."First Name";
                IF ("Employee Payroll"."Cumm. Basic Pay"=0) AND (BeginDate<>DateSpecified) THEN
                    BEGIN
                     "Employee Payroll".SETRANGE("Pay Period Filter",DateSpecified);
                     "Employee Payroll".CALCFIELDS("Cumm. Basic Pay");
                    END;
                  IF EmpBank.GET("Employee's Bank","Bank Branch") THEN
                     BankName:=EmpBank.Name;
                
                 "Employee Payroll".CALCFIELDS("Taxable Allowance","Tax Deductible Amount");
                 "Employee Payroll".CALCFIELDS("Employee Payroll"."Total Allowances","Employee Payroll"."Total Deductions");
                 "Employee Payroll".CALCFIELDS("Benefits-Non Cash","Total Savings","Retirement Contribution");
                   IF BeginDate=DateSpecified THEN
                     BasicSalary:="Employee Payroll"."Basic Pay"
                   ELSE
                    BasicSalary:="Employee Payroll"."Cumm. Basic Pay";
                 TaxableAmount:=BasicSalary+"Employee Payroll"."Taxable Allowance";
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
                  "Employee Payroll"."Total Quarters":=PayrollRounding("Employee Payroll"."Total Quarters");
                  END;
                  RightBracket:=FALSE;
                  CompRec.GET;
                  TaxCode:=CompRec."Tax Table";
                  HseLimit:=CompRec."Housing Earned Limit";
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
                  "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter",DateSpecified);
                  "Employee Payroll".CALCFIELDS("Cumulative Quarters");
                  "Employee Payroll"."Total Quarters":="Employee Payroll"."Cumulative Quarters";
                  END;
                 "Employee Payroll"."Total Quarters":=PayrollRounding("Employee Payroll"."Total Quarters");
                 TaxableAmount:=TaxableAmount+"Employee Payroll"."Total Quarters"+"Employee Payroll"."Tax Deductible Amount";
                 CompRec.GET;
                
                //Checking for Pension Limit to allow for tax
                 retirecontribution:=0;
                 retirecontribution:=-"Employee Payroll"."Retirement Contribution";
                 IF "Employee Payroll"."Retirement Contribution" > CompRec."Pension Limit Amount" THEN
                  BEGIN
                    ExcessRetirement:=retirecontribution-CompRec."Pension Limit Amount";
                    TaxableAmount:=TaxableAmount+ExcessRetirement
                  END;
                
                //END----Checking for pension Limit
                
                 TaxableAmount:=PayrollRounding(TaxableAmount);
                 TotalTaxable:=TotalTaxable+(TaxableAmount/20);
                 TotalTaxable:=PayrollRounding(TotalTaxable);
                // GetTaxBracket(TaxableAmount);
                IncomeTax:=0;
                IncometaxNew:=0;
                NewRelief:=0;
                TaxablePayNew:=0;
                InsuranceReliefNew:=0;
                TaxChargedNew:=0;
                finalTax:=0;
                ReliefFxn:=0;
                NHIFRelief:=0;
                InsuranceRelief:=0;
                
                IncomeTax:=PayrollCodeunit.CalculateTaxableAmount("Employee Payroll","Employee Payroll"."No.",DateSpecified,
                NewRelief,TaxablePayNew,InsuranceReliefNew,TaxChargedNew,finalTax);
                TaxableAmount:=TaxablePayNew;
                
                //relief:="Employee Payroll"."Tax Relief Amount";
                
                relief:=NewRelief;
                
                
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
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(Code,Earn.Code);
                    IF AssignMatrix.FIND('-') THEN
                    relief:=AssignMatrix.Amount
                    ELSE
                    relief:="Employee Payroll"."Tax Relief Amount";
                  END;
                END;
                
                //Added for PAYEE 2017 JKN 16thNov 2023
                IF (DateSpecified>=20170101D) AND  (DateSpecified<=20171231D) THEN
                relief:=1280;
                
                //Insert Tax Relief-25th Sep 2022
                  /*Earn.RESET;
                  Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Tax Relief");
                  Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                   IF Earn.FIND('-') THEN BEGIN
                      AssignMatrix.RESET;
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                      AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                      AssignMatrix.SETRANGE(Code,Earn.Code);
                      IF AssignMatrix.FIND('-') THEN
                      ReliefFxn:=AssignMatrix.Amount
                      ELSE
                      ReliefFxn:="Employee Payroll"."Tax Relief Amount";
                  END;*/
                
                //JKN Feb 13th 2023 JKN NHIF Relief
                NHIFRelief:=0;
                Earn.RESET;
                Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"NHIF Relief");
                Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                IF Earn.FIND('-') THEN BEGIN
                  AssignMatrix.RESET;
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                  AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                  AssignMatrix.SETRANGE(Code,Earn.Code);
                  IF AssignMatrix.FIND('-') THEN
                  NHIFRelief:=AssignMatrix.Amount;
                END;
                
                //JKN Oct 24th 2024 JKN SHA Relief
                SHARelief:=0;
                Earn.RESET;
                Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"SHIF Relief");
                Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                IF Earn.FIND('-') THEN BEGIN
                  AssignMatrix.RESET;
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                  AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                  AssignMatrix.SETRANGE(Code,Earn.Code);
                  IF AssignMatrix.FIND('-') THEN
                  SHARelief:=AssignMatrix.Amount;
                END;
                
                //JKN Feb 13th 2023 JKN Insurance Relief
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
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee Payroll"."No.");
                  AssignMatrix.SETRANGE(Code,Earn.Code);
                  IF AssignMatrix.FIND('-') THEN
                  HSLevyrelief:=AssignMatrix.Amount;
                END;
                //***********************************************************
                
                 IF (FORMAT(DateSpecified,0,'<month>')) <> '1' THEN
                 BEGIN
                 "Employee Payroll".SETRANGE("Pay Period Filter",CALCDATE('-1M',DateSpecified));
                 "Employee Payroll".CALCFIELDS(BfMpr);
                    //IncomeTax:=IncomeTax+relief+"Employee Payroll".BfMpr;---Double deduction of releif
                
                   IncomeTax:=IncomeTax+NewRelief;
                 "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter",DateSpecified);
                 END
                 ELSE
                 IncomeTax:=IncomeTax+NewRelief;
                
                 //IncomeTax:=IncomeTax+"Employee Payroll"."Tax Relief Amount";
                 IncomeTax:= IncomeTax+ABS(InsuranceRelief)+ABS(NHIFRelief)+ABS(HSLevyrelief)+ABS(SHARelief); //JKN Feb 2023 Removed 8th Aug 2024
                
                 IF IncomeTax > 0 THEN
                 BEGIN
                  CfMpr:=IncomeTax;
                  IncomeTax:=0;
                 END;
                
                //IncomeTax:=finalTax;
                
                /*
                 IF IncomeTax =0 THEN
                 BEGIN
                 RecordNo:=RecordNo-1;
                 CurrReport.SKIP
                 END;
                */
                
                 IF TaxableAmount=0 THEN
                 BEGIN
                 RecordNo:=RecordNo-1;
                 CurrReport.SKIP
                 END;
                
                 IF IncomeTax = 0 THEN
                 CurrReport.SKIP;
                
                 TotalPaye:=TotalPaye+IncomeTax;
                 KRAPIN:='';
                
                 IF HREmployeeRec.GET(EmployeeNew."No.") THEN
                KRAPIN:=HREmployeeRec."PIN Number";
                
                IF KRAPIN = '' THEN
                KRAPIN:= "Employee Payroll"."P.I.N";

            end;

            trigger OnPreDataItem()
            begin
                Company.GET;
                CoName:=Company.Name;
                IF BeginDate=DateSpecified THEN
                EmployeeNew.SETRANGE(Status,"Employee Payroll".Status::Active);
                NoOfRecords := COUNT;
                DeptFilter:='';
                ProjFilter:='';
                SecLocFilter:='';
                NoFilter:='';
                IF EmployeeNew.GETFILTER("Department Code") <> '' THEN
                 DeptFilter :='Dept ' + "Employee Payroll".GETFILTER("Department Code");
                IF EmployeeNew.GETFILTER("No.") <> '' THEN
                 NoFilter:='No ' + EmployeeNew.GETFILTER("No.") ;
                IF EmployeeNew.GETFILTER("Project Code") <> '' THEN
                 ProjFilter:='Proj '+ EmployeeNew.GETFILTER("Project Code");
                IF EmployeeNew.GETFILTER("Section/Location") <> '' THEN
                 SecLocFilter:='Sec/Loc ' + EmployeeNew.GETFILTER("Section/Location");
                
                SortBy:=NoFilter+DeptFilter+ProjFilter+SecLocFilter;
                
                    //EmpRecNew.RESET;
                     PermanentPayroll:=TRUE;
                     ContractPayroll:=TRUE;
                /*
                     Memberof.RESET;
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
                     IF  (PermanentPayroll=FALSE) AND (ContractPayroll=FALSE) AND(USERID<>'coretec') THEN
                         ERROR('You Are NOT Allowed to Access the Payroll');
                     IF (PermanentPayroll=TRUE) AND (ContractPayroll=TRUE) THEN BEGIN
                            Both:=TRUE;
                     END ELSE BEGIN
                        IF PermanentPayroll=TRUE THEN
                         EmployeeNew.SETRANGE(EmployeeNew.Permanent,TRUE);
                        IF ContractPayroll=TRUE THEN
                          EmployeeNew.SETRANGE(EmployeeNew.Permanent,FALSE);
                          END;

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
        ArrEarnings: array [10,50] of Text[250];
        ArrDeductions: array [10,50] of Text[250];
        Index: Integer;
        Index1: Integer;
        j: Integer;
        ArrEarningsAmt: array [10,50] of Text[250];
        ArrDeductionsAmt: array [10,50] of Text[250];
        Year: Integer;
        EmpArray: array [10,15] of Decimal;
        HoldDate: Date;
        DenomArray: array [3,11] of Text[50];
        NoOfUnitsArray: array [3,11] of Integer;
        AmountArray: array [3,11] of Decimal;
        PayModeArray: array [3] of Text[30];
        HoursArray: array [10,50] of Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        Company: Record "Control Information";
        CoName: Text[30];
        TotalTaxable: Decimal;
        TotalPaye: Decimal;
        TaxCode: Code[10];
        SortBy: Text[30];
        NoFilter: Text[40];
        DeptFilter: Text[30];
        ProjFilter: Text[30];
        SecLocFilter: Text[30];
        GrossPay: Decimal;
        RetireCont: Decimal;
        retirecontribution: Decimal;
        TotalBenefits: Decimal;
        TaxablePay: Decimal;
        TotalQuarters: Decimal;
        EmployeeName: Text[150];
        InsuranceRelief: Decimal;
        InsuranceReliefText: Text[30];
        PayrollCodeunit: Codeunit Payroll;
        IncometaxNew: Decimal;
        NewRelief: Decimal;
        TaxablePayNew: Decimal;
        InsuranceReliefNew: Decimal;
        TaxChargedNew: Decimal;
        finalTax: Decimal;
        "Employee Payroll": Record "Employee Payroll";
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        User_Name_CaptionLbl: Label 'User Name:';
        Print_Date_CaptionLbl: Label 'Print Date:';
        P_A_Y_E_ScheduleCaptionLbl: Label 'P.A.Y.E Schedule';
        Period_CaptionLbl: Label 'Period:';
        Page_No_CaptionLbl: Label 'Page No:';
        No_CaptionLbl: Label 'No:';
        Employee_NameCaptionLbl: Label 'Employee Name';
        PIN_Number_CaptionLbl: Label 'PIN Number:';
        Paye_Amount_CaptionLbl: Label 'Paye Amount:';
        Taxable_Pay_CaptionLbl: Label 'Taxable Pay:';
        Prepared_by_______________________________________Date_________________CaptionLbl: Label 'Prepared by……………………………………………………..                 Date……………………………………………';
        Checked_by________________________________________Date_________________CaptionLbl: Label 'Checked by…………………………………………………..                   Date……………………………………………';
        Totals_CaptionLbl: Label 'Totals:';
        Authorized_by____________________________________Date_________________CaptionLbl: Label 'Authorized by……………………………………………………..              Date……………………………………………';
        Approved_by______________________________________Date_________________CaptionLbl: Label 'Approved by……………………………………………………..                Date……………………………………………';
        HREmployeeRec: Record "HR Employee";
        KRAPIN: Code[20];
        "//***************************": Integer;
        Earn: Record Earnings;
        ReliefFxn: Decimal;
        NHIFRelief: Decimal;
        AssignMatrix: Record "Assignment Matrix";
        HSLevyrelief: Decimal;
        SHARelief: Decimal;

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
}

