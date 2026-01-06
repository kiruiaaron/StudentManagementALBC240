

report 51523130 "Leave Applications"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Leave Applications.rdlc';

    dataset
    {
        dataitem( "HR Employee"; "HR Employee")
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
            column(Employee_Leave_Application__Application_Code_Caption; "HR Employee Leave Application".FIELDCAPTION("Application Code"))
            {
            }
            column(Employee_Leave_Application__Approval_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("Approval Date"))
            {
            }
            column(Employee_Leave_Application__Approved_End_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("Approved End Date"))
            {
            }
            column(Employee_Leave_Application_StatusCaption; "HR Employee Leave Application".FIELDCAPTION(Status))
            {
            }
            column(Employee_Leave_Application__Verification_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("Verification Date"))
            {
            }
            column(Employee_Leave_Application__Verified_By_Manager_Caption; "HR Employee Leave Application".FIELDCAPTION("Verified By Manager"))
            {
            }
            column(Employee_Leave_Application__Approved_Start_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("Approved Start Date"))
            {
            }
            column(Employee_Leave_Application__Approved_Days_Caption; "HR Employee Leave Application".FIELDCAPTION("Approved Days"))
            {
            }
            column(Employee_Leave_Application__Application_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("Application Date"))
            {
            }
            column(Employee_Leave_Application__End_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("End Date"))
            {
            }
            column(Employee_Leave_Application__Start_Date_Caption; "HR Employee Leave Application".FIELDCAPTION("Start Date"))
            {
            }
            column(Employee_Leave_Application__Days_Applied_Caption; "HR Employee Leave Application".FIELDCAPTION("Days Applied"))
            {
            }
            column(LeaveCaption; LeaveCaptionLbl)
            {
            }
            column(CommentCaption; CommentCaptionLbl)
            {
            }
            dataitem("HR Employee Leave Application"; "HR Employee Leave Application")
            {
                DataItemLink = "Employee No"=FIELD("No.");
                column(Employee_Leave_Application__Application_Code_; "Application Code")
                {
                }
                column(Employee_Leave_Application__Leave_Code_; "Leave Code")
                {
                }
                column(Employee_Leave_Application__Days_Applied_; "Days Applied")
                {
                }
                column(Employee_Leave_Application__Start_Date_; "Start Date")
                {
                }
                column(Employee_Leave_Application__End_Date_; "End Date")
                {
                }
                column(Employee_Leave_Application__Application_Date_; "Application Date")
                {
                }
                column(Employee_Leave_Application__Approved_Days_; "Approved Days")
                {
                }
                column(Employee_Leave_Application__Approved_Start_Date_; "Approved Start Date")
                {
                }
                column(Employee_Leave_Application__Verified_By_Manager_; "Verified By Manager")
                {
                }
                column(Employee_Leave_Application__Verification_Date_; "Verification Date")
                {
                }
                column(Employee_Leave_Application_Status; Status)
                {
                }
                column(Employee_Leave_Application__Approved_End_Date_; "Approved End Date")
                {
                }
                column(Employee_Leave_Application__Approval_Date_; "Approval Date")
                {
                }
                column(Employee_Leave_Application_Comments; Comments)
                {
                }
                column(Employee_Leave_Application_Employee_No; "Employee No")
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
        LeaveCaptionLbl: Label 'Leave';
        CommentCaptionLbl: Label 'Comment';
}

