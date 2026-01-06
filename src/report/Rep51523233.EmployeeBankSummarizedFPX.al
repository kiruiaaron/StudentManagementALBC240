

report 51523233 "Employee Bank Summarized FPX"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Bank Summarized FPX.rdlc';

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
                TransactionType1 := '';
                PaymentType := '';
                NetPay := 0;
                BasicSalary := 0;

                IF EmpRecNew."Employee's Bank" = '11' THEN BEGIN
                    TransactionType1 := 'BT';
                    PaymentType := 'IFT';
                END ELSE BEGIN
                    TransactionType1 := 'LBT';
                    PaymentType := 'EFT';
                END;

                //COUNTER:=COUNTER+1;
                "Employee Payroll".RESET;
                "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", DateSpecified);

                "Employee Payroll".COPY(EmpRecNew);
                "Employee Payroll".CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                "Employee Payroll".CALCFIELDS("Total Allowances", "Total Deductions");
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Total Savings");
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Cumm. Basic Pay");

                EmpRecNew.CALCFIELDS("Taxable Allowance", "Tax Deductible Amount");
                EmpRecNew.CALCFIELDS("Total Allowances", "Total Deductions");
                EmpRecNew.CALCFIELDS("Total Savings");
                EmpRecNew.CALCFIELDS("Cumm. Basic Pay");

                IF BeginDate = DateSpecified THEN
                    BasicSalary := "Employee Payroll"."Basic Pay"
                ELSE
                    BasicSalary := "Employee Payroll"."Cumm. Basic Pay";

                //Terminal dues calculation
                TerminalDues := 0;
                Earn.RESET;
                Earn.SETRANGE(Code, '009');
                Earn.SETRANGE("Pay Period Filter", DateSpecified);
                Earn.SETRANGE("Employee Filter", EmpRecNew."No.");
                IF Earn.FIND('-') THEN
                    Earn.CALCFIELDS(Earn."Total Amount");
                TerminalDues := Earn."Total Amount";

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
                //TODO  HseLimit := CompRec."Housing Earned Limit";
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
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Retirement Contribution");
                retirecontribution := 0;
                retirecontribution := -"Employee Payroll"."Retirement Contribution";

                /* IF retirecontribution > CompRec."Pension Limit Amount" THEN BEGIN
                    ExcessRetirement := retirecontribution - CompRec."Pension Limit Amount";
                    TaxableAmount := TaxableAmount + ExcessRetirement;
                END; *///TODO

                IF ("Employee Payroll"."Cumm. Basic Pay" = 0) AND (BeginDate <> DateSpecified) THEN BEGIN
                    IF TaxableAmount <= 0 THEN
                        CurrReport.SKIP;
                END;

                TaxableAmount := TaxableAmount;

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

                TaxableAmount := TaxablePayNew;

                IF "Employee Payroll"."No." = 'C0840' THEN
                    MESSAGE('Income Tax ...1 =%1', IncomeTax);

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
                END;*///TODO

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
                //relief:="Employee Payroll"."Tax Relief Amount";

                IF IncomeTax >= 0 THEN BEGIN
                    relief := 0;
                    NewRelief := 0;
                END;

                IF "Employee Payroll"."No." = 'C0840' THEN
                    MESSAGE('Income Tax ...F =%1', finalTax);

                /*IF (FORMAT(DateSpecified,0,'<month>')) <> '1' THEN
                BEGIN
                 "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter",CALCDATE('-1M',DateSpecified));
                 "Employee Payroll".CALCFIELDS("Employee Payroll".BfMpr);
                 relief:=NewRelief+InsuranceReliefNew; //Added Kimanthi  ---cater for insurance tax releif
                 IncomeTax:=IncomeTax+relief;//+"Employee Payroll".BfMpr; ---Deducting twice--BfMpr assigned Releif Kimanthi
                 "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter",DateSpecified);
                 END
                ELSE
                 IncomeTax:=finalTax;*///JKN

                IF IncomeTax > 0 THEN BEGIN
                    CfMpr := IncomeTax;
                    IncomeTax := 0;
                END;

                IF "Employee Payroll"."No." = 'C0840' THEN
                    MESSAGE('Income Tax ...2 =%1 NHIF Relief =%2', IncomeTax, NHIFRelief);

                IncomeTax := IncomeTax + ABS(InsuranceRelief) + ABS(NHIFRelief); //JKN Feb 2023
                relief := NewRelief + InsuranceReliefNew; // new modification

                IF "Employee Payroll"."No." = 'C0840' THEN
                    MESSAGE('Income Tax ...3 =%1', IncomeTax);


                IF "Employee Payroll"."No." = 'C0840' THEN
                    MESSAGE('Total Allowance =%1, and Total Deductions =%2 IncomeTax =%3 Total Savings =%4', "Employee Payroll"."Total Allowances"
                    , "Employee Payroll"."Total Deductions", IncomeTax, "Employee Payroll"."Total Savings");

                NetPay := 0;
                NetPay := BasicSalary + "Employee Payroll"."Total Allowances"
                + "Employee Payroll"."Total Deductions" + IncomeTax + "Employee Payroll"."Total Savings";//+DeductRounded; JKN
                NetPay := ROUND(NetPay, 1, '>');

                IF "Employee Payroll"."No." = 'C0840' THEN
                    MESSAGE('NetPay =%1,', NetPay);

                IF PrintToExcel THEN
                    MakeExcelDataBody;

            end;

            trigger OnPostDataItem()
            begin
                IF PrintToExcel THEN
                    CreateExcelbook;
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

