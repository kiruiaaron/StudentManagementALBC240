
report 51523025 "Class Allowance Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Class Allowance Report.rdlc';

    dataset
    {
        dataitem("Students Class Allowed Period";"Students Class Allowed Period")
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Student No",Date,"Posted By";
            column(Code_StudentsClassAllowedPeriod;"Students Class Allowed Period".Code)
            {
            }
            column(StudentNo_StudentsClassAllowedPeriod;"Students Class Allowed Period"."Student No")
            {
            }
            column(Date_StudentsClassAllowedPeriod;"Students Class Allowed Period".Date)
            {
            }
            column(AllowFrom_StudentsClassAllowedPeriod;"Students Class Allowed Period"."Allow From")
            {
            }
            column(AllowTo_StudentsClassAllowedPeriod;"Students Class Allowed Period"."Allow To")
            {
            }
            column(Remarks_StudentsClassAllowedPeriod;"Students Class Allowed Period".Remarks)
            {
            }
            column(FeeBalance_StudentsClassAllowedPeriod;"Students Class Allowed Period"."Fee Balance")
            {
            }
            column(PostedBy_StudentsClassAllowedPeriod;"Students Class Allowed Period"."Posted By")
            {
            }
            column(PostingDate_StudentsClassAllowedPeriod;"Students Class Allowed Period"."Posting Date")
            {
            }
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(UserId;USERID)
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
}

