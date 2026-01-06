

report 51523112 "Employee Contacts Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Contacts Report.rdlc';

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
            column(HR_Employee_C__No__; "No.")
            {
            }
            column(HR_Employee_C__First_Name_; "First Name")
            {
            }
            column(HR_Employee_C__Last_Name_; "Last Name")
            {
            }
            column(HR_Employee_C__Cellular_Phone_Number_; "Cellular Phone Number")
            {
            }
            column(HR_Employee_C__Postal_Address_; "Postal Address")
            {
            }
            column(HR_Employee_C__E_Mail_; "E-Mail")
            {
            }
            column(CompanyEMail_HREmployee; "HR Employee"."Company E-Mail")
            {
            }
            column(Employee_Contacts_ReportCaption; Employee_Contacts_ReportCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee_C__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(HR_Employee_C__First_Name_Caption; FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__Last_Name_Caption; FIELDCAPTION("Last Name"))
            {
            }
            column(Telephone_ContactCaption; Telephone_ContactCaptionLbl)
            {
            }
            column(HR_Employee_C__Postal_Address_Caption; FIELDCAPTION("Postal Address"))
            {
            }
            column(HR_Employee_C__E_Mail_Caption; FIELDCAPTION("E-Mail"))
            {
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

    var
        Employee_Contacts_ReportCaptionLbl: Label 'Employee Contacts Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Telephone_ContactCaptionLbl: Label 'Telephone Contact';
}

