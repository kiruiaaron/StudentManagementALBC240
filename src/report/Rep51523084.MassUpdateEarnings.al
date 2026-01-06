
report 51523084 "Mass Update Earnings"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Mass Update Earnings.rdlc';

    dataset
    {
        dataitem("Employee Payroll"; "Employee Payroll")
        {
            DataItemTableView = WHERE(Status = FILTER(Active));
            dataitem(DataItem2; "Assignment Matrix")
            {
                DataItemLink = "Employee No" = FIELD("No.");

                trigger OnAfterGetRecord()
                begin
                    /*IF NOT "Assignment Matrix".GET("Employee Payroll"."No.","Assignment Matrix".Type::Payment,Earning.Code,
                    PeriodStart,"Employee Payroll"."Department Code") THEN
                    CurrReport.SKIP;
                    
                     IF ((Action1=Action1::Edit) AND (Source1=Source1::payment)) THEN
                     BEGIN
                     SETRANGE("Assignment Matrix".Type,"Assignment Matrix".Type::Payment);
                     SETRANGE("Assignment Matrix".Code,Earning.Code);
                     SETRANGE("Assignment Matrix"."Payroll Period",PeriodStart);
                     "Assignment Matrix"."Employee No":="Employee Payroll"."No.";
                     "Assignment Matrix".Type:="Assignment Matrix".Type::Payment;
                     "Assignment Matrix".VALIDATE(Code,Earning.Code);
                     "Assignment Matrix".Frequency:=Earning."Pay Type";
                     "Assignment Matrix".Description:=Earning.Description;
                     IF Earning.GET(Earning.Code) THEN
                     IF Earning."Earning Type"=Earning."Earning Type"::"Tax Relief" THEN
                     "Assignment Matrix"."Tax Relief":=TRUE;
                     "Assignment Matrix"."Effective Start Date":=Earning."Start Date";
                     "Assignment Matrix"."Effective End Date":=Earning."End Date";
                     "Assignment Matrix"."Payroll Period":=PeriodStart;
                    // calculate the amount before recording it based on percentage or Flat amount
                     IF Earning."Calculation Method"=Earning."Calculation Method"::"Flat amount" THEN
                     "Assignment Matrix".Amount:=Earning."Flat Amount";
                     IF Earning."Calculation Method"=Earning."Calculation Method"::"% of Basic pay" THEN
                     "Assignment Matrix".Amount:=Earning.Percentage/100*"Employee Payroll"."Basic Pay";
                    
                       //*******New Addition For NHIF Relief Based on Bracket Table*******************NHIF Jan 2023
                          IF Earning."Calculation Method"=Earning."Calculation Method"::"Based on Table" THEN BEGIN
                            //GetBracket(Earning."Payment Table","Employee Payroll"."Basic Pay");
                              BracketTable.RESET;
                              BracketTable.SETRANGE(BracketTable."Table Code",Earning."Payment Table");
                              IF BracketTable.FIND('-') THEN BEGIN
                              REPEAT
                                IF (("Employee Payroll"."Basic Pay">=BracketTable."Lower Limit") AND ("Employee Payroll"."Basic Pay"<=BracketTable."Upper Limit")) THEN
                                TableAmount:=BracketTable.Amount;
                              UNTIL BracketTable.NEXT=0;
                    
                            IF Earning.Percentage > 0 THEN
                            "Assignment Matrix".Amount:=TableAmount*Earning.Percentage/100
                            ELSE
                            "Assignment Matrix".Amount:=TableAmount;
                          END;
                          END;
                        //*******Upto here
                    
                     "Assignment Matrix".Taxable:=Earning.Taxable;
                     "Assignment Matrix".Frequency:=Earning."Calculation Method";
                     "Assignment Matrix"."G/L Account":=Earning."G/L Account";
                     IF Empl.GET("Employee No") THEN
                     BEGIN
                      IF Empl."Posting Group"='' THEN
                      ERROR('You must assign %1  %2 a posting group before assigning Earning or a deduction')
                      ELSE
                     "Assignment Matrix"."Posting Group Filter":=Empl."Posting Group";
                     END;
                     IF Earning."Pay Type"=Earning."Pay Type"::Recurring THEN
                    "Assignment Matrix"."Next Period Entry":=TRUE;
                     "Assignment Matrix".MODIFY;
                     END;
                    
                     IF Action1=Action1::Delete THEN
                     BEGIN
                      SETRANGE("Assignment Matrix".Type,"Assignment Matrix".Type::Payment);
                      "Assignment Matrix".SETRANGE("Assignment Matrix".Code,Earning.Code);
                      "Assignment Matrix".DELETEALL;
                     END;
                     */

                end;

                trigger OnPreDataItem()
                begin
                    /*
                     IF (Action1=Action1::Add) THEN
                     BEGIN
                      "Assignment Matrix".INIT;
                      "Assignment Matrix".Type:="Assignment Matrix".Type::Payment;
                      "Assignment Matrix".VALIDATE(Code,Earning.Code);
                      "Assignment Matrix"."Payroll Period":=PeriodStart;
                      "Assignment Matrix"."Employee No":="Employee Payroll"."No.";
                      "Assignment Matrix".Frequency:=Earning."Pay Type";
                      IF Earning."Pay Type"=Earning."Pay Type"::Recurring THEN
                      "Assignment Matrix"."Next Period Entry":=TRUE;
                      "Assignment Matrix".Description:=Earning.Description;
                      IF Earning.GET(Earning.Code) THEN
                      IF Earning."Earning Type"=Earning."Earning Type"::"Tax Relief" THEN
                      "Assignment Matrix"."Effective Start Date":=Earning."Start Date";
                      "Assignment Matrix"."Effective End Date":=Earning."End Date";
                     // calculate the amount before recording it based on percentage or Flat amount
                      IF Earning."Calculation Method"=Earning."Calculation Method"::"Flat amount" THEN
                     "Assignment Matrix".Amount:=Earning."Flat Amount";
                      IF Earning."Calculation Method"=Earning."Calculation Method"::"% of Basic pay" THEN
                      "Assignment Matrix".Amount:=Earning.Percentage/100*"Employee Payroll"."Basic Pay";
                    
                       //*******New Addition For NHIF Relief Based on Bracket Table*******************NHIF Jan 2023
                          IF Earning."Calculation Method"=Earning."Calculation Method"::"Based on Table" THEN BEGIN
                            //GetBracket(Earning."Payment Table","Employee Payroll"."Basic Pay");
                              BracketTable.RESET;
                              BracketTable.SETRANGE(BracketTable."Table Code",Earning."Payment Table");
                              IF BracketTable.FIND('-') THEN BEGIN
                              REPEAT
                                IF (("Employee Payroll"."Basic Pay">=BracketTable."Lower Limit") AND ("Employee Payroll"."Basic Pay"<=BracketTable."Upper Limit")) THEN
                                TableAmount:=BracketTable.Amount;
                              UNTIL BracketTable.NEXT=0;
                    
                            IF Earning.Percentage > 0 THEN
                            "Assignment Matrix".Amount:=TableAmount*Earning.Percentage/100
                            ELSE
                            "Assignment Matrix".Amount:=TableAmount;
                          END;
                          END;
                        //*******Upto here
                    
                      "Assignment Matrix".Taxable:=Earning.Taxable;
                      "Assignment Matrix".Frequency:=Earning."Calculation Method";
                      "Assignment Matrix"."G/L Account":=Earning."G/L Account";
                       IF Earning."Reduces Tax" THEN
                       "Assignment Matrix"."Tax Deductible":=TRUE;
                      IF Earning."Non-Cash Benefit" THEN
                      "Assignment Matrix"."Non-Cash Benefit":=TRUE;
                      IF Earning.Quarters THEN
                      "Assignment Matrix".Quarters:=TRUE;
                      IF Empl.GET("Employee No") THEN
                      BEGIN
                       IF Empl."Posting Group"='' THEN
                       ERROR('You must assign %1  %2 a posting group before assigning Earning or a deduction')
                       ELSE
                      "Assignment Matrix"."Posting Group Filter":=Empl."Posting Group";
                      END;
                    
                      IF NOT "Assignment Matrix".GET("Employee Payroll"."No.","Assignment Matrix".Type::Payment,Earning.Code,PeriodStart) THEN
                     "Assignment Matrix".INSERT;
                     END;
                     */

                end;
            }

            trigger OnAfterGetRecord()
            begin
                Window.UPDATE(1, "Employee Payroll"."First Name" + ' ' + "Employee Payroll"."Last Name");

                //Insert in Assignment Matrix Table
                IF (Action1 = Action1::Add) THEN BEGIN
                    AssignMatrix.INIT;
                    AssignMatrix.Type := AssignMatrix.Type::Payment;
                    AssignMatrix.VALIDATE(Code, Earning.Code);
                    AssignMatrix."Payroll Period" := PeriodStart;
                    AssignMatrix.VALIDATE("Employee No", "Employee Payroll"."No.");
                    AssignMatrix.Frequency := Earning."Pay Type";
                    IF Earning."Pay Type" = Earning."Pay Type"::Recurring THEN
                        AssignMatrix."Next Period Entry" := TRUE;
                    AssignMatrix.Description := Earning.Description;
                    IF Earning.GET(Earning.Code) THEN
                        IF Earning."Earning Type" = Earning."Earning Type"::"Tax Relief" THEN
                            AssignMatrix."Effective Start Date" := Earning."Start Date";
                    AssignMatrix."Effective End Date" := Earning."End Date";
                    // calculate the amount before recording it based on percentage or Flat amount
                    IF Earning."Calculation Method" = Earning."Calculation Method"::"Flat amount" THEN
                        AssignMatrix.Amount := Earning."Flat Amount";
                    IF Earning."Calculation Method" = Earning."Calculation Method"::"% of Basic pay" THEN
                        AssignMatrix.Amount := Earning.Percentage / 100 * "Employee Payroll"."Basic Pay";

                    //*******New Addition For NHIF Relief Based on Bracket Table*******************NHIF Jan 2023
                    IF Earning."Calculation Method" = Earning."Calculation Method"::"Based on Table" THEN BEGIN
                        //GetBracket(Earning."Payment Table","Employee Payroll"."Basic Pay");
                        BracketTable.RESET;
                        BracketTable.SETRANGE(BracketTable."Table Code", Earning."Payment Table");
                        IF BracketTable.FIND('-') THEN BEGIN
                            REPEAT
                                IF (("Employee Payroll"."Basic Pay" >= BracketTable."Lower Limit") AND ("Employee Payroll"."Basic Pay" <= BracketTable."Upper Limit")) THEN
                                    TableAmount := BracketTable.Amount;
                            UNTIL BracketTable.NEXT = 0;

                            IF Earning.Percentage > 0 THEN
                                AssignMatrix.Amount := TableAmount * Earning.Percentage / 100
                            ELSE
                                AssignMatrix.Amount := TableAmount;
                        END;
                    END;
                    //*******Upto here

                    AssignMatrix.Taxable := Earning.Taxable;
                    AssignMatrix.Frequency := Earning."Calculation Method";
                    AssignMatrix."G/L Account" := Earning."G/L Account";
                    IF Earning."Reduces Tax" THEN
                        AssignMatrix."Tax Deductible" := TRUE;
                    IF Earning."Non-Cash Benefit" THEN
                        AssignMatrix."Non-Cash Benefit" := TRUE;
                    IF Earning.Quarters THEN
                        AssignMatrix.Quarters := TRUE;
                    IF Empl.GET(AssignMatrix."Employee No") THEN BEGIN
                        IF Empl."Posting Group" = '' THEN
                            ERROR('You must assign %1  %2 a posting group before assigning Earning or a deduction')
                        ELSE
                            AssignMatrix."Posting Group Filter" := Empl."Posting Group";
                    END;

                    IF NOT AssignMatrix.GET("Employee Payroll"."No.", AssignMatrix.Type::Payment, Earning.Code, PeriodStart) THEN
                        AssignMatrix.INSERT;
                END;
            end;

            trigger OnPreDataItem()
            begin
                EVALUATE(PeriodStart, "Employee Payroll".GETFILTER("Employee Payroll"."Pay Period Filter"));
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

        IF Action1 = Action1::Edit THEN
            Window.OPEN('Editing transactions for #1##########');

        IF Action1 = Action1::Delete THEN
            Window.OPEN('Deleting transactions for #1##########');
    end;

    var
        Earning: Record Earnings;
        Action1: Option Add,Edit,Delete;
        Source1: Option payment,deduction,saving;
        Deduction: Record Deductions;
        Empl: Record "Employee Payroll";
        Payperiod: Record "Payroll Period";
        PeriodStart: Date;
        Window: Dialog;
        Payments: Record Earnings;
        TableAmount: Decimal;
        BracketTable: Record Brackets;
        AssignMatrix: Record "Assignment Matrix";

    procedure UsePayment(var payment: Record Earnings; var "Action": Option Add,Edit,Delete; var Source: Option Payments,Deductions,Savings)
    begin
        Earning := payment;
        Action1 := Action;
        Source1 := Source;
    end;

    procedure SetDeduction(var Deductions: Record Deductions; var Action2: Option Add,Edit,Delete)
    begin
    end;

    procedure GetPayPeriod()
    begin
        Payperiod.RESET;
        Payperiod.SETRANGE(Payperiod."Close Pay", FALSE);
        IF Payperiod.FIND('-') THEN
            PeriodStart := Payperiod."Starting Date";
    end;

    procedure GetBracket(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record Brackets;
    begin
        BracketTable.RESET;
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
}

