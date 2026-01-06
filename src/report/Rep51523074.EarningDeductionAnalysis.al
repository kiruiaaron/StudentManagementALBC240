

report 51523074 "Earning/Deduction Analysis"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/EarningDeduction Analysis.rdlc';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = SORTING(Code, "Global Dimension No.")
                                ORDER(Ascending)
                                WHERE("Global Dimension No." = CONST(3));
            column(CompanyName_; COMPANYNAME)
            {
            }
            column(Period_; UPPERCASE(FORMAT(DateSpecified, 0, '<month text> <year4>')))
            {
            }
            column(Desc_; UPPERCASE(Description) + ' ' + 'ANALYSIS FOR' + ' ' + UPPERCASE(FORMAT(DateSpecified, 0, '<month text> <year4>')))
            {
            }
            column(Date_; FORMAT(TODAY, 0, 4))
            {
            }
            column(DCode_; "Dimension Value".Code)
            {
            }
            column(DimName_; "Dimension Value".Name)
            {
            }
            dataitem("Assignment Matrix"; "Assignment Matrix")
            {
                DataItemLink = "Department Code" = FIELD(Code);
                RequestFilterFields = "Payroll Period", Type, "Code";
                column(EmpNo_; "Assignment Matrix"."Employee No")
                {
                }
                column(EmpName_; EmployeeName)
                {
                }
                column(Amnt_; ABS("Assignment Matrix".Amount))
                {
                }
                column(Code_; "Assignment Matrix"."Department Code")
                {
                }
                column(EmployeeType_; EmployeeType)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF EmpRec.GET("Assignment Matrix"."Employee No") THEN BEGIN
                        IF NOT Both THEN BEGIN //JK
                            IF ContractPayroll = TRUE THEN BEGIN
                                IF EmpRec.Permanent = TRUE THEN
                                    CurrReport.SKIP;

                            END;
                            IF PermanentPayroll = TRUE THEN BEGIN
                                IF EmpRec.Permanent = FALSE THEN
                                    CurrReport.SKIP;
                            END;
                        END;
                        EmployeeType := EmpRec.Permanent;

                        EmployeeName := EmpRec."First Name" + ' ' + EmpRec."Middle Name" + ' ' + EmpRec."Last Name";
                        Subtotal := Subtotal + ABS("Assignment Matrix".Amount);
                        Total := Total + ABS("Assignment Matrix".Amount);
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    //EmpRecNew.RESET;
                    PermanentPayroll := FALSE;
                    ContractPayroll := FALSE;

                    IF UserSetup.GET(USERID) THEN BEGIN
                        //TODO PermanentPayroll := UserSetup."Permanent Payroll";
                        //TODO ContractPayroll := UserSetup."Contract Payroll";
                    END ELSE
                        ERROR('Invalid Login for Payroll');
                    IF (PermanentPayroll = FALSE) AND (ContractPayroll = FALSE) THEN
                        ERROR('You Are NOT Allowed to Access the Payroll');
                    IF (PermanentPayroll = TRUE) AND (ContractPayroll = TRUE) THEN BEGIN
                        Both := TRUE;
                    END ELSE BEGIN
                    END;
                end;
            }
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
        Type := "Assignment Matrix".GETFILTER("Assignment Matrix".Type);
        AssMatrixCode := "Assignment Matrix".GETFILTER("Assignment Matrix".Code);
        PayrollDate := "Assignment Matrix".GETFILTER("Assignment Matrix"."Payroll Period");
        EVALUATE(DateSpecified, FORMAT(PayrollDate));
        AssMatrix.SETRANGE(AssMatrix.Code, AssMatrixCode);
        IF AssMatrix.FIND('-') THEN BEGIN
            IF Deduct.GET(AssMatrix.Code) THEN
                Description := Deduct.Description;
            //Description:=AssMatrix.Description; changed on Sep 23rd 22 to enable Barclays to change to Absa, NIC&CBA to change to NCBA
        END;
    end;

    var
        Description: Text[60];
        DateSpecified: Date;
        PayPeriodText: Text[30];
        BeginDate: Date;
        PayPeriod: Record "Payroll Period";
        EmpRec: Record "Employee Payroll";
        EmployeeName: Text[60];
        Subtotal: Decimal;
        Total: Decimal;
        AssMatrixCode: Code[10];
        Type: Text[30];
        AssMatrix: Record "Assignment Matrix";
        PayrollDate: Text[30];
        DimDesc: Record "Dimension Value";
        Dept: Text[100];
        UserSetup: Record "User Setup";
        UserRoles: Record "Permission Set";
        PermanentPayroll: Boolean;
        ContractPayroll: Boolean;
        Both: Boolean;
        EmployeeType: Boolean;
        Deduct: Record Deductions;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN
            PayPeriodText := PayPeriod.Name;
        BeginDate := PayPeriod."Starting Date";
    end;
}

