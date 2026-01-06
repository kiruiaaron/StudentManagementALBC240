

report 51523119 "Possible Position Successors"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Possible Position Successors.rdlc';

    dataset
    {
        dataitem(DataItem4742;"Company jobs")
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
            column(Company_Jobs__Job_ID_;"Job ID")
            {
            }
            column(Company_Jobs__Job_Description_;"Job Description")
            {
            }
            column(Company_JobsCaption;Company_JobsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Company_Jobs__Job_ID_Caption;FIELDCAPTION("Job ID"))
            {
            }
            column(Company_Jobs__Job_Description_Caption;FIELDCAPTION("Job Description"))
            {
            }
            dataitem(DataItem3372;"HR Employee")
            {
                DataItemLink = "Position To Succeed"=FIELD("Job ID");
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
                column(HR_Employee_C__First_Name_Caption;FIELDCAPTION("First Name"))
                {
                }
                column(HR_Employee_C__No__Caption;FIELDCAPTION("No."))
                {
                }
                column(HR_Employee_C__Middle_Name_Caption;FIELDCAPTION("Middle Name"))
                {
                }
                column(HR_Employee_C__Last_Name_Caption;FIELDCAPTION("Last Name"))
                {
                }
                column(HR_Employee_C_PositionCaption;FIELDCAPTION(Position))
                {
                }
                column(HR_Employee_C_Position_To_Succeed;"Position To Succeed")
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

