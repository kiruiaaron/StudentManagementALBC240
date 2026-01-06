

report 51523125 "University staff turn over"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/University staff turn over.rdlc';

    dataset
    {
        dataitem(DataItem3372;"HR Employee")
        {
            RequestFilterFields = "No.",Status;
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(USERID;USERID)
            {
            }
            column(HR_Employee_C__No__;"No.")
            {
            }
            column(HR_Employee_C__First_Name_;"First Name")
            {
            }
            column(HR_Employee_C__Last_Name_;"Last Name")
            {
            }
            column(HR_Employee_C__Date_Of_Join_;"Date Of Join")
            {
            }
            column(HR_Employee_C__Date_Of_Leaving_;"Date Of Leaving")
            {
            }
            column(HR_Employee_C__Termination_Category_;"Termination Category")
            {
            }
            column(Staff_Turn_Over_ReportCaption;Staff_Turn_Over_ReportCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee_C__No__Caption;FIELDCAPTION("No."))
            {
            }
            column(HR_Employee_C__First_Name_Caption;FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__Last_Name_Caption;FIELDCAPTION("Last Name"))
            {
            }
            column(Employement_DateCaption;Employement_DateCaptionLbl)
            {
            }
            column(HR_Employee_C__Date_Of_Leaving_Caption;FIELDCAPTION("Date Of Leaving"))
            {
            }
            column(HR_Employee_C__Termination_Category_Caption;FIELDCAPTION("Termination Category"))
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
        Staff_Turn_Over_ReportCaptionLbl: Label 'Staff Turn Over Report';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Employement_DateCaptionLbl: Label 'Employement Date';
}

