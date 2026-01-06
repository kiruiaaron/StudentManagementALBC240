

report 51523111 "Employee Beneficiaries Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Beneficiaries Report.rdlc';

    dataset
    {
        dataitem(DataItem3372; "HR Employee")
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
            column(HR_Employee_C__First_Name_; "First Name")
            {
            }
            column(HR_Employee_C__No__; "No.")
            {
            }
            dataitem(DataItem3654; "Employee Beneficiaries")
            {
                DataItemLink = "Employee Code"=FIELD("No.");
                column(Employee_Beneficiaries_SurName; SurName)
                {
                }
                column(Employee_Beneficiaries__Date_Of_Birth_; "Date Of Birth")
                {
                }
                column(Employee_Beneficiaries_Relationship; Relationship)
                {
                }
                column(Employee_Beneficiaries__Office_Tel_No_; "Office Tel No")
                {
                }
                column(Employee_Beneficiaries__Home_Tel_No_; "Home Tel No")
                {
                }
                column(Employee_Beneficiaries__Other_Names_; "Other Names")
                {
                }
                column(Employee_Beneficiaries_Employee_Code; "Employee Code")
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
        Employee_Beneficiaries_ReportCaptionLbl: Label 'Employee Beneficiaries Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NamesCaptionLbl: Label ' Names';
}

