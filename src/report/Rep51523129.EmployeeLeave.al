

report 51523129 "Employee Leave"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Leave.rdlc';

    dataset
    {
        dataitem("HR Employee"; "HR Employee")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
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
            column(HR_Employee_C_Position; Position)
            {
            }
            column(HR_Employee_C__Salespers__Purch__Code_; "Salespers./Purch. Code")
            {
            }
            column(HR_Employee_C__Department_Code_; "Department Code")
            {
            }
            column(HR_Employee_C__Last_Name_; "Last Name")
            {
            }
            column(HR_Employee_C__Middle_Name_; "Middle Name")
            {
            }
            column(HR_Employee_C__First_Name_; "First Name")
            {
            }
            column(HR_Employee_C__No__; "No.")
            {
            }
            column(EmployeeCaption; EmployeeCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee_C_PositionCaption; FIELDCAPTION(Position))
            {
            }
            column(HR_Employee_C__Salespers__Purch__Code_Caption; FIELDCAPTION("Salespers./Purch. Code"))
            {
            }
            column(HR_Employee_C__Department_Code_Caption; FIELDCAPTION("Department Code"))
            {
            }
            column(HR_Employee_C__Last_Name_Caption; FIELDCAPTION("Last Name"))
            {
            }
            column(HR_Employee_C__Middle_Name_Caption; FIELDCAPTION("Middle Name"))
            {
            }
            column(HR_Employee_C__First_Name_Caption; FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(Employee_Leaves_BalanceCaption; "Employee Leaves".FIELDCAPTION(Balance))
            {
            }
            column(Employee_Leaves__Maturity_Date_Caption; "Employee Leaves".FIELDCAPTION("Maturity Date"))
            {
            }
            column(Employee_Leaves__Leave_Code_Caption; "Employee Leaves".FIELDCAPTION("Leave Code"))
            {
            }
            dataitem("Employee Leaves";  "Employee Leaves")
            {
                DataItemLink = "Employee No"=FIELD("No.");
                column(Employee_Leaves__Leave_Code_; "Leave Code")
                {
                }
                column(Employee_Leaves__Maturity_Date_; "Maturity Date")
                {
                }
                column(Employee_Leaves_Balance; Balance)
                {
                }
                column(Employee_Leaves_Employee_No; "Employee No")
                {
                }
            }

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
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        EmployeeCaptionLbl: Label 'Employee';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

