report 51523226 "Mass Update Deductions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Mass Update Deductions.rdlc';

    dataset
    {
        dataitem(DataItem1;"Employee Payroll")
        {
            DataItemTableView = WHERE("HR Status"=FILTER(Normal));

            trigger OnAfterGetRecord()
            var
                DateSpecified: Date;
                PeriodDateFilterText: Text;
            begin
                Window.UPDATE(1,"First Name"+ ' '+"Last Name");
                
                Paydeduct:=DeductionRec.Percentage;
                //Insert in Assignment Matrix Table
                 IF (Action1=Action1::Add) THEN
                 BEGIN
                  AssignMatrix.INIT;
                  AssignMatrix.Type:=AssignMatrix.Type::Deduction;
                  AssignMatrix.VALIDATE(Code,DeductionRec.Code);
                  AssignMatrix."Payroll Period":=PeriodStart;
                  AssignMatrix.VALIDATE("Employee No","No.");
                  IF DeductionRec.Type=DeductionRec.Type::Recurring THEN
                  AssignMatrix."Next Period Entry":=TRUE;
                  AssignMatrix.Description:=DeductionRec.Description;
                  AssignMatrix."Effective Start Date":=DeductionRec."Start date";
                  AssignMatrix."Effective End Date":=DeductionRec."End Date";
                  AssignMatrix.Sorting:=DeductionRec.Sorting;
                  AssignMatrix.Statutory:=DeductionRec.IsStatutoryDeduction;
                  AssignMatrix.StimaInvest:=DeductionRec.StimaInvestment;
                  AssignMatrix.InsuranceContr:=DeductionRec.Insurance;
                  AssignMatrix.Rounding:=DeductionRec.Rounding;
                  AssignMatrix.Percentage:=DeductionRec.Percentage;
                  AssignMatrix."Tax Deductible":=DeductionRec."Tax deductible";
                  AssignMatrix.Retirement:=DeductionRec."Pension Scheme";
                  AssignMatrix.Shares:=DeductionRec.Shares;
                
                IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"Flat Amount" THEN
                    BEGIN
                      AssignMatrix.Amount:=-DeductionRec."Flat Amount";
                      AssignMatrix."Employer Amount":=DeductionRec."Flat Amount Employer";
                    END;
                   IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"% of Basic Pay" THEN BEGIN
                     IF Empl.GET(AssignMatrix."Employee No") THEN BEGIN
                        AssignMatrix.Amount:=Paydeduct/100 *Empl."Basic Pay";
                        AssignMatrix.Amount:=ROUND(AssignMatrix.Amount,0.01);//rsound
                        IF DeductionRec."Pension Scheme"=TRUE THEN
                           AssignMatrix.Amount:=ROUND(AssignMatrix.Amount,1);//round
                     END;
                
                   IF DeductionRec."Pension Scheme"=TRUE THEN
                     BEGIN
                       AssignMatrix.Retirement:=DeductionRec."Pension Scheme";
                       IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"% of Basic Pay" THEN
                        AssignMatrix."Employer Amount":=DeductionRec."Percentage Employer"/100*Empl."Basic Pay"
                       ELSE
                        AssignMatrix."Employer Amount":=DeductionRec."Flat Amount Employer";
                        AssignMatrix."Employer Amount":=AssignMatrix.PayrollRounding(AssignMatrix."Employer Amount");//round
                     END;
                
                
                 //  IF "Employer Amount" > DeductionRec."Maximum Amount" THEN
                 //     "Employer Amount":=DeductionRec."Maximum Amount";
                         AssignMatrix.Amount:=ROUND(AssignMatrix.Amount,0.5);//round
                
                   AssignMatrix."Employer Amount":=ROUND(AssignMatrix."Employer Amount");//round
                   END;
                
                   //added for Uganda requirements
                   // added by Lob vega
                   IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"% of Gross Pay" THEN BEGIN
                   IF Empl.GET(AssignMatrix."Employee No") THEN
                   BEGIN
                   Empl.SETRANGE("Pay Period Filter",PeriodStart);
                   Empl.CALCFIELDS(Empl."Total Allowances",Empl."HS Levy Allowance Benefit");
                   AssignMatrix.Amount:=((DeductionRec.Percentage/100)* ((Empl."Basic Pay"+Empl."Total Allowances")-Empl."HS Levy Allowance Benefit"));
                   AssignMatrix."Employer Amount":=((DeductionRec."Percentage Employer"/100)*((Empl."Basic Pay"+Empl."Total Allowances")-Empl."HS Levy Allowance Benefit"));
                   AssignMatrix.Amount:=ROUND(AssignMatrix.Amount,1,'=');
                   AssignMatrix."Employer Amount":=ROUND(AssignMatrix."Employer Amount",1,'=');
                   END;
                   END;
                   //added for BM requirements
                   IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"% of Basic Pay+Hse Allowance" THEN BEGIN
                   IF Empl.GET(AssignMatrix."Employee No") THEN
                   BEGIN
                   /*SalarySteps.GET(Empl."Salary Steps",SalarySteps.Level::"0",Empl."Salary Scheme Category");
                   Amount:=((DeductionRec.Percentage/100)* (Empl."Basic Pay"+SalarySteps."House allowance"));
                   "Employer Amount":=((DeductionRec."Percentage Employer"/100)*(Empl."Basic Pay"+SalarySteps."House allowance"));
                    Amount:=ROUND(Amount,0.01);
                   "Employer Amount":=ROUND("Employer Amount",0.01);*/
                   END;
                   END;
                   //
                    //For maximum amounts
                   IF AssignMatrix.Type=AssignMatrix.Type::Deduction THEN
                   IF DeductionRec."Maximum Amount">0 THEN BEGIN
                   IF AssignMatrix.Amount>DeductionRec."Maximum Amount" THEN BEGIN
                      AssignMatrix.Amount:=DeductionRec."Maximum Amount";
                   END;
                   END;
                
                IF AssignMatrix.Amount>0 THEN
                      AssignMatrix.Amount:=-AssignMatrix.Amount;
                
                   //*******New Addition*******************
                  IF NOT DeductionRec."Pension Scheme" THEN
                  IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"Based on Table" THEN BEGIN
                   IF Empl.GET(AssignMatrix."Employee No") THEN
                   GetBracket(DeductionRec."Deduction Table",Empl."Basic Pay");
                   AssignMatrix.Amount:=-TableAmount;
                   END;
                
                  //*******New Addition For NSSF Relief Based on Bracket Table*******************NHIF Feb 2023
                  IF DeductionRec."Pension Scheme" THEN
                  IF DeductionRec."Calculation Method"=DeductionRec."Calculation Method"::"Based on Table" THEN BEGIN
                     GrossPay:=0;
                     IF Empl.GET(AssignMatrix."Employee No") THEN BEGIN
                     PeriodDateFilterText:= GETFILTER("Pay Period Filter");
                     EVALUATE(DateSpecified,FORMAT(PeriodDateFilterText));
                
                     Empl.SETRANGE("Pay Period Filter",DateSpecified);
                     Empl.CALCFIELDS(Empl."Total Allowances");
                     GrossPay:=(Empl."Basic Pay"+Empl."Total Allowances");
                       IF DeductionRec."Deduction Table" = 'NSSF TIER1' THEN BEGIN
                       //AssignMatrix.GetBracketNSSFTierI(DeductionRec."Deduction Table",GrossPay)
                
                        BracketTable.SETRANGE(BracketTable."Table Code",DeductionRec."Deduction Table");
                        IF BracketTable.FIND('-') THEN
                        BEGIN
                            REPEAT
                            IF ((GrossPay>BracketTable."Lower Limit")) THEN
                            TableAmount:=(BracketTable.Percentage/100*BracketTable."Upper Limit");
                            UNTIL BracketTable.NEXT=0;
                        END
                
                       END ELSE IF DeductionRec."Deduction Table" = 'NSSF TIER2' THEN BEGIN
                       //AssignMatrix.GetBracketNSSFTierII(DeductionRec."Deduction Table",GrossPay);
                       BracketTable.SETRANGE(BracketTable."Table Code",DeductionRec."Deduction Table");
                        IF BracketTable.FIND('-') THEN
                        BEGIN
                            REPEAT
                            IF ((GrossPay>=BracketTable."Lower Limit") AND (GrossPay<=BracketTable."Upper Limit")) THEN
                              TableAmount:=(BracketTable.Percentage/100*(GrossPay-(BracketTable."Lower Limit"-1)));
                
                            IF ((GrossPay>BracketTable."Upper Limit")) THEN
                              TableAmount:=BracketTable.Amount;
                
                            UNTIL BracketTable.NEXT=0;
                        END
                       END;
                       TableAmount:=PayrollRounding(TableAmount);
                
                     AssignMatrix.Amount:=TableAmount*-1;
                     AssignMatrix."Employer Amount":=TableAmount;
                     END;
                  END;
                  //*******Upto here
                
                  IF Empl.GET(AssignMatrix."Employee No") THEN
                  BEGIN
                   IF Empl."Posting Group"='' THEN
                   ERROR('You must assign %1  %2 a posting group before assigning Deduction or a deduction')
                   ELSE
                  AssignMatrix."Posting Group Filter":=Empl."Posting Group";
                  END;
                
                  IF NOT AssignMatrix.GET("No.",AssignMatrix.Type::Payment,DeductionRec.Code,PeriodStart) THEN
                 AssignMatrix.INSERT;
                 END;

            end;

            trigger OnPreDataItem()
            begin
                EVALUATE(PeriodStart,GETFILTER("Pay Period Filter"));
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
        MESSAGE('Process Complete!');
    end;

    trigger OnPreReport()
    begin

        Window.OPEN('Inserting transactions for #1##########');

        IF Action1=Action1::Edit THEN
        Window.OPEN('Editing transactions for #1##########');

        IF Action1=Action1::Delete THEN
        Window.OPEN('Deleting transactions for #1##########');
    end;

    var
        Earning: Record Earnings;
        Action1: Option Add,Edit,Delete;
        Source1: Option payment,deduction,saving;
        DeductionRec: Record Deductions;
        Empl: Record "Employee Payroll";
        Payperiod: Record "Payroll Period";
        PeriodStart: Date;
        Window: Dialog;
        Payments: Record Earnings;
        TableAmount: Decimal;
        BracketTable: Record Brackets;
        AssignMatrix: Record "Assignment Matrix";
        Paydeduct: Decimal;
        GrossPay: Decimal;

    procedure UsePayment(var payment: Record Deductions;var "Action": Option Add,Edit,Delete;var Source: Option Payments,Deductions,Savings)
    begin
         DeductionRec:=payment;
         Action1:=Action;
         Source1:=Source;
    end;

    procedure SetDeduction(var Deductions: Record Deductions;var Action2: Option Add,Edit,Delete)
    begin
    end;

    procedure GetPayPeriod()
    begin
         Payperiod.RESET;
         Payperiod.SETRANGE(Payperiod."Close Pay",FALSE);
         IF Payperiod.FIND('-') THEN
         PeriodStart:=Payperiod."Starting Date";
    end;

    procedure GetBracket(var TableCode: Code[10];var BasicPay: Decimal)
    var
        BracketTable: Record Brackets;
    begin
        BracketTable.RESET;
        BracketTable.SETRANGE(BracketTable."Table Code",TableCode);
        IF BracketTable.FIND('-') THEN BEGIN
        REPEAT
        IF ((BasicPay>=BracketTable."Lower Limit") AND (BasicPay<=BracketTable."Upper Limit")) THEN
        TableAmount:=BracketTable.Amount;
        UNTIL BracketTable.NEXT=0;
        END
        ELSE
        MESSAGE('The Brackets have not been defined');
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

