

report 51523122 "Employee Qualifications Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Qualifications Report.rdlc';

    dataset
    {
        dataitem("HR Employee";  "HR Employee")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", Status, "First Name", "Middle Name", "Last Name", "ID Number";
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
            column(Employee_Qualification_ReportCaption; Employee_Qualification_ReportCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee_C__First_Name_Caption; FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(Employee_Qualification__Employee_Status_Caption; "Employee Qualification".FIELDCAPTION("Employee Status"))
            {
            }
            column(Employee_Qualification__Qualification_Code_Caption; "Employee Qualification".FIELDCAPTION("Qualification Code"))
            {
            }
            // column(Employee_Qualification__Qualification_Type_Caption; "Employee Qualification".FIELDCAPTION("Qualification Type"))
            // {
            // }//TODO
            // column(Employee_Qualification_QualificationCaption; "Employee Qualification".FIELDCAPTION(Qualification))
            // {
            // }//TODO
            column(Status_HREmployee; "HR Employee".Status)
            {
            }
            column(Employee_Qualification__Institution_Company_Caption; "Employee Qualification".FIELDCAPTION("Institution/Company"))
            {
            }
            dataitem("Employee Qualification"; "Employee Qualification")
            {
                DataItemLink = "Employee No."=FIELD("No.");
                DataItemTableView = WHERE("Qualification Code"=FILTER(<>''));
                column(Employee_Qualification__Employee_Status_;"Employee Status")
                {
                }
                column(Employee_Qualification__Qualification_Code_;"Qualification Code")
                {
                }
                // column(Employee_Qualification__Qualification_Type_;"Qualification Type")
                // {
                // }//TODO
                // column(Employee_Qualification_Qualification;Qualification)
                // {
                // }//TODO
                column(Employee_Qualification__Institution_Company_;"Institution/Company")
                {
                }
                column(Employee_Qualification_Employee_No_;"Employee No.")
                {
                }
                column(FromDate_EmployeeQualification;"Employee Qualification"."From Date")
                {
                }
                column(ToDate_EmployeeQualification;"Employee Qualification"."To Date")
                {
                }
                column(Description_EmployeeQualification;"Employee Qualification".Description)
                {
                }
                // column(GradDate_EmployeeQualification;"Employee Qualification"."Grad. Date")
                // {
                // }//TODO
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
        Employee_Qualification_ReportCaptionLbl: Label 'Employee Qualification Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

