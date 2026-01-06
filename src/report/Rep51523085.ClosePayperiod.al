
report 51523085 "Close Pay period"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Close Pay period.rdlc';

    dataset
    {
        dataitem("Assignment Matrix"; "Assignment Matrix")
        {

            trigger OnPostDataItem()
            begin
                IF PayperiodStart <> StartingDate THEN
                    ERROR('Cannot Close this Pay period Without Closing the preceding ones')
                ELSE BEGIN
                    IF PayPeriod.GET(StartingDate) THEN BEGIN
                        //Help Close Each Period Separately and also Close overall if the other is closed!
                        IF PermanentPayroll = TRUE THEN BEGIN
                            PayPeriod.PermanentClosed := TRUE;
                            IF PayPeriod.ContractClosed = TRUE THEN BEGIN
                                PayPeriod."Close Pay" := TRUE;
                                PayPeriod.Closed := TRUE;
                                PayPeriod.MODIFY;
                                MESSAGE('The period has been closed');
                            END ELSE BEGIN
                                PayPeriod.MODIFY;
                                MESSAGE('The Permanent Payroll Period Has been closed Successfully');
                            END;
                        END;

                        //Start Commenting
                        IF ContractPayroll = TRUE THEN BEGIN
                            PayPeriod.ContractClosed := TRUE;
                            IF PayPeriod.PermanentClosed = TRUE THEN BEGIN
                                PayPeriod."Close Pay" := TRUE;
                                PayPeriod.Closed := TRUE;
                                PayPeriod.MODIFY;
                                MESSAGE('The period has been closed');
                            END ELSE BEGIN
                                PayPeriod.MODIFY;
                                MESSAGE('The Contract Payroll Period Has been closed Successfully');

                            END;
                        END;
                        //Commented upto here Kimanthi

                        /*
                        //Original Code
                       PayPeriod."Close Pay":=TRUE;
                       PayPeriod.Closed:=TRUE;
                       PayPeriod.MODIFY;
                       MESSAGE('The period has been closed');
                       */
                    END;
                END;



                // Go thru assignment matrix for loans and validate code
                NewPeriod := CALCDATE('1M', PayperiodStart);
                Loan.RESET;
                IF Loan.FIND('-') THEN BEGIN
                    REPEAT
                        AssMatrix.RESET;
                        AssMatrix.SETRANGE(AssMatrix."Payroll Period", NewPeriod);
                        AssMatrix.SETRANGE(Code, Loan.Code);
                        IF AssMatrix.FIND('-') THEN BEGIN
                            REPEAT
                                IF EmpRec.GET("Assignment Matrix"."Employee No") THEN BEGIN
                                    IF (EmpRec.Status = EmpRec.Status::Active) THEN
                                        AssMatrix.VALIDATE(Code);
                                    AssMatrix.MODIFY
                                END;
                            UNTIL AssMatrix.NEXT = 0;
                        END;
                    UNTIL Loan.NEXT = 0;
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

    trigger OnPostReport()
    begin

        /*
        EmpLoanRepay.SETRANGE(EmpLoanRepay.Status,EmpLoanRepay.Status::Active);
        IF EmpLoanRepay.FIND('-') THEN BEGIN
        REPEAT
        GeneraljnlLine.RESET;
        GeneraljnlLine.SETRANGE(GeneraljnlLine."Journal Template Name",'SALES');
        GeneraljnlLine.SETRANGE(GeneraljnlLine."Journal Batch Name",CurrentJnlBatchName);
        GeneraljnlLine.SETRANGE(GeneraljnlLine."Transaction Type",GeneraljnlLine."Transaction Type"::Repayment);
        GeneraljnlLine.DELETEALL;
        
        PostingDate:=TODAY;
        
        LoanApplication.RESET;
        //IF CompCode <> '' THEN
        //LoanApplication.SETFILTER(LoanApplication."Company Code",CompCode); //Confirm this Later
        LoanApplication.SETRANGE(LoanApplication."Staff/Payroll No.",EmpLoanRepay."No.");
        IF LoanApplication.FIND('-') THEN
        BEGIN
        REPEAT
        LoanApplication.CALCFIELDS(LoanApplication."Total Repayment",LoanApplication."Total Loan",LoanApplication."Outanding Loan Balance");
        //MESSAGE('FOUND');
        IF LoanApplication."Total Loan" + LoanApplication."Total Repayment" > 0 THEN BEGIN
        RepaymentSchedule.SETCURRENTKEY("Loan No.",Paid);
        RepaymentSchedule.SETRANGE("Loan No.",LoanApplication."Loan  No.");
        RepaymentSchedule.SETRANGE(Paid,FALSE);
        RepaymentSchedule.SETFILTER(RepaymentSchedule."Repayment Date",DateFilter);
        IF RepaymentSchedule.FIND('-') THEN BEGIN
        
        GeneraljnlLine.INIT;
        GeneraljnlLine."Posting Date":=PostingDate;
        GeneraljnlLine."Document No.":="Slip/Receipt No";
        GeneraljnlLine."Journal Template Name":='Sales';
        GeneraljnlLine."Journal Batch Name":=CurrentJnlBatchName;
        GeneraljnlLine."Line No.":=GeneraljnlLine."Line No."+10000;
        GeneraljnlLine."Account Type":=GeneraljnlLine."Account Type"::Customer;
        GeneraljnlLine."Account No.":=LoanApplication."Member Code";
        SaccoLnInt:=(LoanApplication."Outanding Loan Balance"*LoanApplication.Interest)/1200;
        GeneraljnlLine.Amount:=ROUND((LoanApplication.Repayment-SaccoLnInt),0.01) * -1;
        GeneraljnlLine."Loan No":=LoanApplication."Loan  No.";
        GeneraljnlLine."Repayment Code":='0';//RepaymentSchedule."Repayment Code"
        GeneraljnlLine."Loan Type":=LoanApplication."Loan Product Type";
        //GeneraljnlLine.Principal:=RepaymentSchedule."Principal Repayment" * -1;
        //GeneraljnlLine.Interest:=RepaymentSchedule."Monthly Interest" * -1;
        //GeneraljnlLine."Original Interest":=RepaymentSchedule."Monthly Interest" * -1;
        GeneraljnlLine."Bal. Account Type":=GeneraljnlLine."Account Type"::"Bank Account";
        GeneraljnlLine."Bal. Account No.":="Bank Account";
        GeneraljnlLine.VALIDATE(GeneraljnlLine."Bal. Account No.");
        GeneraljnlLine."Transaction Type":=GeneraljnlLine."Transaction Type"::Repayment;
        GeneraljnlLine."Shortcut Dimension 1 Code":='BOSA';
        GeneraljnlLine.VALIDATE(GeneraljnlLine."Shortcut Dimension 1 Code");
        GeneraljnlLine.VALIDATE(GeneraljnlLine."Account No.");
        GeneraljnlLine.VALIDATE(GeneraljnlLine.Amount);
        IF Narration<>'' THEN
        GeneraljnlLine.Description:=Narration;
        IF GeneraljnlLine.Amount <> 0 THEN
        GeneraljnlLine.INSERT;
        
        
        //Post the Loan interest Independently..
        GeneraljnlLine.INIT;
        GeneraljnlLine."Posting Date":=PostingDate;
        GeneraljnlLine."Document No.":="Slip/Receipt No";
        GeneraljnlLine."Journal Template Name":='Sales';
        GeneraljnlLine."Journal Batch Name":=CurrentJnlBatchName;
        GeneraljnlLine."Line No.":=GeneraljnlLine."Line No."+10000;
        GeneraljnlLine."Account Type":=GeneraljnlLine."Account Type"::Customer;
        GeneraljnlLine."Account No.":=LoanApplication."Member Code";
        SaccoLnInt:=(LoanApplication."Outanding Loan Balance"*LoanApplication.Interest)/1200;
        GeneraljnlLine.Amount:=ROUND(SaccoLnInt,0.01) * -1;
        GeneraljnlLine."Loan No":=LoanApplication."Loan  No.";
        GeneraljnlLine."Repayment Code":='0';//RepaymentSchedule."Repayment Code"
        GeneraljnlLine."Loan Type":=LoanApplication."Loan Product Type";
        //GeneraljnlLine.Principal:=RepaymentSchedule."Principal Repayment" * -1;
        //GeneraljnlLine.Interest:=RepaymentSchedule."Monthly Interest" * -1;
        //GeneraljnlLine."Original Interest":=RepaymentSchedule."Monthly Interest" * -1;
        GeneraljnlLine."Bal. Account Type":=GeneraljnlLine."Account Type"::"Bank Account";
        GeneraljnlLine."Bal. Account No.":="Bank Account";
        GeneraljnlLine.VALIDATE(GeneraljnlLine."Bal. Account No.");
        GeneraljnlLine."Transaction Type":=GeneraljnlLine."Transaction Type"::"Interest Paid";
        GeneraljnlLine."Shortcut Dimension 1 Code":='BOSA';
        GeneraljnlLine.VALIDATE(GeneraljnlLine."Shortcut Dimension 1 Code");
        GeneraljnlLine.VALIDATE(GeneraljnlLine."Account No.");
        GeneraljnlLine.VALIDATE(GeneraljnlLine.Amount);
        IF Narration<>'' THEN
        GeneraljnlLine.Description:=Narration;
        IF GeneraljnlLine.Amount <> 0 THEN
        GeneraljnlLine.INSERT;
        
        
        
        END;
        
        END;
        
        UNTIL LoanApplication.NEXT = 0
        END;
        
        UNTIL EmpLoanRepay.NEXT=0
        END;
        */

    end;

    trigger OnPreReport()
    begin

        IF NOT CONFIRM('Please backup up before closing current period! OK to Proceed?') THEN
            ERROR('The period has not been close');
        EmpRec.SETRANGE(EmpRec.Status, EmpRec.Status::Active);

        PermanentPayroll := FALSE;
        ContractPayroll := FALSE;
        Both := FALSE;

        IF UserSetup.GET(USERID) THEN BEGIN
            // PermanentPayroll := UserSetup."Permanent Payroll";
            // ContractPayroll := UserSetup."Contract Payroll";
        END ELSE
            ERROR('Invalid Login for Payroll');
        IF (PermanentPayroll = FALSE) AND (ContractPayroll = FALSE) THEN
            ERROR('You Are NOT Allowed to Access the Payroll');
        IF (PermanentPayroll = TRUE) AND (ContractPayroll = TRUE) THEN BEGIN
            Both := TRUE;
        END ELSE BEGIN
            IF PermanentPayroll = TRUE THEN
                EmpRec.SETRANGE(EmpRec.Permanent, TRUE);

            IF ContractPayroll = TRUE THEN
                EmpRec.SETRANGE(EmpRec.Permanent, FALSE);

        END;


        DeducePayPeriod;
        CreateNewEntries(PayperiodStart);
        ClosePeriodTrans;

        /*
         EmpRec.SETRANGE(EmpRec.Status,EmpRec.Status::Active);

           PermanentPayroll:=FALSE;
           ContractPayroll:=FALSE;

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
             ERROR('Invalid Login for Payroll');
           IF  (PermanentPayroll=FALSE) AND (ContractPayroll=FALSE) THEN
               ERROR('You Are NOT Allowed to Access the Payroll');
           IF (PermanentPayroll=TRUE) AND (ContractPayroll=TRUE) THEN BEGIN
                  Both:=TRUE;
           END ELSE BEGIN
              IF PermanentPayroll=TRUE THEN
                  EmpRec.SETRANGE(EmpRec.Permanent,TRUE);

              IF ContractPayroll=TRUE THEN
                  EmpRec.SETRANGE(EmpRec.Permanent,FALSE);

           END;

      */


        IF EmpRec.FIND('-') THEN
            REPEAT
                PayHistory.INIT;
                PayHistory.Employee := EmpRec."No.";
                PayHistory."Payroll Period" := PayperiodStart;
                PayHistory."Basic Pay" := EmpRec."Basic Pay";
                PayHistory."Owner Occupier" := EmpRec."House Rent";
                PayHistory."Low Interest Benefits" := EmpRec."Low Interest Benefits";

                //***********modify this*****************
                EmpRec.SETRANGE(EmpRec."Pay Period Filter", PayperiodStart);
                EmpRec.CALCFIELDS(EmpRec."Taxable Allowance", EmpRec."Tax Deductible Amount");
                EmpRec.CALCFIELDS(EmpRec."Total Allowances", EmpRec."Total Deductions");
                EmpRec.CALCFIELDS(EmpRec."Total Savings");
                TaxableAmount := EmpRec."Basic Pay" + EmpRec."Taxable Allowance";
                // added to cater for Owner occupier Specific to NIC
                TaxableAmount := TaxableAmount + EmpRec."Low Interest Benefits";
                IF EmpRec."Home Ownership Status" = EmpRec."Home Ownership Status"::"Owner Occupier"
               THEN
                    TaxableAmount := TaxableAmount - EmpRec."House Rent";
                // end of addition

                IF EmpRec."Housed by Employer" THEN BEGIN
                    WITH EmpRec DO BEGIN
                        CASE Housing OF
                            Housing::Ordinary:
                                EmpRec."Total Quarters" := 0.15 * TaxableAmount;
                            Housing::Directors:
                                EmpRec."Total Quarters" := 0.15 * TaxableAmount;
                            Housing::Agricultural:
                                EmpRec."Total Quarters" := 0.1 * TaxableAmount;
                        END;
                    END;
                END;
                CompRec.GET;
                //TODO HseLimit := CompRec."Housing Earned Limit";
                //TODO Rounding := CompRec."Round Down";
                //TODO TaxCode := CompRec."Tax Table";
                IF ((TaxableAmount > HseLimit) AND (EmpRec."Total Quarters" > 0)) THEN BEGIN
                    IF EmpRec."Employer Rent" THEN
                        IF EmpRec."House Rent" > EmpRec."Total Quarters" THEN
                            EmpRec."Total Quarters" := EmpRec."House Rent"
                        ELSE
                            EmpRec."Total Quarters" := EmpRec."Total Quarters"
                    ELSE
                        EmpRec."Total Quarters" := EmpRec."Total Quarters" - EmpRec."House Rent";
                END;


                PayHistory.Quarters := EmpRec."Total Quarters";

                TaxableAmount := TaxableAmount + EmpRec."Tax Deductible Amount" + PayHistory.Quarters;



                //Checking for Pension Limit to allow for tax
                EmpRec.CALCFIELDS(EmpRec."Retirement Contribution");
                EmpRec."Retirement Contribution" := -EmpRec."Retirement Contribution";
                /* IF EmpRec."Retirement Contribution" > CompRec."Pension Limit Amount" THEN BEGIN
                    ExcessRetirement := EmpRec."Retirement Contribution" - CompRec."Pension Limit Amount";
                    TaxableAmount := TaxableAmount + ExcessRetirement;
                END; *///TODO
                //END----Checking for pension Limit


                TaxableAmount := ROUND(TaxableAmount, 0.01, '<');

                RightBracket := FALSE;
                GetTaxBracket(TaxableAmount);

                /*
                {Put New Tax Calculation here}

                IncomeTax:=PayrollCodeunit.CalculateTaxableAmount(EmpRec,EmpRec."No.",PayperiodStart,
                NewRelief,TaxablePayNew,InsuranceReliefNew,TaxChargedNew,finalTax);

                TaxableAmount:=TaxablePayNew;
                {End of New Tax Calculation}
                */

                relief := EmpRec."Tax Relief Amount";
                IF FORMAT(PayperiodStart, 0, '<month>') <> '1' THEN BEGIN
                    EmpRec1.GET(EmpRec."No.");
                    EmpRec1.SETRANGE(EmpRec1."Pay Period Filter", CALCDATE('-1M', PayperiodStart));
                    EmpRec1.CALCFIELDS(EmpRec1.BfMpr);
                    IncomeTax := IncomeTax + relief;//+EmpRec1.BfMpr;--BfMpr had releiif
                    EmpRec1.SETRANGE(EmpRec1."Pay Period Filter", PayperiodStart);
                END
                ELSE
                    IncomeTax := IncomeTax + EmpRec."Tax Relief Amount";

                IF NOT EmpRec."Pays tax?" THEN
                    IncomeTax := 0;


                IF IncomeTax > 0 THEN BEGIN
                    PayHistory.BfMpr := IncomeTax;
                    IncomeTax := 0;
                END;

                //Rounded cents b/f
                RoundedAmt := 0;
                DeductRounded := 0;
                AssignMatrix.RESET;
                AssignMatrix.SETRANGE(AssignMatrix."Employee No", EmpRec."No.");
                AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", PayperiodStart);
                AssignMatrix.SETRANGE(AssignMatrix.Rounding, TRUE);
                IF AssignMatrix.FIND('-') THEN
                    RoundedAmt := AssignMatrix.Amount;
                IF RoundedAmt < 0 THEN BEGIN
                    DeductRounded := ABS(RoundedAmt);
                    TotDeduct := EmpRec."Total Deductions" + DeductRounded;
                END ELSE
                    TotDeduct := EmpRec."Total Deductions";


                NetPay := EmpRec."Basic Pay" + EmpRec."Total Allowances"
                + EmpRec."Total Deductions" + IncomeTax + EmpRec."Total Savings" + DeductRounded;


                /*
                //****ROUNDING CREATED ENTRIES

                IF (EmpRec."Pay Mode"=EmpRec."Pay Mode"::Cash) AND (NetPay>0) THEN
                BEGIN
                CfAmount:=CoinageAnalysis(NetPay);


                IF NOT Rounding AND (CfAmount>0) THEN
                BEGIN
                NetPay:=NetPay+ CfAmount;
                Ded.RESET;
                Ded.SETRANGE(CoinageRounding,TRUE);
                IF Ded.FIND('-') THEN
                BEGIN

                PD.INIT;
                PD."Employee No":=EmpRec."No.";
                PD.Type:=PD.Type::Deduction;
                PD."Payroll Period":=CALCDATE('1M',PayperiodStart);
                PD.Code:=Ded.Code;
                PD.Description:=Ded.Description;
                PD.Amount:=- CfAmount;
                IF CfAmount =0 THEN
                PD.Amount:=TempAmount;
                PD.CFPay:=TRUE;
                IF NOT "Assignment Matrix".GET(EmpRec."No.",PD.Type::Payment,Pay.Code,PD."Payroll Period",EmpRec."Department Code") THEN
                PD.INSERT;

                END
                   ELSE
                   ERROR('Carry Forward rounding deduction not setup');

                END
                ELSE
                IF CfAmount>0 THEN
                BEGIN
                NetPay:=NetPay- CfAmount;
                Pay.RESET;
                Pay.SETRANGE(CoinageRounding,TRUE);
                IF Pay.FIND('-') THEN
                BEGIN

                PD.INIT;
                PD."Employee No":=EmpRec."No.";
                PD.Type:=PD.Type::Payment;
                PD."Payroll Period":=CALCDATE('1M',PayperiodStart);
                PD.Code:=Pay.Code;
                PD.Description:=Pay.Description;
                PD.Amount:=CfAmount;
                IF CfAmount =0 THEN
                PD.Amount:=TempAmount;
                //Employee No,Type,Code,Payroll Period,Department Code
                PD.BFPay:=TRUE;
                IF NOT "Assignment Matrix".GET(EmpRec."No.",PD.Type::Payment,Pay.Code,PD."Payroll Period",EmpRec."Department Code") THEN
                PD.INSERT;

                END
                ELSE
                 ERROR('Brought Forward rounding earning not setup');
               END;

               END;

             //************
             //
             */
                PayHistory."Income Tax" := IncomeTax;
                //New Added Cater for Annualization of Tax Calculation
                PayHistory.TaxableAmount := TaxableAmount;
                PayHistory.MothsWorked := DATE2DMY(PayperiodStart, 2);
                PayHistory.Year := DATE2DMY(PayperiodStart, 3);
                RoundNetPay := 0;


                //Added to save Net History Pay and also take care of rounding of the net pay figures
                //RoundNetPay:=ROUND(NetPay,1,'>');

                NetPay := ROUND(NetPay, 0.01);

                //Define Earnin  InsTaxReleif
                InsTaxReleif := 0;
                AssignMatrix.RESET;
                AssignMatrix.SETRANGE(AssignMatrix."Employee No", EmpRec."No.");
                AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", PayperiodStart);
                IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT
                        Earnin.RESET;
                        Earnin.SETRANGE(Earnin.Code, AssignMatrix.Code);
                        IF Earnin.FIND('-') THEN BEGIN
                            IF Earnin."Insurance Relief" = TRUE THEN BEGIN
                                InsTaxReleif := InsTaxReleif + ABS(AssignMatrix.Amount);
                            END;
                        END;
                    UNTIL AssignMatrix.NEXT = 0;
                END;
                NetPay := NetPay + (InsTaxReleif / 2);



                //Add Rounded Figures from prev period
                NetPay := NetPay + RoundedAmt;



                //Changed by kimanthi to cater for either roundup or rounddown
                CLEAR(DecimalAMT);
                IF NetPay > 0 THEN BEGIN //JK
                    EVALUATE(AmountText, FORMAT(NetPay));
                    NetPayLength := STRLEN(AmountText);
                    SpacePos := STRPOS(AmountText, '.');
                    DecimalText := COPYSTR(AmountText, SpacePos + 1, 1);
                    EVALUATE(DecimalAMT, FORMAT(DecimalText));
                END;

                DecimalAMT := DecimalAMT;
                IF DecimalAMT >= 5 THEN BEGIN
                    RoundNetPay := ROUND(NetPay, 1, '>');
                END;
                IF DecimalAMT < 5 THEN BEGIN
                    RoundNetPay := ROUND(NetPay, 1, '<');
                END;
                //End of Change.
                PayHistory."Net Pay" := RoundNetPay;
                //End of Rounding of figures

                //MESSAGE('%1',EmpRec."No.");
                //ERROR('%1',PayHistory."Net Pay");


                IF EmpRec."Pay Mode" = EmpRec."Pay Mode"::Cash THEN
                    PayHistory."Net Pay" := RoundNetPay
                ELSE
                    PayHistory.CFWD := RoundNetPay - NetPay;//added to capture CFWD

                //commented by LOB
                /*
                 IF NetPay < 0 THEN
                 BEGIN
                  Pay.RESET;
                  Pay.SETRANGE(OverDrawn,TRUE);
                  IF Pay.FIND('-') THEN
                  BEGIN

                  PD.INIT;
                  PD."Employee No":=EmpRec."No.";
                  PD.Type:=PD.Type::Payment;
                  PD."Payroll Period":=CALCDATE('1M',PayperiodStart);
                  PD.Code:=Pay.Code;
                  PD.Description:=Pay.Description;
                  PD.Amount:=NetPay;
                  PD.INSERT;
                  END
                  ELSE
                  ERROR('Overdrawn earning not setup');

                 END;
                 */

                //***************************************8
                /*
                      CompRec.GET;
                      IF PayHistory.CFWD < 0 THEN
                      BEGIN

                       PD.INIT;
                       PD."Employee No":=EmpRec."No.";
                       PD.Type:=PD.Type::Payment;
                       PD."Payroll Period":=CALCDATE('1M',PayperiodStart);
                       PD.Code:=CompRec."BFW Round Earning code";
                       PD."Department Code":=EmpRec."Department Code";
                       Earnin.RESET;
                       Earnin.SETRANGE(Earnin.Code,CompRec."BFW Round Earning code");
                       IF Earnin.FIND('-') THEN BEGIN
                         PD.Description:=Earnin.Description
                       END;

                       //PD.VALIDATE(Code);
                       PD.Rounding:=TRUE;
                       PD."Next Period Entry":=FALSE;
                       PD.Amount:=ABS(PayHistory.CFWD);
                       PD.VALIDATE(Amount);
                       PD.INSERT;

                      END;
                      IF PayHistory.CFWD > 0 THEN
                      BEGIN

                       PD.INIT;
                       PD."Employee No":=EmpRec."No.";
                       PD.Type:=PD.Type::Deduction;
                       PD."Payroll Period":=CALCDATE('1M',PayperiodStart);
                       PD.Code:=CompRec."CFW Round Deduction code";
                       Deduct.RESET;
                       Deduct.SETRANGE(Deduct.Code,CompRec."CFW Round Deduction code");
                       IF Deduct.FIND('-') THEN BEGIN
                         PD.Description:=Deduct.Description
                       END;
                       PD."Department Code":=EmpRec."Department Code";
                       PD.Rounding:=TRUE;
                       //PD.VALIDATE(Code);
                       PD."Next Period Entry":=FALSE;

                       PD.Amount:=PayHistory.CFWD;
                       PD.VALIDATE(Amount);
                       IF PayHistory."Net Pay"<>0 THEN
                        PD.INSERT;

                      END;
                    */
                //********************************
                IF NOT PayHistory.GET(EmpRec."No.", PayperiodStart, NetPay) THEN
                    PayHistory.INSERT(TRUE)
                ELSE
                    PayHistory.MODIFY(TRUE);

            UNTIL EmpRec.NEXT = 0;

    end;

    var
        Proceed: Boolean;
        CurrentPeriodEnd: Date;
        DaysAdded: Code[10];
        PayPeriod: Record "Payroll Period";
        StartingDate: Date;
        PayperiodStart: Date;
        LoansUpdate: Boolean;
        PayHistory: Record "CBSL Employee Ledger Entry";
        EmpRec: Record "Employee Payroll";
        TaxableAmount: Decimal;
        RightBracket: Boolean;
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        NetPay: Decimal;
        Loan: Record "Loans transactions";
        ReducedBal: Decimal;
        InterestAmt: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        relief: Decimal;
        Outstanding: Decimal;
        CreateRec: Boolean;
        benefits: Record Earnings;
        deductions: Record Deductions;
        InterestDiff: Decimal;
        Rounding: Boolean;
        PD: Record "Assignment Matrix";
        Pay: Record Earnings;
        Ded: Record Deductions;
        TaxCode: Code[10];
        CfAmount: Decimal;
        TempAmount: Decimal;
        EmpRec1: Record "Employee Payroll";
        Emprec2: Record "Employee Payroll";
        NewPeriod: Date;
        AssMatrix: Record "Assignment Matrix";
        RoundNetPay: Decimal;
        AssignMatrix: Record "Assignment Matrix";
        Deduct: Record Deductions;
        EmpContrBenefit: Decimal;
        SpacePos: Integer;
        NetPayLength: Integer;
        AmountText: Text[30];
        DecimalText: Text[30];
        DecimalAMT: Decimal;
        Earnin: Record Earnings;
        InsTaxReleif: Decimal;
        DeductRounded: Decimal;
        TotDeduct: Decimal;
        RoundedAmt: Decimal;
        EmpLoanRepay: Record "Employee Payroll";
        GeneraljnlLine: Record "Receipts and Payment Types";
        LoanApplication: Record "Store Requistion Lines";
        RepaymentSchedule: Record "Payment Line";
        PostingDate: Date;
        CurrentJnlBatchName: Code[10];
        CompCode: Code[20];
        DateFilter: Text[100];
        "Slip/Receipt No": Code[50];
        "Bank Account": Code[10];
        Narration: Text[50];
        SaccoLnInt: Decimal;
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
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        UserSetup: Record "User Setup";

    procedure GetCurrentPeriod(var Payperiod: Record "Payroll Period")
    begin
        CurrentPeriodEnd := Payperiod."Starting Date";
        StartingDate := CurrentPeriodEnd;
        CurrentPeriodEnd := CALCDATE('1M', CurrentPeriodEnd - 1);
    end;

    procedure DeducePayPeriod()
    var
        PayPeriodRec: Record "Payroll Period";
    begin
        PayPeriodRec.SETRANGE(PayPeriodRec."Close Pay", FALSE);
        IF PayPeriodRec.FIND('-') THEN
            PayperiodStart := PayPeriodRec."Starting Date";
    end;

    procedure ClosePeriodTrans()
    var
        EarnDeduct: Record "Assignment Matrix";
    begin
        EarnDeduct.RESET;
        EarnDeduct.SETRANGE(EarnDeduct."Payroll Period", PayperiodStart);
        /*This is meant to differentiate between Permanent and Contract staff*/
        IF Both = FALSE THEN BEGIN
            IF PermanentPayroll = TRUE THEN
                EarnDeduct.SETRANGE(EarnDeduct.Permanent, TRUE);

            IF ContractPayroll = TRUE THEN
                EarnDeduct.SETRANGE(EarnDeduct.Permanent, FALSE);
        END;
        /*End Filter Here*/

        IF EarnDeduct.FIND('-') THEN
            REPEAT
                EarnDeduct.Closed := TRUE;
                EarnDeduct."Payroll Period" := PayperiodStart;
                EarnDeduct.MODIFY;
            UNTIL EarnDeduct.NEXT = 0;

    end;

    procedure CreateNewEntries(var CurrPeriodStat: Date)
    var
        PaymentDed: Record "Assignment Matrix";
        AssignMatrix: Record "Assignment Matrix";
    begin
        /*This function creates new entries for the next Payroll period which are accessible and editable
        by the user of the Payroll. It should ideally create new entries if the EmpRec is ACTIVE*/

        PaymentDed.RESET;
        PaymentDed.SETRANGE(PaymentDed."Payroll Period", PayperiodStart);
        PaymentDed.SETRANGE(PaymentDed."Next Period Entry", TRUE);

        /*This is meant to differentiate between Permanent and Contract staff*/
        IF Both = FALSE THEN BEGIN
            IF PermanentPayroll = TRUE THEN
                PaymentDed.SETRANGE(PaymentDed.Permanent, TRUE);

            IF ContractPayroll = TRUE THEN
                PaymentDed.SETRANGE(PaymentDed.Permanent, FALSE);

        END;
        /*End Filter Here*/


        PaymentDed.SETFILTER(PaymentDed.Amount, '<>%1', 0);

        IF PaymentDed.FIND('-') THEN BEGIN
            REPEAT
                CreateRec := TRUE;
                AssignMatrix.INIT;
                AssignMatrix."Employee No" := PaymentDed."Employee No";
                AssignMatrix.Type := PaymentDed.Type;
                AssignMatrix.Code := PaymentDed.Code;
                AssignMatrix.Retirement := PaymentDed.Retirement;
                AssignMatrix."Payroll Period" := CALCDATE('1M', PayperiodStart);
                AssignMatrix.Amount := PaymentDed.Amount;
                AssignMatrix.Description := PaymentDed.Description;
                AssignMatrix.Taxable := PaymentDed.Taxable;
                AssignMatrix."Tax Deductible" := PaymentDed."Tax Deductible";
                AssignMatrix.Frequency := PaymentDed.Frequency;
                AssignMatrix."Pay Period" := PaymentDed."Pay Period";
                AssignMatrix."Non-Cash Benefit" := PaymentDed."Non-Cash Benefit";
                AssignMatrix.Quarters := PaymentDed.Quarters;
                AssignMatrix."No. of Units" := PaymentDed."No. of Units";
                AssignMatrix.Section := PaymentDed.Section;
                AssignMatrix."Basic Pay" := PaymentDed."Basic Pay";
                AssignMatrix."Salary Grade" := PaymentDed."Salary Grade";
                AssignMatrix."Department Code" := PaymentDed."Department Code";
                AssignMatrix."Employer Amount" := PaymentDed."Employer Amount";
                AssignMatrix."Department Code" := PaymentDed."Department Code";
                AssignMatrix."Next Period Entry" := PaymentDed."Next Period Entry";
                AssignMatrix."Posting Group Filter" := PaymentDed."Posting Group Filter";
                AssignMatrix."Loan Repay" := PaymentDed."Loan Repay";
                AssignMatrix.DebitAcct := PaymentDed.DebitAcct;
                AssignMatrix.CreditAcct := PaymentDed.CreditAcct;
                AssignMatrix."Benefit Excluded HS Levy" := PaymentDed."Benefit Excluded HS Levy";//JKN HS Levy
                IF PermanentPayroll = TRUE THEN
                    AssignMatrix.Permanent := TRUE;
                //EMM to force the department code
                IF PaymentDed."Department Code" = '' THEN BEGIN
                    Emprec2.RESET;
                    IF Emprec2.GET(PaymentDed."Employee No") THEN
                        AssignMatrix."Department Code" := Emprec2."Department Code";
                END;
                //END EMM


                IF Loan.GET(PaymentDed.Code, PaymentDed."Employee No") THEN BEGIN
                    /*****New addition to take care of compound interest****/
                    Loan.CALCFIELDS(Loan."Cumm. Period Repayments1", Loan."Amount Paid", Loan."Interest Repaid to Date");
                    ReducedBal := Loan."Loan Amount" - Loan."Cumm. Period Repayments1";
                    IF Loan."Interest Rate" <> 0 THEN
                        InterestAmt := Loan."Interest Rate" / (100);
                    //InterestAmt:=InterestAmt/Loan."No. of Repayments Period";
                    //Interest Rounding As Per Maseno Sacco
                    InterestAmt := ReducedBal * InterestAmt;
                    InterestAmt := ROUND(InterestAmt, 1, '>');
                    InterestAmt := -InterestAmt;
                    AssignMatrix.Amount := -Loan."Period Repayments" + InterestAmt;
                    AssignMatrix."Interest Amount" := InterestAmt;
                    AssignMatrix."Period Repayment" := Loan."Period Repayments";
                    AssignMatrix."Outstanding Amount" := Loan."Loan Amount" - Loan."Cumm. Period Repayments1" - Loan."Period Repayments";

                    IF ReducedBal <= 0 THEN BEGIN
                        AssignMatrix.Amount := 0;
                        CreateRec := FALSE;
                    END;
                    Outstanding := Loan."Loan Amount" + Loan."Amount Paid" + ABS(Loan."Interest Repaid to Date");
                    //AssignMatrix.VALIDATE(Code);
                    IF Outstanding = 0 THEN
                        CreateRec := FALSE;

                    InterestDiff := ((Loan."External Interest Rate" - Loan."Interest Rate") / (100));
                    //**LOW INTEREST RATE CALCULATION
                    IF deductions.GET(PaymentDed.Code) THEN
                        IF deductions."Loan Type" = deductions."Loan Type"::"Low Interest Benefit" THEN BEGIN
                            benefits.RESET;
                            benefits.SETRANGE(benefits."Low Interest Benefit", TRUE);
                            IF benefits.FIND('-') THEN
                                CreateLIBenefit(AssignMatrix."Employee No", benefits.Code, Outstanding)
                            ELSE
                                ERROR('Low Interest Rate Benefit has not been defined in the Earnings Setup');
                        END

                    /*****ENDS HERE******/
                END
                ELSE
                    AssignMatrix.Amount := PaymentDed.Amount;

                IF EmpRec.GET(PaymentDed."Employee No") THEN BEGIN
                    IF (EmpRec.Status = EmpRec.Status::Active) AND (CreateRec = TRUE) THEN
                        AssignMatrix.INSERT;
                END;

            UNTIL PaymentDed.NEXT = 0;
        END;

        //By LOB
        /*
        //Commented this part was creating another entry for rounded amount---catered for KIMANTHI
        
        //Create BFW roundings
             PaymentDed.RESET;
             PaymentDed.SETRANGE(PaymentDed."Payroll Period",PayperiodStart);
             PaymentDed.SETRANGE(PaymentDed."Next Period Entry",FALSE);
             PaymentDed.SETFILTER(PaymentDed.Amount, '<>%1',0);
             IF PaymentDed.FIND('-') THEN  BEGIN
               REPEAT
               CompRec.GET;
               IF CompRec."CFW Round Deduction code"='' THEN
                 ERROR('You must setup the CFW deduction code under HR Setup');
        
               IF CompRec."CFW Round Deduction code"=PaymentDed.Code THEN BEGIN
                IF CompRec."BFW Round Earning code"='' THEN
                 ERROR('You must specify BFW earning code under HR Setup');
                IF NOT deductions.GET(CompRec."CFW Round Deduction code") THEN
                 ERROR('1% code does not exist as a deduction', CompRec."CFW Round Deduction code");
                IF NOT benefits.GET(CompRec."BFW Round Earning code") THEN
                  ERROR('1% code does not exist as a deduction',CompRec."BFW Round Earning code");
        
                  CreateRec:=TRUE;
                  AssignMatrix.INIT;
                  AssignMatrix."Employee No":=PaymentDed."Employee No";
                  AssignMatrix.Type:= AssignMatrix.Type::Payment;
                  AssignMatrix.Code:=CompRec."BFW Round Earning code";
                  AssignMatrix.Retirement:=PaymentDed.Retirement;
                  AssignMatrix."Payroll Period":=CALCDATE('1M',PayperiodStart);
                  AssignMatrix.Amount:=-(PaymentDed.Amount);
                  AssignMatrix.Description:=benefits.Description;
                  AssignMatrix.Taxable:=PaymentDed.Taxable;
                  AssignMatrix."Tax Deductible":=PaymentDed."Tax Deductible";
                  AssignMatrix.Frequency:=PaymentDed.Frequency;
                  AssignMatrix."Pay Period":=PaymentDed."Pay Period";
                  AssignMatrix."Non-Cash Benefit":=PaymentDed."Non-Cash Benefit";
                  AssignMatrix.Quarters:=PaymentDed.Quarters;
                  AssignMatrix."No. of Units":=PaymentDed."No. of Units";
                  AssignMatrix.Section:=PaymentDed.Section;
                  AssignMatrix."Basic Pay":=PaymentDed."Basic Pay";
                  AssignMatrix."Salary Grade":=PaymentDed."Salary Grade";
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Employer Amount":=PaymentDed."Employer Amount";
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Next Period Entry":=PaymentDed."Next Period Entry";
                  AssignMatrix."Posting Group Filter":=PaymentDed."Posting Group Filter";
                  AssignMatrix."Loan Repay":=PaymentDed."Loan Repay";
                  AssignMatrix.DebitAcct:=PaymentDed.DebitAcct;
                  AssignMatrix.CreditAcct:=PaymentDed.CreditAcct;
                  //EMM to force the department code
                  IF PaymentDed."Department Code" ='' THEN
                   BEGIN
                   Emprec2.RESET;
                   IF Emprec2.GET(PaymentDed."Employee No") THEN
                     AssignMatrix."Department Code":=Emprec2."Department Code";
                   END;
                IF EmpRec.GET(PaymentDed."Employee No") THEN BEGIN
                   IF (EmpRec.Status=EmpRec.Status::Active) AND (CreateRec=TRUE) THEN
                      AssignMatrix.INSERT;
                 END;
               END;
        
              UNTIL PaymentDed.NEXT=0;
             END;
          //Commented this part was creating another entry for rounded amount---catered for KIMANTHI
          */
        // End of LOB

    end;

    procedure Initialize()
    var
        InitEarnDeduct: Record "Assignment Matrix";
    begin

        InitEarnDeduct.SETRANGE(InitEarnDeduct.Closed, FALSE);

        REPEAT
            InitEarnDeduct."Payroll Period" := PayperiodStart;
            InitEarnDeduct.MODIFY;
        UNTIL InitEarnDeduct.NEXT = 0;
    end;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining := TaxableAmount;
        //AmountRemaining:=ROUND(AmountRemaining,0.01,'<');
        EndTax := FALSE;

        TaxTable.SETRANGE("Table Code", TaxCode);

        IF TaxTable.FIND('-') THEN BEGIN
            REPEAT
                IF AmountRemaining <= 0 THEN
                    EndTax := TRUE
                ELSE BEGIN
                    IF TaxableAmount > TaxTable."Upper Limit" THEN
                        Tax := TaxTable."Taxable Amount" * TaxTable.Percentage / 100
                    ELSE BEGIN
                        Tax := (AmountRemaining - 1) * TaxTable.Percentage / 100;
                        TotalTax := TotalTax + Tax;
                        EndTax := TRUE;
                    END;
                    IF NOT EndTax THEN BEGIN
                        AmountRemaining := AmountRemaining - TaxTable."Taxable Amount";
                        TotalTax := TotalTax + Tax;
                    END;
                END;
            UNTIL (TaxTable.NEXT = 0) OR EndTax = TRUE;
        END;
        TotalTax := TotalTax;
        //TotalTax:=PayrollRounding(TotalTax);
        //TotalTax:=ROUND(TotalTax,0.1,'>') ;
        IncomeTax := -TotalTax;
    end;

    procedure CreateLIBenefit(var Employee: Code[10]; var BenefitCode: Code[10]; var ReducedBalance: Decimal)
    var
        PaymentDeduction: Record "Assignment Matrix";
        Payrollmonths: Record "Payroll Period";
        allowances: Record Earnings;
    begin
        PaymentDeduction.INIT;
        PaymentDeduction."Employee No" := Employee;
        PaymentDeduction.Code := BenefitCode;
        PaymentDeduction.Type := PaymentDeduction.Type::Payment;
        PaymentDeduction."Payroll Period" := CALCDATE('1M', PayperiodStart);
        PaymentDeduction.Amount := ReducedBalance * InterestDiff;
        PaymentDeduction."Non-Cash Benefit" := TRUE;
        PaymentDeduction.Taxable := TRUE;
        //PaymentDeduction."Next Period Entry":=TRUE;
        IF allowances.GET(BenefitCode) THEN
            PaymentDeduction.Description := allowances.Description;
        PaymentDeduction.INSERT;
    end;

    procedure CoinageAnalysis(var NetPay: Decimal) NetPay1: Decimal
    var
        Index: Integer;
        Intex: Integer;
        AmountArray: array[15] of Decimal;
        NoOfUnitsArray: array[15] of Integer;
        MinAmount: Decimal;
    begin
        CfAmount := NetPay;
        Index := 1;
        /*CoinageTable.RESET;
        IF CoinageTable.FIND('-') THEN
        BEGIN
        REPEAT
        AmountArray[Index]:=CoinageTable.Amount;
        Index:=Index+1;
        UNTIL CoinageTable.NEXT=0;
        END;*/
        Intex := Index - 1;
        REPEAT

            IF ((CfAmount >= AmountArray[Intex]) AND (AmountArray[Intex] <> 0)) THEN BEGIN
                NoOfUnitsArray[Intex] := CfAmount DIV AmountArray[Intex];
                CfAmount := CfAmount - NoOfUnitsArray[Intex] * AmountArray[Intex];
            END;
            MinAmount := AmountArray[Intex];
            Intex := Intex - 1;
        UNTIL Intex = 0;

        IF (NOT Rounding) AND (CfAmount <> 0) THEN
            NetPay1 := MinAmount - CfAmount
        ELSE
            NetPay1 := CfAmount;

    end;
}

