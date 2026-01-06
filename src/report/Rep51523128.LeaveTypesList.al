

report 51523128 "Leave Types List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Leave Types List.rdlc';

    dataset
    {
        dataitem(DataItem3053;"Leave Types")
        {
            DataItemTableView = SORTING(Code);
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
            column(Leave_Types_Code;Code)
            {
            }
            column(Leave_Types_Description;Description)
            {
            }
            column(Leave_Types_Days;Days)
            {
            }
            column(Leave_TypesCaption;Leave_TypesCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Leave_Types_CodeCaption;FIELDCAPTION(Code))
            {
            }
            column(Leave_Types_DescriptionCaption;FIELDCAPTION(Description))
            {
            }
            column(Leave_Types_DaysCaption;FIELDCAPTION(Days))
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
        Leave_TypesCaptionLbl: Label 'Leave Types';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}

