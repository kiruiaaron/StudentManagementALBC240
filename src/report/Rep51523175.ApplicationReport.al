

report 51523175 "Application Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Application Report.rdlc';

    dataset
    {
        dataitem("Application Form Header";"Application Form Header")
        {
            RequestFilterFields = "Application No.",Date,"Government Sponsered?",Cohort;
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(USERID;USERID)
            {
            }
            column(ApplicationNo;"Application Form Header"."Application No.")
            {
            }
            column(AppDate;"Application Form Header".Date)
            {
            }
            column(AppSurname;"Application Form Header".Surname)
            {
            }
            column(AppOtherNames;"Application Form Header"."Other Names")
            {
            }
            column(AppGender;"Application Form Header".Gender)
            {
            }
            column(AppFirstChoice;"Application Form Header"."First Choice Course")
            {
            }
            column(AppPaymentsBy;"Application Form Header"."Payments By")
            {
            }
            column(AppIntake;"Application Form Header".Cohort)
            {
            }
            column(AppIDNo;"Application Form Header"."ID Number")
            {
            }
            column(Hesabu;Hesabu)
            {
            }
            column(TotalHesabu;TotalHesabu)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Hesabu:=Hesabu+1;
                TotalHesabu:=COUNT;
            end;

            trigger OnPreDataItem()
            begin

                Hesabu:=0;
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
        Hesabu: Integer;
        TotalHesabu: Integer;
}

