

report 51523123 "Employee Length of Service"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Length of Service.rdlc';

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
            column(HR_Employee_C__First_Name_; "First Name")
            {
            }
            column(HR_Employee_C__Last_Name_; "Last Name")
            {
            }
            column(HR_Employee_C__No__; "No.")
            {
            }
            column(HR_Employee_C__Contract_Type_; "Contract Type")
            {
            }
            column(HR_Employee_C__Date_Of_Birth_; "Date Of Birth")
            {
            }
            column(HR_Employee_C_Age; Age)
            {
            }
            column(HR_Employee_C__Date_Of_Join_; "Date Of Join")
            {
            }
            column(HR_Employee_C__Length_Of_Service_; "Length Of Service")
            {
            }
            column(Employee_Length_of_Service_ReportCaption; Employee_Length_of_Service_ReportCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee_C__First_Name_Caption; FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__Last_Name_Caption; FIELDCAPTION("Last Name"))
            {
            }
            column(HR_Employee_C__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(HR_Employee_C__Contract_Type_Caption; FIELDCAPTION("Contract Type"))
            {
            }
            column(HR_Employee_C__Date_Of_Birth_Caption; FIELDCAPTION("Date Of Birth"))
            {
            }
            column(HR_Employee_C_AgeCaption; FIELDCAPTION(Age))
            {
            }
            column(Date_EmployedCaption; Date_EmployedCaptionLbl)
            {
            }
            column(HR_Employee_C__Length_Of_Service_Caption; FIELDCAPTION("Length Of Service"))
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF "HR Employee"."Date Of Join" <> 0D THEN
                    "HR Employee".VALIDATE("HR Employee"."Date Of Join");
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
        Employee_Length_of_Service_ReportCaptionLbl: Label 'Employee Length of Service Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Date_EmployedCaptionLbl: Label 'Date Employed';
}

