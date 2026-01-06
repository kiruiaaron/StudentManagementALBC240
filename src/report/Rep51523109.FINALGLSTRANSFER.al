
report 51523109 "FINAL GLS TRANSFER"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(EmployeeNew; "Employee Payroll")
        {
            DataItemTableView = SORTING("Department Code")
                                ORDER(Ascending)
                                WHERE("HR Status" = FILTER(Normal));
            RequestFilterFields = "Pay Period Filter";

            trigger OnAfterGetRecord()
            begin
                IncomeTax := 0;
                relief := 0;
                NHIFRelief := 0;
                InsuranceRelief := 0;

                "Employee Payroll".RESET;
                "Employee Payroll".COPY(EmployeeNew);
                LineNumber := LineNumber + 10;

                "Employee Payroll".SETRANGE("Employee Payroll"."Pay Period Filter", DateSpecified);
                "Employee Payroll".CALCFIELDS("Cumm. Basic Pay", "Cumm. PAYE", "Cumm. Net Pay");

                //Get Tax and Taxable amount
                "Employee Payroll".CALCFIELDS("Employee Payroll"."Taxable Allowance", "Employee Payroll"."Tax Deductible Amount");
                /*
                       MESSAGE('%1', "Employee Payroll"."Cumm. Basic Pay");
                      MESSAGE('%1',"Employee Payroll"."Taxable Allowance" );
                      ERROR('%1', "Employee Payroll"."Tax Deductible Amount");
                  */
                TaxableAmount := "Employee Payroll"."Cumm. Basic Pay" + "Employee Payroll"."Taxable Allowance";

                IncomeTax := PayrollCodeunit.CalculateTaxableAmount("Employee Payroll", "Employee Payroll"."No.", DateSpecified,
                NewRelief, TaxablePayNew, InsuranceReliefNew, TaxChargedNew, finalTax);

                //Added for PAYEE 2017 JKN 16thNov 2023
                IF (DateSpecified >= 20170101D) AND (DateSpecified <= 20171231D) THEN
                    relief := 1280;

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

                //JKN Feb 13th 2023 JKN Insurance Relief
                InsuranceRelief := 0;
                Earn.RESET;
                Earn.SETRANGE(Earn."Earning Type", Earn."Earning Type"::"Insurance Relief");
                Earn.SETRANGE(Earn."Non-Cash Benefit", TRUE);
                IF Earn.FIND('-') THEN BEGIN
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period", DateSpecified);
                    AssignMatrix.SETRANGE(Type, AssignMatrix.Type::Payment);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No", "Employee Payroll"."No.");
                    AssignMatrix.SETRANGE(Code, Earn.Code);
                    IF AssignMatrix.FIND('-') THEN
                        InsuranceRelief := AssignMatrix.Amount;
                END;
                //***********************************************************

                IF IncomeTax < 0 THEN
                    IncomeTax := IncomeTax + relief;

                IF IncomeTax > 0 THEN
                    IncomeTax := 0;

                IF IncomeTax < 0 THEN
                    IncomeTax := IncomeTax + ABS(InsuranceRelief) + ABS(NHIFRelief); //JKN Feb 2023

                //End;
                HREmp.RESET;
                HREmp.SETRANGE(HREmp."No.", EmployeeNew."No.");
                IF HREmp.FIND('-') THEN BEGIN
                    GlobalDim2 := HREmp."Department Code";
                    GlobalDim3 := HREmp."Department Code";
                    GlobalDim1 := HREmp.Campus;
                END ELSE
                    CurrReport.SKIP;

                //Test the GL's
                IF PostingGroup.GET("Employee Payroll"."Posting Group") THEN BEGIN

                    PostingGroup.TESTFIELD("Salary Account");
                    PostingGroup.TESTFIELD("Income Tax Account");
                    PostingGroup.TESTFIELD("Net Salary Payable");
                    PostingGroup.TESTFIELD("SSF Employer Account");
                    PostingGroup.TESTFIELD("Pension Employer Acc");

                    //Get employees Posting Group and the Posting Accounts
                    TaxAccount := PostingGroup."Income Tax Account";
                    SalariesAcc := PostingGroup."Salary Account";
                    PayablesAcc := PostingGroup."Net Salary Payable";
                    NSSFEMPyer := PostingGroup."SSF Employer Account";
                    PensionEMPyer := PostingGroup."Pension Employer Acc";
                END
                ELSE
                    ERROR('Posting group must be specified');

                GenJnline.INIT;
                GenJnline."Journal Template Name" := 'GENERAL';
                GenJnline."Journal Batch Name" := 'SALARIES';
                GenJnline."Line No." := LineNumber;
                GenJnline."Document No." := "Slip/Receipt No";
                GenJnline."Bal. Account Type" := GenJnline."Bal. Account Type"::"G/L Account";
                GenJnline."Bal. Account No." := PayablesAcc;
                GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                GenJnline."Account No." := SalariesAcc;
                GenJnline."Posting Date" := PostingDate;
                GenJnline.VALIDATE(GenJnline."Account No.");
                GenJnline.Description := 'Basic Salary-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                GenJnline."Document No." := PayPeriodtext;
                GenJnline.Amount := PayrollRounding("Employee Payroll"."Cumm. Basic Pay");
                GenJnline.VALIDATE(Amount);
                GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                //TODO GenJnline."Department Code" := GlobalDim2;
                GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                //  GenJnline."Shortcut Dimension 3 Code":=GlobalDim3;
                //GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");

                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                //GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                IF GenJnline.Amount <> 0 THEN
                    GenJnline.INSERT;

                /*   Requested not to be included in the Journal
                //NET PAY
                  LineNumber:=LineNumber+100;
                  GenJnline.INIT;
                  GenJnline."Journal Template Name":='GENERAL';
                  GenJnline."Journal Batch Name":='SALARIES';
                  GenJnline."Line No.":=LineNumber;
                  GenJnline."Document No.":="Slip/Receipt No";
                  GenJnline."Bal. Account Type":=GenJnline."Bal. Account Type"::"G/L Account";
                  GenJnline."Bal. Account No.":=PayablesAcc;
                  GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                  GenJnline."Account No.":=PayablesAcc;
                  GenJnline."Posting Date":=PostingDate;
                  GenJnline.VALIDATE(GenJnline."Account No.");
                  GenJnline.Description:='Net PAY-'+EmployeeNew."First Name"+ ' '+EmployeeNew."Last Name";
                  GenJnline."Document No.":=PayPeriodtext;
                  GenJnline.Amount:="Employee Payroll"."Cumm. Net Pay";
                  GenJnline."Shortcut Dimension 1 Code":=GlobalDim1;
                  //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");
                  GenJnline.Amount:=PayrollRounding(GenJnline.Amount);
                  GenJnline.VALIDATE(Amount);
                  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                 IF GenJnline.Amount<>0 THEN
                    GenJnline.INSERT;
                
                  LineNumber:=LineNumber+100;
                 */
                //TAX
                LineNumber := LineNumber + 100;
                GenJnline.INIT;
                GenJnline."Journal Template Name" := 'GENERAL';
                GenJnline."Journal Batch Name" := 'SALARIES';
                GenJnline."Line No." := LineNumber;
                GenJnline."Document No." := "Slip/Receipt No";
                GenJnline."Bal. Account Type" := GenJnline."Bal. Account Type"::"G/L Account";
                GenJnline."Bal. Account No." := PayablesAcc;
                GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                GenJnline."Account No." := TaxAccount;
                GenJnline."Posting Date" := PostingDate;
                GenJnline.VALIDATE(GenJnline."Account No.");
                GenJnline.Description := 'PAYE-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                GenJnline."Document No." := PayPeriodtext;
                GenJnline.Amount := IncomeTax;
                GenJnline.VALIDATE(Amount);
                GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                //TODO GenJnline."Department Code" := GlobalDim2;
                GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                IF GenJnline.Amount <> 0 THEN
                    GenJnline.INSERT;
                LineNumber := LineNumber + 100;

                //------------------------------------------------------------------------------------------------
                //DEDUCTIONS and Earnings
                /*Post Employees Deductions here...
                 Start with Non Pension Funds*/
                "AssMatrix-Gn Jnl".RESET;
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Employee No", "Employee Payroll"."No.");
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl".Type, "AssMatrix-Gn Jnl".Type::Deduction);
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl".Retirement, FALSE);
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Payroll Period", DateSpecified);
                IF "AssMatrix-Gn Jnl".FIND('-') THEN BEGIN
                    REPEAT
                        //Check under deduction if HAS Customer Posting Group then---Pass it to Customer Debtors

                        Deductions.RESET;
                        Deductions.SETRANGE(Deductions.Code, "AssMatrix-Gn Jnl".Code);
                        IF Deductions.FIND('-') THEN BEGIN

                            //IF Deductions."Customer Posting Group"='' THEN BEGIN
                            LineNumber := LineNumber + 100;
                            GenJnline.INIT;
                            GenJnline."Journal Template Name" := 'GENERAL';
                            GenJnline."Journal Batch Name" := 'SALARIES';
                            GenJnline."Line No." := LineNumber;
                            GenJnline."Document No." := "Slip/Receipt No";
                            GenJnline."Bal. Account Type" := GenJnline."Account Type"::"G/L Account";
                            GenJnline."Bal. Account No." := PayablesAcc;
                            IF Deductions."Customer Posting Group" <> '' THEN BEGIN
                                StaffLoansCard.RESET;
                                StaffLoansCard.SETRANGE(StaffLoansCard."Staff No.", EmployeeNew."No.");
                                StaffLoansCard.SETRANGE(StaffLoansCard."Customer Posting Group", Deductions."Customer Posting Group");
                                IF StaffLoansCard.FIND('-') THEN BEGIN
                                    GenJnline."Account Type" := GenJnline."Account Type"::Customer;
                                    GenJnline."Account No." := StaffLoansCard."No.";
                                END;
                            END ELSE BEGIN
                                GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                                GenJnline."Account No." := Deductions."G/L Account";
                            END;
                            GenJnline."Posting Date" := PostingDate;
                            GenJnline.VALIDATE(GenJnline."Account No.");
                            GenJnline.Description := "AssMatrix-Gn Jnl".Description + '-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                            GenJnline."Document No." := PayPeriodtext;
                            GenJnline.Amount := PayrollRounding("AssMatrix-Gn Jnl".Amount);
                            GenJnline.VALIDATE(Amount);
                            GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;

                            //TODO GenJnline."Department Code" := GlobalDim2;
                            GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                            GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                            //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                            //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                            GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                            IF GenJnline.Amount <> 0 THEN
                                GenJnline.INSERT;
                            LineNumber := LineNumber + 100;

                            //Post interest if Has Interest
                            IF "AssMatrix-Gn Jnl"."Interest Amount" > 0 THEN BEGIN
                                LineNumber := LineNumber + 100;
                                GenJnline.INIT;
                                GenJnline."Journal Template Name" := 'GENERAL';
                                GenJnline."Journal Batch Name" := 'SALARIES';
                                GenJnline."Line No." := LineNumber;
                                GenJnline."Document No." := "Slip/Receipt No";
                                GenJnline."Bal. Account Type" := GenJnline."Bal. Account Type"::"G/L Account";
                                GenJnline."Bal. Account No." := PayablesAcc;
                                GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                                GenJnline."Account No." := Deductions."G/L Account Employer";
                                GenJnline."Posting Date" := PostingDate;
                                GenJnline.VALIDATE(GenJnline."Account No.");
                                GenJnline.Description := "AssMatrix-Gn Jnl".Description + 'Interest-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                                GenJnline."Document No." := PayPeriodtext;
                                GenJnline.Amount := -"AssMatrix-Gn Jnl"."Interest Amount";
                                GenJnline.Amount := PayrollRounding(GenJnline.Amount);
                                GenJnline.VALIDATE(Amount);
                                GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                                //TODO  GenJnline."Department Code" := GlobalDim2;
                                GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                                //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                                //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                                IF GenJnline.Amount <> 0 THEN
                                    GenJnline.INSERT;
                                LineNumber := LineNumber + 100;
                            END;

                            //Post Employers Portion- HS Levy - JKN 15th Nov 2023
                            IF (("AssMatrix-Gn Jnl"."Employer Amount" <> 0) AND ("AssMatrix-Gn Jnl".Code = '899')) THEN BEGIN
                                LineNumber := LineNumber + 100;
                                GenJnline.INIT;
                                GenJnline."Journal Template Name" := 'GENERAL';
                                GenJnline."Journal Batch Name" := 'SALARIES';
                                GenJnline."Line No." := LineNumber;
                                GenJnline."Document No." := "Slip/Receipt No";
                                GenJnline."Bal. Account Type" := GenJnline."Account Type"::"G/L Account";
                                GenJnline."Bal. Account No." := Deductions."G/L Account";
                                GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                                GenJnline."Account No." := Deductions."G/L Account Employer";
                                GenJnline."Posting Date" := PostingDate;
                                GenJnline.VALIDATE(GenJnline."Account No.");
                                GenJnline.Description := "AssMatrix-Gn Jnl".Description + 'Employer -' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                                GenJnline."Document No." := PayPeriodtext;
                                GenJnline.Amount := PayrollRounding("AssMatrix-Gn Jnl"."Employer Amount"); //Confirm whether to Post the Totals
                                GenJnline.VALIDATE(Amount);
                                GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                                //TODO GenJnline."Department Code" := GlobalDim2;
                                GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                                //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                                //GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                                IF GenJnline.Amount <> 0 THEN
                                    GenJnline.INSERT;
                                LineNumber := LineNumber + 100;
                            END;
                        END;


                    //END;

                    /*
                      //Earnings
                      Earnings.RESET;
                      Earnings.SETRANGE(Earnings.Code,"AssMatrix-Gn Jnl".Code);
                      IF Earnings.FIND('-')THEN BEGIN


                      LineNumber:=LineNumber+100;
                      GenJnline.INIT;
                      GenJnline."Journal Template Name":='GENERAL';
                      GenJnline."Journal Batch Name":='SALARIES';
                      GenJnline."Line No.":=LineNumber;
                      GenJnline."Document No.":="Slip/Receipt No";
                      GenJnline."Bal. Account Type":=GenJnline."Account Type"::"G/L Account";
                      GenJnline."Bal. Account No.":=PayablesAcc;
                      GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                      GenJnline."Account No.":=Earnings."G/L Account";
                      GenJnline."Posting Date":=PostingDate;
                      GenJnline.VALIDATE(GenJnline."Account No.");
                      GenJnline.Description:="AssMatrix-Gn Jnl".Description+'-'+EmployeeNew."First Name"+ ' '+EmployeeNew."Last Name";
                      GenJnline."Document No.":=PayPeriodtext;
                      GenJnline.Amount:=PayrollRounding("AssMatrix-Gn Jnl".Amount);
                      GenJnline.VALIDATE(Amount);

                      Earnings.testfield(Earnings."Department Code");
                      GenJnline."Shortcut Dimension 1 Code":=Earnings."Department Code";

                      GenJnline."Department Code":=GlobalDim2;
                      GenJnline.ValidateShortcutDimCode(3,GlobalDim2);
                      GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                      //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                    //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                     GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                     IF GenJnline.Amount<>0 THEN
                      GenJnline.INSERT;

                      END;
                    */
                    //
                    UNTIL "AssMatrix-Gn Jnl".NEXT = 0;
                END;



                /*Take care of Pension and NSSF Here*/
                "AssMatrix-Gn Jnl".RESET;
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Employee No", "Employee Payroll"."No.");
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl".Type, "AssMatrix-Gn Jnl".Type::Deduction);
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Payroll Period", DateSpecified);
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl".Retirement, TRUE);
                IF "AssMatrix-Gn Jnl".FIND('-') THEN BEGIN

                    REPEAT
                        Deductions.RESET;
                        Deductions.SETRANGE(Deductions.Code, "AssMatrix-Gn Jnl".Code);
                        IF Deductions.FIND('-') THEN BEGIN

                            LineNumber := LineNumber + 100;
                            GenJnline.INIT;
                            TotPensions := 0;
                            TotPensions := ABS("AssMatrix-Gn Jnl".Amount);
                            GenJnline."Journal Template Name" := 'GENERAL';
                            GenJnline."Journal Batch Name" := 'SALARIES';
                            GenJnline."Line No." := LineNumber;
                            GenJnline."Document No." := "Slip/Receipt No";
                            GenJnline."Bal. Account Type" := GenJnline."Account Type"::"G/L Account";
                            GenJnline."Bal. Account No." := PayablesAcc;
                            GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";

                            GenJnline."Account No." := Deductions."G/L Account";
                            GenJnline."Posting Date" := PostingDate;
                            GenJnline.VALIDATE(GenJnline."Account No.");
                            GenJnline.Description := "AssMatrix-Gn Jnl".Description + '-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                            GenJnline."Document No." := PayPeriodtext;
                            GenJnline.Amount := -TotPensions;
                            GenJnline.Amount := PayrollRounding(GenJnline.Amount);
                            GenJnline.VALIDATE(Amount);
                            GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                            //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                            //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                            //TODO  GenJnline."Department Code" := GlobalDim2;
                            GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                            GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                            GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                            IF GenJnline.Amount <> 0 THEN
                                GenJnline.INSERT;
                            /*
                           //Balance that amount
                           LineNumber:=LineNumber+100;
                           GenJnline.INIT;
                           TotPensions:=0;
                           TotPensions:=ABS("AssMatrix-Gn Jnl".Amount);
                           GenJnline."Journal Template Name":='GENERAL';
                           GenJnline."Journal Batch Name":='SALARIES';
                           GenJnline."Line No.":=LineNumber;
                           GenJnline."Document No.":="Slip/Receipt No";
                           GenJnline."Bal. Account Type":=GenJnline."Account Type"::"G/L Account";
                           GenJnline."Bal. Account No.":=PayablesAcc;
                           GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";

                           GenJnline."Account No.":=Deductions."G/L Account";
                           GenJnline."Posting Date":=PostingDate;
                           GenJnline.VALIDATE(GenJnline."Account No.");
                           GenJnline.Description:="AssMatrix-Gn Jnl".Description+'-'+EmployeeNew."First Name"+ ' '+EmployeeNew."Last Name";
                           GenJnline."Document No.":=PayPeriodtext;
                           GenJnline.Amount:=TotPensions;
                           GenJnline.Amount:=PayrollRounding(GenJnline.Amount);
                           GenJnline.VALIDATE(Amount);
                           GenJnline."Shortcut Dimension 1 Code":=GlobalDim1;
                           GenJnline."Department Code":=GlobalDim2;
                           GenJnline.ValidateShortcutDimCode(3,GlobalDim2);
                           GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                           //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                         //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                          GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                          IF GenJnline.Amount<>0 THEN
                           GenJnline.INSERT;

                           //

                            */
                            LineNumber := LineNumber + 100;

                            //Post Employers Portion
                            IF "AssMatrix-Gn Jnl"."Employer Amount" <> 0 THEN BEGIN
                                LineNumber := LineNumber + 100;
                                GenJnline.INIT;
                                GenJnline."Journal Template Name" := 'GENERAL';
                                GenJnline."Journal Batch Name" := 'SALARIES';
                                GenJnline."Line No." := LineNumber;
                                GenJnline."Document No." := "Slip/Receipt No";
                                GenJnline."Bal. Account Type" := GenJnline."Account Type"::"G/L Account";
                                GenJnline."Bal. Account No." := Deductions."G/L Account";
                                GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                                //Separate for NSSF and Pensions

                                IF Deductions.IsStatutoryDeduction THEN
                                    GenJnline."Account No." := NSSFEMPyer
                                ELSE
                                    GenJnline."Account No." := PensionEMPyer;

                                GenJnline."Posting Date" := PostingDate;
                                GenJnline.VALIDATE(GenJnline."Account No.");
                                GenJnline.Description := "AssMatrix-Gn Jnl".Description + '-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                                GenJnline."Document No." := PayPeriodtext;
                                GenJnline.Amount := PayrollRounding("AssMatrix-Gn Jnl"."Employer Amount"); //Confirm whether to Post the Totals
                                GenJnline.VALIDATE(Amount);
                                GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                                //TODO  GenJnline."Department Code" := GlobalDim2;
                                GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                                //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                                //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                                GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                                IF GenJnline.Amount <> 0 THEN
                                    GenJnline.INSERT;
                                LineNumber := LineNumber + 100;
                            END;

                        END;

                    UNTIL "AssMatrix-Gn Jnl".NEXT = 0;

                END;

                //Post Earnings

                //Earnings
                "AssMatrix-Gn Jnl".RESET;
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Employee No", "Employee Payroll"."No.");
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl".Type, "AssMatrix-Gn Jnl".Type::Payment);
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Non-Cash Benefit", FALSE); //JKN Feb 2023
                "AssMatrix-Gn Jnl".SETRANGE("AssMatrix-Gn Jnl"."Payroll Period", DateSpecified);

                IF "AssMatrix-Gn Jnl".FIND('-') THEN BEGIN

                    REPEAT

                        Earnings.RESET;
                        Earnings.SETRANGE(Earnings.Code, "AssMatrix-Gn Jnl".Code);
                        IF Earnings.FIND('-') THEN BEGIN


                            LineNumber := LineNumber + 100;
                            GenJnline.INIT;
                            GenJnline."Journal Template Name" := 'GENERAL';
                            GenJnline."Journal Batch Name" := 'SALARIES';
                            GenJnline."Line No." := LineNumber;
                            GenJnline."Document No." := "Slip/Receipt No";
                            GenJnline."Bal. Account Type" := GenJnline."Account Type"::"G/L Account";
                            GenJnline."Bal. Account No." := PayablesAcc;
                            GenJnline."Account Type" := GenJnline."Account Type"::"G/L Account";
                            GenJnline."Account No." := Earnings."G/L Account";
                            GenJnline."Posting Date" := PostingDate;
                            GenJnline.VALIDATE(GenJnline."Account No.");
                            GenJnline.Description := "AssMatrix-Gn Jnl".Description + '-' + EmployeeNew."First Name" + ' ' + EmployeeNew."Last Name";
                            GenJnline."Document No." := PayPeriodtext;
                            GenJnline.Amount := PayrollRounding("AssMatrix-Gn Jnl".Amount);
                            GenJnline.VALIDATE(Amount);
                            GenJnline."Shortcut Dimension 1 Code" := GlobalDim1;
                            //GenJnline."Shortcut Dimension 2 Code":=GlobalDim2;
                            //  GenJnline.VALIDATE(GenJnline."Shortcut Dimension 3 Code");

                            //TODO   GenJnline."Department Code" := GlobalDim2;
                            GenJnline.ValidateShortcutDimCode(3, GlobalDim2);
                            GenJnline.VALIDATE(GenJnline."Shortcut Dimension 1 Code");
                            GenJnline.VALIDATE(GenJnline."Shortcut Dimension 2 Code");
                            IF GenJnline.Amount <> 0 THEN
                                GenJnline.INSERT;

                        END;

                    UNTIL "AssMatrix-Gn Jnl".NEXT = 0;

                END;

                //

            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Journals Created Successfully');
            end;

            trigger OnPreDataItem()
            begin

                //Filter Employee Details
                PermanentPayroll := TRUE;
                ContractPayroll := TRUE;
                /* Memberof.RESET;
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
                IF (PermanentPayroll = FALSE) AND (ContractPayroll = FALSE) THEN
                    ERROR('You Are NOT Allowed to Access the Payroll');
                IF (PermanentPayroll = TRUE) AND (ContractPayroll = TRUE) THEN BEGIN
                    Both := TRUE;
                END ELSE BEGIN
                    IF PermanentPayroll = TRUE THEN
                        EmployeeNew.SETRANGE(EmployeeNew.Permanent, TRUE);
                    IF ContractPayroll = TRUE THEN
                        EmployeeNew.SETRANGE(EmployeeNew.Permanent, FALSE);
                END;
                //


                IF DateSpecified = 0D THEN
                    ERROR('Pay Date must be Specified for the Period');
                LineNumber := 10000;
                GetCurrentPeriod;
                IF PeriodStartDate <> PayrollPeriod."Starting Date" THEN
                    //IF NOT CONFIRM('You are about to Transfer the Payroll summary for the Wrong Period,Continue?',FALSE) THEN
                    //CurrReport.QUIT;


                    CoRec.GET;
                CoName := CoRec.Name;
                IF BeginDate = DateSpecified THEN
                    "Employee Payroll".SETRANGE(Status, "Employee Payroll".Status::Active);
                NoOfRecords := COUNT;
                NoOfColumns := 3;
                LastFieldNo := FIELDNO("No.");

                //Create batch

                GenJnlBatch.RESET;
                GenJnlBatch.SETRANGE(GenJnlBatch."Journal Template Name", 'GENERAL');
                GenJnlBatch.SETRANGE(GenJnlBatch.Name, 'SALARIES');
                IF GenJnlBatch.FIND('-') THEN BEGIN

                END ELSE BEGIN
                    GenJnlBatch.INIT;
                    GenJnlBatch."Journal Template Name" := 'GENERAL';
                    GenJnlBatch.Name := 'SALARIES';
                    GenJnlBatch.INSERT;
                END;
                // End Create Batch


                GeneraljnlLine.SETRANGE(GeneraljnlLine."Journal Batch Name", 'SALARIES');
                IF GeneraljnlLine.FIND('-') THEN
                    GeneraljnlLine.DELETEALL;

                "Slip/Receipt No" := UPPERCASE(PayPeriodtext);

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
        PayPeriodtext := EmployeeNew.GETFILTER("Pay Period Filter");

        IF PayPeriodtext = '' THEN
            ERROR('Pay period must be specified for this report');


        DateSpecified := EmployeeNew.GETRANGEMIN("Pay Period Filter");
        HoldDate := EmployeeNew.GETRANGEMIN("Pay Period Filter");
        IF PayPeriod.GET(DateSpecified) THEN BEGIN
            IF PayPeriod.Closed = FALSE THEN
                //error('You can only Create Journals for a closed period');

                PayPeriodtext := PayPeriod.Name;
            Year := DATE2DMY(HoldDate, 3);

            PayPeriodtext := PayPeriodtext + '-' + FORMAT(Year);

            EndDate := CALCDATE('1M', DateSpecified - 1);
            PostingDate := EndDate;
        END;
    end;

    var
        Addr: array[10, 30] of Text[250];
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
        EmpNo: Code[20];
        TaxableAmount: Decimal;
        PAYE: Decimal;
        ArrEarnings: array[3, 60] of Text[250];
        ArrDeductions: array[3, 60] of Text[250];
        Index: Integer;
        Index1: Integer;
        j: Integer;
        ArrEarningsAmt: array[3, 60] of Text[60];
        ArrDeductionsAmt: array[3, 60] of Decimal;
        Year: Integer;
        EmpArray: array[10, 15] of Decimal;
        HoldDate: Date;
        DenomArray: array[3, 12] of Text[50];
        NoOfUnitsArray: array[3, 12] of Integer;
        AmountArray: array[3, 12] of Decimal;
        PayModeArray: array[3] of Text[30];
        HoursArray: array[3, 60] of Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        TaxCode: Code[20];
        HoursBal: Decimal;
        Pay: Record Earnings;
        Ded: Record Deductions;
        Loans1: Record "Loans transactions";
        HoursArrayD: array[3, 60] of Decimal;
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
        Message2: array[3, 1] of Text[250];
        DeptArr: array[3, 1] of Text[60];
        BasicPay: array[3, 1] of Text[250];
        InsurEARN: Decimal;
        HasInsurance: Boolean;
        HREmp: Record "HR Employee";
        RoundedAmt: Decimal;
        TerminalDues: Decimal;
        Earn: Record Earnings;
        AssignMatrix: Record "Assignment Matrix";
        RoundingDesc: Text[60];
        TaxAccount: Code[10];
        SalariesAcc: Code[10];
        PayablesAcc: Code[10];
        First: Code[10];
        Last: Code[10];
        EmployeeTemp: Record "Employee Payroll" temporary;
        TotalDebits: Decimal;
        TotalCredits: Decimal;
        AssignmentMat: Record "Assignment Matrix";
        JnlTemp: Record 232;
        Found: Boolean;
        TotalSSF: Decimal;
        PeriodStartDate: Date;
        "AssMatrix-Gn Jnl": Record "Assignment Matrix";
        TotEarningAmt: Decimal;
        GeneraljnlLine: Record "Gen. Journal Line";
        PostingDate: Date;
        CurrentJnlBatchName: Code[10];
        Narration: Text[50];
        LoanApplication: Record "Store Requistion Lines";
        "Slip/Receipt No": Code[50];
        SaccoLnInt: Decimal;
        "Bank Account": Code[10];
        EmpBOSADet: Record Customer;
        TotEmployer: Decimal;
        GrossPay: Decimal;
        Totalgross: Decimal;
        TotalncomeTax: Decimal;
        TotalNetPay: Decimal;
        TotalBasic: Decimal;
        PostingGroup: Record "CBSL Employee Posting Group";
        GenJnline: Record "Gen. Journal Line";
        LineNumber: Integer;
        LastFieldNo: Integer;
        Earnings: Record Earnings;
        Deductions: Record Deductions;
        SaccoLoans: Record "Store Requistion Lines";
        TotalInterest: Decimal;
        TotSaccoLnInt: Decimal;
        TotalIntr: Decimal;
        TOTNET: Decimal;
        TotInsuranceAmt: Decimal;
        DeductINT: Record Deductions;
        AssMatrix: Record "Assignment Matrix";
        CoLNInterest: Decimal;
        TotalBOSA: Decimal;
        TotalCOLNS: Decimal;
        TotBOSALns: Decimal;
        TotBOSAIntr: Decimal;
        TotCOLNS: Decimal;
        TotCOLNSIntr: Decimal;
        GenJnlBatch: Record 232;
        "Employee Posting Group": Record "CBSL Employee Posting Group";
        GetPeriodFilter: Date;
        PayrollPeriod: Record "Payroll Period";
        Payday: Date;
        EmployeePAmt: Decimal;
        TotGROSSPAY: Decimal;
        DonorAmt: Decimal;
        ExcessSalaryAmt: Decimal;
        StaffLoansCard: Record Customer;
        TotPensions: Decimal;
        NSSFEMPyer: Code[20];
        PensionEMPyer: Code[20];
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        DocNo: Text[30];
        GlobalDim3: Code[30];
        "//***************************": Integer;
        ReliefFxn: Decimal;
        NHIFRelief: Decimal;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN BEGIN
            PayPeriodtext := PayPeriod.Name;
            DocNo := PayPeriod.Name;
            BeginDate := PayPeriod."Starting Date";
        END;
    end;

    procedure GetTaxBracket1(var TaxableAmount: Decimal)
    var
        TaxTable: Record Brackets;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining := TaxableAmount;
        TaxTable.FIND('-');
        REPEAT
            IF AmountRemaining <= 0 THEN
                EndTax := TRUE
            ELSE BEGIN
                IF AmountRemaining >= TaxTable."Taxable Amount" THEN
                    Tax := TaxTable."Taxable Amount" * TaxTable.Percentage / 100
                ELSE BEGIN
                    Tax := AmountRemaining * TaxTable.Percentage / 100;
                    EndTax := TRUE;
                END;
                AmountRemaining := AmountRemaining - TaxTable."Taxable Amount";
                //IF EndTax=FALSE THEN
                TotalTax := TotalTax + Tax;
            END;
        UNTIL (TaxTable.NEXT = 0);
        PAYE := -TotalTax;
    end;

    procedure CoinageAnalysis(var NetPay: Decimal; var ColNo: Integer)
    var
        Index: Integer;
        Intex: Integer;
    begin
        Index := 1;
        Intex := 1;
        FOR Intex := 1 TO 12 DO BEGIN
            REPEAT
                CLEAR(NoOfUnitsArray[ColNo] [Intex]);
                CLEAR(DenomArray[ColNo] [Index]);
                Index := Index + 1;
                Intex := Intex + 1;
            UNTIL Index > 12;
        END;

        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::Cash THEN
            PayModeArray[ColNo] := 'Cash';
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::Bank THEN
            PayModeArray[ColNo] := 'Bank';
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::"Bank Transfer" THEN
            PayModeArray[ColNo] := 'Bank Transfer';
        IF "Employee Payroll"."Pay Mode" = "Employee Payroll"."Pay Mode"::Cheque THEN
            PayModeArray[ColNo] := 'Cheque';
        Index := 12;
        /*IF CoinageTable.FIND('-') THEN
        BEGIN
        REPEAT
        
        DenomArray[ColNo][Index]:=CoinageTable."Amount Description";
        AmountArray[ColNo][Index]:=CoinageTable.Amount;
        Index:=Index-1;
        UNTIL CoinageTable.NEXT=0;
        END;*/
        //COMPRESSARRAY(DenomArray);


        FOR Intex := 1 TO 12 DO BEGIN
            IF ((NetPay >= AmountArray[ColNo] [Intex]) AND (AmountArray[ColNo] [Intex] <> 0)) THEN
                NoOfUnitsArray[ColNo] [Intex] := NetPay DIV AmountArray[ColNo] [Intex];
            NetPay := NetPay - NoOfUnitsArray[ColNo] [Intex] * AmountArray[ColNo] [Intex];
        END;
        Index := 1;
        Intex := 1;
        IF PayModeArray[ColNo] <> 'Cash' THEN
            FOR Intex := 1 TO 12 DO BEGIN
                REPEAT
                    CLEAR(NoOfUnitsArray[ColNo] [Intex]);
                    CLEAR(DenomArray[ColNo] [Index]);
                    Index := Index + 1;
                    Intex := Intex + 1;
                UNTIL Index > 12;
            END;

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

    procedure AdjustPostingGr()
    begin
        IF AssignmentMat.FIND('-') THEN BEGIN
            REPEAT
                IF EmpRec.GET(AssignmentMat."Employee No") THEN
                    AssignmentMat."Posting Group Filter" := EmpRec."Posting Group";
                AssignmentMat.MODIFY;
            UNTIL AssignmentMat.NEXT = 0;
        END;
    end;

    procedure GetCurrentPeriod()
    var
        PayPeriodRec: Record "Payroll Period";
    begin
        PayPeriodRec.SETRANGE(PayPeriodRec.Closed, FALSE);
        IF PayPeriodRec.FIND('-') THEN
            PeriodStartDate := PayPeriodRec."Starting Date";
        BeginDate := PeriodStartDate;
    end;
}

