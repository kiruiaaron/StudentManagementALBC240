

table 51523171 "Assignment Matrix"
{
    DrillDownPageID = 51523226;
    LookupPageID = 51523226;

    fields
    {
        field(1; "Employee No"; Code[30])
        {
            NotBlank = true;
            TableRelation = "Employee Payroll";

            trigger OnValidate()
            begin
                IF Empl.GET("Employee No") THEN BEGIN
                    "Posting Group Filter" := Empl."Posting Group";
                    "Department Code" := Empl."Department Code";
                    "Salary Grade" := Empl."Salary Type";
                    "Basic Pay" := Empl."Basic Pay";
                    "Posting Group Filter" := Empl."Posting Group";
                    Permanent := Empl.Permanent;
                    IF Empl."Posting Group" = '' THEN
                        ERROR('Assign  %1  %2 a posting group before assigning any earning or deduction', Empl."First Name", Empl."Last Name");
                    IF Empl.Status <> Empl.Status::Active THEN
                        ERROR('Can only assign Earnings and deductions to Active Employees Please confirm if ' + //
                        '%1 %2 is an Active Employee', Empl."First Name", Empl."Last Name");
                END;
            end;
        }
        field(2; Type; Option)
        {
            NotBlank = false;
            OptionMembers = Payment,Deduction,"Saving Scheme";
        }
        field(3; "Code"; Code[50])
        {
            NotBlank = true;
            TableRelation = IF (Type = CONST(Payment)) Earnings
            ELSE IF (Type = CONST(Deduction)) Deductions;

            trigger OnValidate()
            begin
                GetPayPeriod;
                "Payroll Period" := PayStartDate;
                "Pay Period" := PayPeriodText;

                //*********************Allowances Calculation rules etc***************
                IF Type = Type::Payment THEN BEGIN
                    IF Payments.GET(Code) THEN BEGIN
                        Sorting := Payments.Sorting;
                        Rounding := Payments.Rounding;
                        "Time Sheet" := Payments."Time Sheet";
                        Description := Payments.Description;
                        IF Payments."Earning Type" = Payments."Earning Type"::"Tax Relief" THEN
                            "Tax Relief" := TRUE;

                        IF Payments."Benefit Excluded HS Levy" THEN
                            "Benefit Excluded HS Levy" := TRUE;

                        "Non-Cash Benefit" := Payments."Non-Cash Benefit";
                        Quarters := Payments.Quarters;
                        Paydeduct := Payments.Percentage;
                        Taxable := Payments.Taxable;
                        "Tax Deductible" := Payments."Reduces Tax";
                        "Effective Start Date" := Payments."Start Date";
                        "Effective End Date" := Payments."End Date";
                        IF Payments."Pay Type" = Payments."Pay Type"::Recurring THEN
                            "Next Period Entry" := TRUE;
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Flat amount" THEN
                            Amount := Payments."Flat Amount";

                        IF Payments."Calculation Method" = Payments."Calculation Method"::"% of Basic pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Amount := Payments.Percentage / 100 * Empl."Basic Pay";
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                HRSetup.GET;
                                //IF HRSetup."Overtime Factor"<>0 THEN
                                //Amount:=("No. of Units"* Empl."Hourly Rate" *Payments."Overtime Factor");//HRSetup."Company overtime hours";
                                Amount := "No. of Units" * Payments."Daily Rate";
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;

                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Based on Daily Rate" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Amount := "No. of Units" * Empl."Daily Rate";//*Payments."Overtime Factor";
                                IF Payments."Overtime Factor" <> 0 THEN
                                    Amount := "No. of Units" * Empl."Daily Rate" * Payments."Overtime Factor";
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;



                        IF Payments."Calculation Method" = Payments."Calculation Method"::"% of Gross pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Empl.CALCFIELDS(Empl."Total Allowances");
                                Amount := ((Payments.Percentage / 100) * (Empl."Basic Pay" + Empl."Total Allowances"));
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"% of Taxable income" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Empl.SETRANGE("Pay Period Filter", PayStartDate);
                                Empl.CALCFIELDS(Empl."Taxable Allowance");
                                Amount := ((Payments.Percentage / 100) * (Empl."Basic Pay" + Empl."Taxable Allowance"));
                                Amount := PayrollRounding(Amount);//round
                                                                  //  IF "Value of Quarters">Amount THEN
                                                                  // Amount:="Value of Quarters";
                            END;
                        END;

                        //*******New Addition For NHIF Relief Based on Bracket Table*******************NHIF Jan 2023
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Based on Table" THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                GetBracket(Payments."Payment Table", Empl."Basic Pay");
                            IF Payments.Percentage > 0 THEN
                                Rec.Amount := TableAmount * Payments.Percentage / 100
                            ELSE
                                Rec.Amount := TableAmount;
                        END;
                        //*******Upto here

                        IF Payments."Reduces Tax" THEN BEGIN
                            //Amount:=-Amount; JKN 13th Feb 2023
                            Amount := PayrollRounding(Amount);//round
                        END;

                    END;
                END;

                //*********Deductions****************************************
                IF Type = Type::Deduction THEN BEGIN
                    IF Deductions.GET(Code) THEN BEGIN
                        Sorting := Deductions.Sorting;
                        Statutory := Deductions.IsStatutoryDeduction;
                        StimaInvest := Deductions.StimaInvestment;
                        InsuranceContr := Deductions.Insurance;
                        Rounding := Deductions.Rounding;
                        Description := Deductions.Description;
                        Paydeduct := Deductions.Percentage;
                        "Tax Deductible" := Deductions."Tax deductible";
                        "Effective Start Date" := Deductions."Start date";
                        "Effective End Date" := Deductions."End Date";
                        Retirement := Deductions."Pension Scheme";
                        Shares := Deductions.Shares;
                        IF Deductions.Type = Deductions.Type::Recurring THEN
                            "Next Period Entry" := TRUE;
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"Flat Amount" THEN BEGIN
                            Amount := -Deductions."Flat Amount";
                            "Employer Amount" := Deductions."Flat Amount Employer";
                        END;
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Basic Pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Amount := Paydeduct / 100 * Empl."Basic Pay";
                                Amount := ROUND(Amount, 0.01);//rsound
                                IF Deductions."Pension Scheme" = TRUE THEN
                                    Amount := ROUND(Amount, 1);//round
                            END;

                            IF Deductions."Pension Scheme" = TRUE THEN BEGIN
                                Retirement := Deductions."Pension Scheme";
                                IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Basic Pay" THEN
                                    "Employer Amount" := Deductions."Percentage Employer" / 100 * Empl."Basic Pay"
                                ELSE
                                    "Employer Amount" := Deductions."Flat Amount Employer";
                                "Employer Amount" := PayrollRounding("Employer Amount");//round
                            END;


                            //  IF "Employer Amount" > Deductions."Maximum Amount" THEN
                            //     "Employer Amount":=Deductions."Maximum Amount";
                            Amount := ROUND(Amount, 0.5);//round

                            "Employer Amount" := ROUND("Employer Amount");//round
                        END;

                        //added for Uganda requirements
                        // added by Lob vega
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Gross Pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Empl.SETRANGE("Pay Period Filter", PayStartDate);
                                Empl.CALCFIELDS(Empl."Total Allowances", Empl."HS Levy Allowance Benefit");
                                //MESSAGE('Gross Amount =%1 - Deductions Rate =%2', Empl."Basic Pay"+Empl."Total Allowances",Deductions.Percentage);HS Levy Allowance Benefit

                                Amount := ((Deductions.Percentage / 100) * ((Empl."Basic Pay" + Empl."Total Allowances") - Empl."HS Levy Allowance Benefit"));
                                "Employer Amount" := ((Deductions."Percentage Employer" / 100) * ((Empl."Basic Pay" + Empl."Total Allowances") - Empl."HS Levy Allowance Benefit"));
                                Amount := ROUND(Amount, 1, '=');
                                "Employer Amount" := ROUND("Employer Amount", 1, '=');
                            END;
                        END;
                        //added for BM requirements
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Basic Pay+Hse Allowance" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                /*SalarySteps.GET(Empl."Salary Steps",SalarySteps.Level::"0",Empl."Salary Scheme Category");
                                Amount:=((Deductions.Percentage/100)* (Empl."Basic Pay"+SalarySteps."House allowance"));
                                "Employer Amount":=((Deductions."Percentage Employer"/100)*(Empl."Basic Pay"+SalarySteps."House allowance"));
                                 Amount:=ROUND(Amount,0.01);
                                "Employer Amount":=ROUND("Employer Amount",0.01);*/
                            END;
                        END;
                        //
                        //For maximum amounts
                        IF Type = Type::Deduction THEN
                            IF Deductions."Maximum Amount" > 0 THEN BEGIN
                                IF Amount > Deductions."Maximum Amount" THEN BEGIN
                                    Amount := Deductions."Maximum Amount";
                                END;
                            END;

                        IF Amount > 0 THEN
                            Amount := -Amount;

                        //*******New Addition*******************
                        IF NOT Deductions."Pension Scheme" THEN
                            IF Deductions."Calculation Method" = Deductions."Calculation Method"::"Based on Table" THEN BEGIN
                                IF Empl.GET("Employee No") THEN
                                    GetBracket(Deductions."Deduction Table", Empl."Basic Pay");
                                Rec.Amount := -TableAmount;
                            END;

                        //*******New Addition For NSSF Relief Based on Bracket Table*******************NHIF Feb 2023
                        IF Deductions."Pension Scheme" THEN
                            IF Deductions."Calculation Method" = Deductions."Calculation Method"::"Based on Table" THEN BEGIN
                                GrossPay := 0;
                                IF Empl.GET("Employee No") THEN BEGIN
                                    Empl.CALCFIELDS(Empl."Total Allowances");
                                    GrossPay := (Empl."Basic Pay" + Empl."Total Allowances");
                                    IF Deductions."Deduction Table" = 'NSSF TIER1' THEN
                                        GetBracketNSSFTierI(Deductions."Deduction Table", GrossPay)
                                    ELSE IF Deductions."Deduction Table" = 'NSSF TIER2' THEN
                                        GetBracketNSSFTierII(Deductions."Deduction Table", GrossPay);
                                    Rec.Amount := TableAmount * -1;
                                    Rec."Employer Amount" := TableAmount;
                                END;
                            END;
                        //*******Upto here

                    END
                END;
                //*********Special Deductions.....Loans,Staff welfare,Union Dues etc....Keep track*****
                IF (Type = Type::Deduction) THEN BEGIN
                    IF Deductions.GET(Code) THEN BEGIN
                        IF Deductions.Loan = TRUE THEN BEGIN
                            IF Loan.GET(Rec.Code, Rec."Employee No") THEN BEGIN
                                Description := Deductions.Description;
                                Paydeduct := Deductions.Percentage;
                                "Tax Deductible" := Deductions."Tax deductible";
                                "Effective Start Date" := Loan."Repayment Begin Date";
                                "Effective End Date" := Loan."Repayment End Date";
                                /*****New addition to take care of compound interest****/
                                Loan.CALCFIELDS(Loan."Cumm. Period Repayments1");
                                ReducedBal := Loan."Loan Amount" - Loan."Cumm. Period Repayments1";
                                InterestAmt := Loan."Interest Rate" / (100);
                                InterestAmt := -ReducedBal * InterestAmt;

                                //Change original loan amount to Initial loan amount
                                IF Loan."Interest Type" = Loan."Interest Type"::Simple THEN BEGIN
                                    InterestAmt := ((Loan."Original Loan Amount" * (1 + Loan."No. of Repayments Period")) / 200) / Loan."No. of Repayments Period";
                                END;


                                /*  Shouldn't Deduct IntrestAmount!
                                Amount:=-Loan."Period Repayments"+InterestAmt;
                                */

                                Amount := -Loan."Period Repayments";
                                /*
                                //Armotized for KREP
                                IF Loan."Interest Type"=Loan."Interest Type"::Armotized THEN BEGIN
                                Loan.CALCFIELDS(Loan."Cumm. Period Repayments");
                                ReducedBal:=Loan."Loan Amount";//-Loan."Cumm. Period Repayments";
                                   InterestAmt:=(ReducedBal*Loan."Interest Rate"/(100))/12;
                                   Amount:=-(Loan."Amortized Monthly Repayment"-InterestAmt);
                                END;
                                //end armotized
                                */



                                "Interest Amount" := InterestAmt;
                                "Period Repayment" := Loan."Period Repayments";
                                /*****ENDS HERE******/
                                "Initial Amount" := Loan."Loan Amount";
                                "Outstanding Amount" := Loan."Loan Amount" + Loan."Amount Paid" + Rec.Amount;
                                "Loan Repay" := TRUE;
                                InterestDiff := ((Loan."External Interest Rate" - Loan."Interest Rate") / (12 * 100));
                                //**LOW INTEREST RATE CALCULATION
                                IF Deductions."Loan Type" = Deductions."Loan Type"::"Low Interest Benefit" THEN BEGIN
                                    Benefits.RESET;
                                    Benefits.SETRANGE(Benefits."Low Interest Benefit", TRUE);
                                    IF Benefits.FIND('-') THEN
                                        CreateLIBenefit("Employee No", Benefits.Code, ReducedBal)
                                    ELSE
                                        ERROR('Low Interest Rate Benefit has not been defined in the Earnings Setup please');
                                END;

                            END
                            ELSE
                                ERROR('EMPLOYEE %1  HAS NOT TAKEN THIS TYPE OF LOAN -Loan Code-- %2', "Employee No", Deductions.Code);
                        END;


                    END;
                END;
                /*
             // NSSF Table
                 curNssf_Base_Amount:=0;
                IF EmpPayroll.GET("Employee No")THEN BEGIN
                 EmpPayroll.SETFILTER(EmpPayroll."Pay Period Filter",'%1',"Payroll Period");
                 EmpPayroll.CALCFIELDS(EmpPayroll."Taxable Allowance");
                 IF Deductions.GET(Code) THEN  BEGIN
                 IF Deductions."Deduction Table"='NSSF' THEN BEGIN
                 IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Gross Pay" THEN
                 curNssf_Base_Amount:=EmpPayroll."Basic Pay"+EmpPayroll."Taxable Allowance"
                 ELSE
                 curNssf_Base_Amount:=EmpPayroll."Basic Pay";
                 Amount:=-fnGetEmployeeNSSF(curNssf_Base_Amount);
                 "Employer Amount":=fnGetEmployerNSSF(curNssf_Base_Amount);
                 END;
                 END;
                 END;
                 */
                //**********END**************************************************************************

            end;
        }
        field(5; "Effective Start Date"; Date)
        {
        }
        field(6; "Effective End Date"; Date)
        {
        }
        field(7; "Payroll Period"; Date)
        {
            NotBlank = false;
            TableRelation = "Payroll Period"."Starting Date";
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;

            trigger OnValidate()
            begin

                IF PayPeriod.GET("Payroll Period") THEN
                    "Pay Period" := PayPeriod.Name;
            end;
        }
        field(8; Amount; Decimal)
        {
            DecimalPlaces = 2 : 2;

            trigger OnValidate()
            begin

                IF (Type = Type::Payment) THEN
                    IF Payments.GET(Code) THEN
                        IF Payments."Reduces Tax" THEN BEGIN
                            //Amount:=-Amount; //JKN Jan 2023
                            Amount := Amount; //JKN Jan 2023
                        END;

                IF (Type = Type::Deduction) THEN
                    IF Amount > 0 THEN
                        Amount := -Amount;


                //TESTFIELD(Closed,FALSE);
                //Added
                IF "Loan Repay" = TRUE THEN BEGIN
                    IF Loan.GET(Rec.Code, Rec."Employee No") THEN BEGIN
                        Loan.CALCFIELDS(Loan."Cumm. Period Repayments");
                        "Period Repayment" := ABS(Amount) + "Interest Amount";
                        "Initial Amount" := Loan."Loan Amount";
                        // MESSAGE('amount %1  Cul repayment %2',Amount,Loan."Cumm. Period Repayments1");
                        "Outstanding Amount" := Loan."Loan Amount" - Loan."Cumm. Period Repayments";
                    END;
                END;
            end;
        }
        field(9; Description; Text[80])
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(10; Taxable; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(11; "Tax Deductible"; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(12; Frequency; Option)
        {
            OptionMembers = Recurring,"Non-recurring";
        }
        field(13; "Pay Period"; Text[30])
        {
        }
        field(14; "G/L Account"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(15; "Basic Pay"; Decimal)
        {
        }
        field(16; "Employer Amount"; Decimal)
        {
            DecimalPlaces = 2 : 2;

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(17; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(18; "Next Period Entry"; Boolean)
        {
        }
        field(19; "Posting Group Filter"; Code[50])
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(20; "Initial Amount"; Decimal)
        {
        }
        field(21; "Outstanding Amount"; Decimal)
        {
        }
        field(22; "Loan Repay"; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(23; Closed; Boolean)
        {
            Editable = false;
        }
        field(24; "Salary Grade"; Code[10])
        {
        }
        field(25; "Tax Relief"; Boolean)
        {
        }
        field(26; "Interest Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(27; "Period Repayment"; Decimal)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(28; "Non-Cash Benefit"; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(29; Quarters; Boolean)
        {
        }
        field(30; "No. of Units"; Decimal)
        {

            trigger OnValidate()
            begin
                HRSetup.GET;
                IF Type = Type::Payment THEN BEGIN
                    IF Payments.GET(Code) THEN BEGIN
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                //IF HRSetup."Company overtime hours"<>0 THEN
                                //MESSAGE('%1---%2---%3--%4',"No. of Units",Empl."Hourly Rate",Payments."Overtime Factor",HRSetup."Company overtime hours");
                                Amount := (Empl."Hourly Rate" * "No. of Units" * Payments."Overtime Factor");///HRSetup."Company overtime hours"
                        END;

                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Based on Daily Rate" THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                //Amount:="No. of Units"* Empl."Daily Rate";

                                IF Payments."Overtime Factor" <> 0 THEN
                                    //todo  Amount := (Empl."Basic Pay" / HRSetup."Overtime Factor") * Payments."Overtime Factor" * "No. of Units";
                                    Amount := ROUND(Amount, 0.05, '>');
                            //Amount:="No. of Units"* Empl."Daily Rate" *Payments."Overtime Factor"

                        END;

                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Flat amount" THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                Amount := "No. of Units" * Payments."Flat Amount";
                        END;

                        //For KCA Part-timers
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                            Amount := "No. of Units" * Payments."Daily Rate";
                            Amount := PayrollRounding(Amount);//round
                        END;


                    END;
                END;

                //*****Deductions
                IF Type = Type::Deduction THEN BEGIN
                    IF Deductions.GET(Code) THEN BEGIN
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                Amount := -"No. of Units" * Empl."Hourly Rate"
                        END;

                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"Based on Daily Rate " THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                Amount := -"No. of Units" * Empl."Daily Rate"
                        END;

                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"Flat Amount" THEN BEGIN
                            IF Empl.GET("Employee No") THEN
                                Amount := -"No. of Units" * Deductions."Flat Amount";
                        END;

                    END;
                END;
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(31; Section; Code[10])
        {
        }
        field(33; Retirement; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(34; CFPay; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(35; BFPay; Boolean)
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(36; "Opening Balance"; Decimal)
        {

            trigger OnValidate()
            begin

                IF (Type = Type::Deduction) THEN
                    IF "Opening Balance" > 0 THEN
                        "Opening Balance" := -"Opening Balance";
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(37; DebitAcct; Code[10])
        {
        }
        field(38; CreditAcct; Code[10])
        {
        }
        field(39; Shares; Boolean)
        {
        }
        field(40; "Show on Report"; Boolean)
        {
        }
        field(41; "Earning/Deduction Type"; Option)
        {
            OptionMembers = Recurring,"Non-recurring";
        }
        field(42; "Time Sheet"; Boolean)
        {
        }
        field(43; Percentage; Decimal)
        {

            trigger OnValidate()
            begin
                //*********************Allowances Calculation rules etc***************
                IF Type = Type::Payment THEN BEGIN
                    IF Payments.GET(Code) THEN BEGIN
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"% of Basic pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Amount := Percentage / 100 * Empl."Basic Pay";
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"% of Gross pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Empl.CALCFIELDS(Empl."Total Allowances");
                                Amount := ((Percentage / 100) * (Empl."Basic Pay" + Empl."Total Allowances"));
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;
                        IF Payments."Calculation Method" = Payments."Calculation Method"::"% of Taxable income" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Empl.SETRANGE("Pay Period Filter", PayStartDate);
                                Empl.CALCFIELDS(Empl."Taxable Allowance");
                                Amount := ((Percentage / 100) * (Empl."Basic Pay" + Empl."Taxable Allowance"));
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;

                    END;
                END;

                //*********Deductions****************************************
                IF Type = Type::Deduction THEN BEGIN
                    IF Deductions.GET(Code) THEN BEGIN
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Basic Pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Amount := Percentage / 100 * Empl."Basic Pay";
                                Amount := PayrollRounding(Amount);//round
                            END;
                        END;
                        //added for Uganda requirements
                        // added by Lob vega
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Gross Pay" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                Empl.CALCFIELDS(Empl."Total Allowances");
                                Amount := ((Percentage / 100) * (Empl."Basic Pay" + Empl."Total Allowances"));
                                Amount := PayrollRounding(Amount);
                            END;
                        END;
                        //added for BM requirements
                        IF Deductions."Calculation Method" = Deductions."Calculation Method"::"% of Basic Pay+Hse Allowance" THEN BEGIN
                            IF Empl.GET("Employee No") THEN BEGIN
                                /*SalarySteps.GET(Empl."Salary Steps",SalarySteps.Level::"0",Empl."Salary Scheme Category");
                                Amount:=((Percentage/100)* (Empl."Basic Pay"+SalarySteps."House allowance"));
                                Amount:=PayrollRounding(Amount);*/
                            END;
                        END;
                        //
                        IF Type = Type::Deduction THEN
                            Amount := -Amount;

                    END;
                END;




                //**********END**************************************************************************

            end;
        }
        field(44; Sorting; Integer)
        {
        }
        field(45; Rounding; Boolean)
        {
        }
        field(46; Statutory; Boolean)
        {
        }
        field(47; StimaInvest; Boolean)
        {
        }
        field(48; InsuranceContr; Boolean)
        {
        }
        field(60; "LOAN NO."; Code[20])
        {
            //todo TableRelation = Customer."No." WHERE(test = FIELD("Employee No"));

            trigger OnValidate()
            begin
                Deductions.RESET;
                Deductions.SETRANGE(Deductions.Code, Code);
                IF Deductions.FIND('-') THEN BEGIN
                    IF Deductions."Customer Posting Group" = '' THEN
                        ERROR('Your cannot assign a Loan to this deduction Set the Posting Group First')
                END;
            end;
        }
        field(61; Permanent; Boolean)
        {
        }
        field(50000; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(50001; "Income tax"; Decimal)
        {
        }
        field(50002; "Benefit Excluded HS Levy"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Employee No", Type, "Code", "Payroll Period", "Department Code")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key2; "Employee No", Taxable, "Tax Deductible", Retirement, Statutory, StimaInvest)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key3; Type, "Code", "Posting Group Filter")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key4; "Non-Cash Benefit")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key5; Quarters)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key6; "Non-Cash Benefit", Taxable)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key7; Type, Retirement)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key8; "Department Code", "Payroll Period", "Code")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key9; "Employee No", Shares)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key10; Closed, "Code", Type, "Employee No")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key11; "Show on Report")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key12; "Employee No", "Code", "Payroll Period", "Next Period Entry")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key13; "Opening Balance")
        {
        }
        key(Key14; "Department Code", "Payroll Period", Type, "Code")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key15; Sorting)
        {
        }
    }

    fieldgroups
    {
    }

    var
        Payments: Record Earnings;
        Deductions: Record Deductions;
        Paydeduct: Decimal;
        Empl: Record "Employee Payroll";
        PayPeriod: Record "Payroll Period";
        Loan: Record "Loans transactions";
        PayStartDate: Date;
        PayPeriodText: Text[30];
        TableAmount: Decimal;
        Basic: Decimal;
        GrossPay: Decimal;
        ReducedBal: Decimal;
        InterestAmt: Decimal;
        HRSetup: Record "Human Resources Setup";
        Maxlimit: Decimal;
        Benefits: Record Earnings;
        InterestDiff: Decimal;
        AdjAmt: Decimal;
        curNssf_Base_Amount: Decimal;
        EmpPayroll: Record "Employee Payroll";

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN
            PayStartDate := PayPeriod."Starting Date";
        PayPeriodText := PayPeriod.Name;
    end;

    procedure GetBracket(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record Brackets;
    begin
        BracketTable.SETRANGE(BracketTable."Table Code", TableCode);
        IF BracketTable.FIND('-') THEN BEGIN

            REPEAT
                IF ((BasicPay >= BracketTable."Lower Limit") AND (BasicPay <= BracketTable."Upper Limit")) THEN
                    TableAmount := BracketTable.Amount;
            UNTIL BracketTable.NEXT = 0;
        END
        ELSE
            MESSAGE('The Brackets have not been defined');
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
        PaymentDeduction."Payroll Period" := PayStartDate;
        PaymentDeduction.Amount := ReducedBalance * InterestDiff;
        PaymentDeduction."Non-Cash Benefit" := TRUE;
        PaymentDeduction.Taxable := TRUE;
        //PaymentDeduction."Next Period Entry":=TRUE;
        IF allowances.GET(BenefitCode) THEN
            PaymentDeduction.Description := allowances.Description;
        PaymentDeduction.INSERT;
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
             PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '<'); *///todo
    end;

    procedure fnGetEmployeeNSSF(curBaseAmount: Decimal) NSSF: Decimal
    var
        prNSSF: Record "PR NSSF Tiers";
    begin

        prNSSF.RESET;
        prNSSF.SETCURRENTKEY(prNSSF.Tier);
        IF prNSSF.FINDFIRST THEN BEGIN
            REPEAT
                IF ((curBaseAmount >= prNSSF."Lower Limit") AND (curBaseAmount <= prNSSF."Upper Limit")) THEN
                    NSSF := prNSSF."Tier 1 Employee Deduction" + prNSSF."Tier 2 Employee Deduction";
            UNTIL prNSSF.NEXT = 0;
        END;
    end;

    procedure fnGetEmployerNSSF(curBaseAmount: Decimal) NSSF: Decimal
    var
        prNSSF: Record "PR NSSF Tiers";
    begin
        prNSSF.RESET;
        prNSSF.SETCURRENTKEY(prNSSF.Tier);
        IF prNSSF.FINDFIRST THEN BEGIN
            REPEAT
                IF ((curBaseAmount >= prNSSF."Lower Limit") AND (curBaseAmount <= prNSSF."Upper Limit")) THEN
                    NSSF := prNSSF."Tier 1 Employer Contribution" + prNSSF."Tier 2 Employer Contribution";
            UNTIL prNSSF.NEXT = 0;
        END;
    end;

    procedure GetBracketNSSFTierI(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record Brackets;
    begin
        BracketTable.SETRANGE(BracketTable."Table Code", TableCode);
        IF BracketTable.FIND('-') THEN BEGIN
            REPEAT
                IF ((BasicPay > BracketTable."Lower Limit")) THEN
                    TableAmount := (BracketTable.Percentage / 100 * BracketTable."Upper Limit");

            UNTIL BracketTable.NEXT = 0;
        END
        ELSE
            MESSAGE('The Brackets have not been defined');
    end;

    procedure GetBracketNSSFTierII(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record Brackets;
    begin
        BracketTable.SETRANGE(BracketTable."Table Code", TableCode);
        IF BracketTable.FIND('-') THEN BEGIN
            REPEAT
                IF ((BasicPay >= BracketTable."Lower Limit") AND (BasicPay <= BracketTable."Upper Limit")) THEN
                    TableAmount := (BracketTable.Percentage / 100 * (BasicPay - (BracketTable."Lower Limit" - 1)));

                IF ((BasicPay > BracketTable."Upper Limit")) THEN
                    TableAmount := BracketTable.Amount;

            UNTIL BracketTable.NEXT = 0;
        END
        ELSE
            MESSAGE('The Brackets have not been defined');
    end;
}

