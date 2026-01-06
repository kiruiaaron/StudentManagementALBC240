
page 51523230 "Employee SalaryCard- Archived"
{
    // `

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    PromotedActionCategories = '';
    SourceTable = "Employee Payroll";
    SourceTableView = WHERE(Status = FILTER(Inactive));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Account Group"; Rec."Account Group")
                {
                }
                field("Payslip Message"; Rec."Payslip Message")
                {
                }
                field("Residential Status"; Rec."Residential Status")
                {
                }
                field("Type of Employee"; Rec."Type of Employee")
                {
                }
                field("Account Type"; Rec."Account Type")
                {
                }
                field("Home Ownership Status"; Rec."Home Ownership Status")
                {
                }
                field(Permanent; Rec.Permanent)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("KCA Primary Employer"; Rec."KCA Primary Employer")
                {
                }
                field("KCA Secondary Employer"; Rec."KCA Secondary Employer")
                {
                }
                field("HR Status"; Rec."HR Status")
                {
                }
                field("House Rent"; Rec."House Rent")
                {
                }
                field("Low Interest Benefits"; Rec."Low Interest Benefits")
                {
                }
                field(Pensionable; Rec.Pensionable)
                {
                }
                field("Type of Housing"; REC."Type of Housing")
                {
                }
            }
            group(Posting)
            {
                field("Posting Group"; Rec."Posting Group")
                {
                }
                field("Debtor Code"; Rec."Debtor Code")
                {
                }
            }
            group("Joined Mid Month")
            {
                field("Actual Basic Salary"; Rec."Actual Basic Salary")
                {
                }
                field("Days Worked"; Rec."Days Worked")
                {
                }
            }
            group("Pay Information")
            {
                field("Salary Scheme Category"; Rec."Salary Scheme Category")
                {
                }
                field("Salary Steps"; Rec."Salary Steps")
                {
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                }
                field("Pays tax?"; Rec."Pays tax?")
                {
                }
                field("Deduct Relief"; Rec."Deduct Relief")
                {
                }
                field("Tax Relief Amount"; Rec."Tax Relief Amount")
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                }
                field("Bank Account Number"; Rec."Bank Account Number")
                {
                }
                field("Employee's Bank"; Rec."Employee's Bank")
                {
                }
                field("Bank Branch"; Rec."Bank Branch")
                {
                }
                field("Paying Bank Code"; Rec."Paying Bank Code")
                {
                }
                field("Hourly Rate"; Rec."Hourly Rate")
                {
                }
                field("Daily Rate"; Rec."Daily Rate")
                {
                }
                field("Cumm. Basic Pay"; Rec."Cumm. Basic Pay")
                {
                }
                field("Taxable Allowance"; Rec."Taxable Allowance")
                {
                }
                field("Total Allowances"; Rec."Total Allowances")
                {
                }
                field("Total Deductions"; Rec."Total Deductions")
                {
                }
                field("Tax Deductible Amount"; Rec."Tax Deductible Amount")
                {
                }
                field("Cumm. PAYE"; Rec."Cumm. PAYE")
                {
                }
                field("Cumm. Net Pay"; Rec."Cumm. Net Pay")
                {
                }
                field("Benefits-Non Cash"; REC."Benefits-Non Cash")
                {
                }
                field("Total Donor Amount"; Rec."Total Donor Amount")
                {
                }
                field("Taxable Amount"; Rec."Taxable Amount")
                {
                }
                field("P.I.N"; Rec."P.I.N")
                {
                }
                field("N.H.I.F No"; Rec."N.H.I.F No")
                {
                }
                field("Social Security No."; Rec."Social Security No.")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Earnings ")
            {
                Caption = 'Earnings ';
                Image = Payables;
                // separator()
                // {
                // }
                action("Assign Earnings")
                {
                    Caption = 'Assign Earnings';
                    Image = Payment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Payment),
                                  Closed = CONST(false);
                }
                action(List)
                {
                    Caption = 'List';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Payment & Deductions";
                }
                // separator()
                // {
                // }
                action("Display Recurring Earnings List")
                {
                    Caption = 'Display Recurring Earnings List';
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Payment),
                                  Frequency = CONST(Recurring),
                                  Closed = CONST(false);
                }
                action("Display Non-recurring Earnings List")
                {
                    Caption = 'Display Non-recurring Earnings List';
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Payment),
                                  Frequency = CONST("Non-recurring"),
                                  Closed = CONST(false);
                }
                // separator()
                // {
                // }
                action("Pensionable Pay Items")
                {
                    Caption = 'Pensionable Pay Items';
                    Image = Payment;
                    Promoted = true;
                    PromotedCategory = Process;
                    //   RunObject = Page 66031; RunPageLink = Field6=FIELD("No.");//todo
                }
                // separator()
                // {
                // }
            }
            group(Deductions)
            {
                Caption = 'Deductions';
                action("Assign Deductions")
                {
                    Caption = 'Assign Deductions';
                    Image = Allocate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Deduction),
                                  Closed = CONST(false);
                }
                action("Deductions List")
                {
                    Caption = 'Deductions List';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page Deductions;
                }
                // separator()
                // {
                // }
                action("Display Recurring  Deductions  List")
                {
                    Caption = 'Display Recurring  Deductions  List';
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Deduction),
                                  Frequency = CONST(Recurring),
                                  Closed = CONST(false);
                }
                action("Display Non-Recurring Deduction List")
                {
                    Caption = 'Display Non-Recurring Deduction List';
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Deduction),
                                  Frequency = CONST("Non-recurring"),
                                  Closed = CONST(false);
                }
                // separator()
                // {
                // }
            }
            group(Loans)
            {
                Caption = 'Loans';
                action("Assign Loan to an Employee")
                {
                    Caption = 'Assign Loan to an Employee';
                    Image = Loaners;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Loan transaction";
                    RunPageLink = Employee = FIELD("No.");
                }
                action("Loan  List")
                {
                    Caption = 'Loan  List';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page Deductions;
                    RunPageLink = Loan = CONST(true);
                }
                // separator()
                // {
                // }
            }
            group("E&mployee")
            {
                Caption = 'E&mployee';
                action(Earnings)
                {
                    Caption = 'Earnings';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Type = CONST(Payment),
                                  Closed = CONST(false);
                }
                /*  action(Deductions)
                 {
                     Caption = 'Deductions';
                     Image = List;
                     Promoted = true;
                     PromotedCategory = "Report";
                     RunObject = Page  "Payment & Deductions";
                                     RunPageLink = "Employee No"=FIELD("No."),
                                   Type=CONST(Deduction),
                                   Closed=CONST(false);
                 } *///todo
                     // separator()
                     // {
                     // }
                action("Earnings and Deductions")
                {
                    Caption = 'Earnings and Deductions';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Page "Payment & Deductions";
                    RunPageLink = "Employee No" = FIELD("No."),
                                  Closed = CONST(false);
                }
                action("View Salary History")
                {
                    Caption = 'View Salary History';
                    Image = History;
                    Promoted = true;
                    PromotedCategory = "Report";
                    /* RunObject = Page 39004026;
                                    RunPageLink = Field1=FIELD("No."); *///todo
                }
            }
        }
        area(reporting)
        {
            action(Payslip)
            {
                Caption = 'Payslip';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    PayPeriod.RESET;
                    PayPeriod.SETRANGE(PayPeriod.Closed, FALSE);
                    IF PayPeriod.FIND('-') THEN
                        CurrentMonth := PayPeriod."Starting Date";
                    Employee.SETRANGE("No.", Rec."No.");
                    Employee.SETRANGE(Employee."Pay Period Filter", CurrentMonth);

                    REPORT.RUN(66101, TRUE, FALSE, Employee);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        //    SETRANGE(Status,Status::Active);

        IF REC."KCA Primary Employer" = FALSE THEN BEGIN
            IF REC."KCA Secondary Employer" = FALSE THEN
                MESSAGE('Ensure you have specified if KCA is your Primary or Secondary employer');
        END;
    end;

    trigger OnOpenPage()
    begin

        /*empay.RESET;
        empay.SETFILTER(empay."Posting Group",'<>parttime staff');
        empay.FINDFIRST;
        REPEAT
        empay."KCA Primary Employer":=TRUE;
        empay.MODIFY;
        UNTIL empay.NEXT=0;
        */
        /*
        //clean up data
        empay.RESET;
        empay.FINDFIRST;
        REPEAT
        IF empay."KCA Primary Employer"=TRUE THEN
           IF empay."KCA Secondary Employer" = TRUE THEN
            IF empay."Posting Group"<>'PARTTIME STAFF' THEN
             BEGIN
               empay."KCA Primary Employer":=TRUE;
               empay."KCA Secondary Employer":=FALSE;
              empay.MODIFY;
             END
            ELSE
             BEGIN
               empay."KCA Primary Employer":=FALSE;
               empay."KCA Secondary Employer":=TRUE;
               empay.MODIFY;
             END
        UNTIL empay.NEXT=0;
        */


        //  RESET;
        PermanentPayroll := FALSE;
        ContractPayroll := FALSE;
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
          ERROR('Invalid Login for Payroll');
        IF  (PermanentPayroll=FALSE) AND (ContractPayroll=FALSE) AND(USERID<>'developer') THEN
               ERROR('You Are NOT Allowed to Access the Payroll');
        IF (PermanentPayroll=TRUE) AND (ContractPayroll=TRUE) THEN BEGIN
               Both:=TRUE;
        END ELSE*/
        BEGIN
            IF PermanentPayroll = TRUE THEN
                REC.SETRANGE(Permanent, TRUE);
            IF ContractPayroll = TRUE THEN
                REC.SETRANGE(Permanent, FALSE);
        END;

    end;

    var
        SalaryStep: Record "Salary Steps";
        PayPeriod: Record "Payroll Period";
        CurrentMonth: Date;
        AssMatrix: Record "Assignment Matrix";
        Earn: Record Earnings;
        Netpay: Decimal;
        EmployeeLegderEntry: RecordID;
        Employee: Record "Employee Payroll";
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        empay: Record "Employee Payroll";
}

