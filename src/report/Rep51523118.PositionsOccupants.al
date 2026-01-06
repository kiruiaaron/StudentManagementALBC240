

report 51523118 "Positions Occupants"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Positions Occupants.rdlc';

    dataset
    {
        dataitem("Company jobs";"Company jobs")
        {
            DataItemTableView = SORTING("Job ID");
            RequestFilterFields = "Job ID";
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
            column(Company_Jobs__Vacant_Posistions_;"Vacant Posistions")
            {
            }
            column(Company_Jobs__Occupied_Position_;"Occupied Position")
            {
            }
            column(Company_Jobs__No_of_Posts_;"No of Posts")
            {
            }
            column(Company_Jobs__Job_Description_;"Job Description")
            {
            }
            column(Company_Jobs__Job_ID_;"Job ID")
            {
            }
            column(Company_JobsCaption;Company_JobsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Company_Jobs__Vacant_Posistions_Caption;FIELDCAPTION("Vacant Posistions"))
            {
            }
            column(Company_Jobs__Occupied_Position_Caption;FIELDCAPTION("Occupied Position"))
            {
            }
            column(Company_Jobs__No_of_Posts_Caption;FIELDCAPTION("No of Posts"))
            {
            }
            column(Company_Jobs__Job_Description_Caption;FIELDCAPTION("Job Description"))
            {
            }
            column(Company_Jobs__Job_ID_Caption;FIELDCAPTION("Job ID"))
            {
            }
            column(HR_Employee_C__No__Caption;"HR Employee".FIELDCAPTION("No."))
            {
            }
            column(HR_Employee_C__First_Name_Caption;"HR Employee".FIELDCAPTION("First Name"))
            {
            }
            column(HR_Employee_C__Middle_Name_Caption;"HR Employee".FIELDCAPTION("Middle Name"))
            {
            }
            column(HR_Employee_C__Last_Name_Caption;"HR Employee".FIELDCAPTION("Last Name"))
            {
            }
            dataitem("HR Employee";"HR Employee")
            {
                DataItemLink = Position=FIELD("Job ID");
                column(HR_Employee_C__No__;"No.")
                {
                }
                column(HR_Employee_C__First_Name_;"First Name")
                {
                }
                column(HR_Employee_C__Middle_Name_;"Middle Name")
                {
                }
                column(HR_Employee_C__Last_Name_;"Last Name")
                {
                }
                column(HR_Employee_C_Position;Position)
                {
                }
            }

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("Job ID");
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
        Company_JobsCaptionLbl: Label 'Company Jobs';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

