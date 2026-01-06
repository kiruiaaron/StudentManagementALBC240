

report 51523131 "Leave Earned To Date"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Leave Earned To Date.rdlc';

    dataset
    {
        dataitem("HR Employee"; "HR Employee")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Contract Type";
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
            column(HR_Employee_C__Last_Name_; "Last Name")
            {
            }
            column(HR_Employee_C__First_Name_; "First Name")
            {
            }
            column(HR_Employee_C__No__; "No.")
            {
            }
            column(Standard_Leave_Balance_ReportCaption; Standard_Leave_Balance_ReportCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(NamesCaption; NamesCaptionLbl)
            {
            }
            column(HR_Employee_C__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(Employee_Leaves__Leave_Code_Caption; "Employee Leaves".FIELDCAPTION("Leave Code"))
            {
            }
            column(Employee_Leaves__Acrued_Days_Caption; "Employee Leaves".FIELDCAPTION("Acrued Days"))
            {
            }
            column(Employee_Leaves__Maturity_Date_Caption; "Employee Leaves".FIELDCAPTION("Maturity Date"))
            {
            }
            column(Employee_Leaves_BalanceCaption; "Employee Leaves".FIELDCAPTION(Balance))
            {
            }
            dataitem("Employee Leaves"; "Employee Leaves")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                column(Employee_Leaves_Employee_No; "Employee No")
                {
                }
                column(Employee_Leaves__Leave_Code_; "Leave Code")
                {
                }
                column(Employee_Leaves__Acrued_Days_; "Earned To Date")
                {
                }
                column(Employee_Leaves_Balance; Balance)
                {
                }
                column(Employee_Leaves__Maturity_Date_; "Maturity Date")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                CLEAR(EarnedDaysPerMonth);

                FindMaturityDate;
                //"Maturity Date":=MaturityDate;
                //"Fiscal Start Date":=FiscalStart;'
                IF ContractType.GET("HR Employee"."Contract Type") THEN
                    EarnedDaysPerMonth := ContractType."Entitled Leave Days Per Month";

                EmployeeLeaves.RESET;
                EmployeeLeaves.SETRANGE("Employee No", "HR Employee"."No.");
                EmployeeLeaves.SETRANGE("Leave Code", LeaveType);
                EmployeeLeaves.SETRANGE("Maturity Date", MaturityDate);
                IF EmployeeLeaves.FIND('-') THEN BEGIN

                    LeaveEarnedToDate.INIT;
                    LeaveEarnedToDate."Start Date" := StartDate;
                    LeaveEarnedToDate."Employee No." := "HR Employee"."No.";
                    LeaveEarnedToDate."Leave Type" := LeaveType;
                    LeaveEarnedToDate."Days Earned" := EarnedDaysPerMonth;
                    LeaveEarnedToDate."Date Earned" := TODAY;
                    LeaveEarnedToDate."Maturity Date" := MaturityDate;
                    LeaveEarnedToDate."Processed By" := USERID;
                    IF NOT LeaveEarnedToDate.GET(LeaveEarnedToDate."Start Date", LeaveEarnedToDate."Employee No.", LeaveEarnedToDate."Leave Type") THEN BEGIN
                        LeaveEarnedToDate.INSERT;

                        EmployeeLeaves."Earned To Date" := EmployeeLeaves."Earned To Date" + EarnedDaysPerMonth;
                        EmployeeLeaves.VALIDATE("Earned To Date");
                        EmployeeLeaves.MODIFY;
                        //MESSAGE(FORMAT(EmployeeLeaves."Earned To Date"));
                    END;
                END;
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("No.");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(LeaveType; LeaveType)
                {
                    Caption = 'Leave Type';
                    TableRelation = "Leave Types" WHERE("Annual Leave" = FILTER(true));
                }
                field(StartDate; StartDate)
                {
                    Caption = 'StartDate';
                    TableRelation = "Payroll Period"."Starting Date";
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

    trigger OnPostReport()
    begin
        MESSAGE('Process Complete!');
    end;

    trigger OnPreReport()
    begin

        IF CONFIRM('Are you sure you want to assigned earned leave days?') = FALSE THEN
            ERROR('The process will terminate');

        IF LeaveType = '' THEN
            ERROR('Please select the Leave Type');

        IF StartDate = 0D THEN
            ERROR('Please select the period')
        ELSE BEGIN
            //IF  DMY2DATE(StartDate,3)<>DMY2DATE(TODAY,3) THEN
            // ERROR('The start date must be within current Year %1',DMY2DATE(TODAY,3));
        END;
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Standard_Leave_Balance_ReportCaptionLbl: Label 'Standard Leave Balance Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NamesCaptionLbl: Label 'Names';
        LeaveEarnedToDate: Record "Leave Earned To Date";
        EmployeeLeaves: Record "Employee Leaves";
        LeaveType: Code[20];
        MaturityDate: Date;
        FiscalStart: Date;
        StartDate: Date;
        ContractType: Record "Contract Types";
        EarnedDaysPerMonth: Decimal;

    local procedure FindMaturityDate()
    var
        AccPeriod: Record 50;
    begin
        MaturityDate := CALCDATE('CY', StartDate)
        /*
        AccPeriod.RESET;
        AccPeriod.SETRANGE(AccPeriod."Starting Date",0D,TODAY);
        AccPeriod.SETRANGE(AccPeriod."New Fiscal Year",TRUE);
        IF AccPeriod.FIND('+') THEN
        BEGIN
        FiscalStart:=AccPeriod."Starting Date";
        MaturityDate:=CALCDATE('1Y',AccPeriod."Starting Date")-1;
        END;
        */

    end;
}

