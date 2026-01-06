

report 51523124 "Employee equal opportunity"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee equal opportunity.rdlc';

    dataset
    {
        dataitem(DataItem3372;"HR Employee")
        {
            RequestFilterFields = "No.";
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(USERID;USERID)
            {
            }
            column(HR_Employee_C__First_Name_;"First Name")
            {
            }
            column(HR_Employee_C__Last_Name_;"Last Name")
            {
            }
            column(HR_Employee_C__No__;"No.")
            {
            }
            column(HR_Employee_C_Tribe;Tribe)
            {
            }
            column(HR_Employee_C_Gender;Gender)
            {
            }
            column(EMPLOYEE_EQUAL_OPPORTUNITY_Caption;EMPLOYEE_EQUAL_OPPORTUNITY_CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee_C__First_Name_Caption;FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__Last_Name_Caption;FIELDCAPTION("Last Name"))
            {
            }
            column(HR_Employee_C__No__Caption;FIELDCAPTION("No."))
            {
            }
            column(HR_Employee_C_TribeCaption;FIELDCAPTION(Tribe))
            {
            }
            column(HR_Employee_C_GenderCaption;FIELDCAPTION(Gender))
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
        EMPLOYEE_EQUAL_OPPORTUNITY_CaptionLbl: Label 'EMPLOYEE EQUAL OPPORTUNITY ';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

