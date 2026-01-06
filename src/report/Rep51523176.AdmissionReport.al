

report 51523176 "Admission Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Admission Report.rdlc';

    dataset
    {
        dataitem("Admission Form Header";"Admission Form Header")
        {
            RequestFilterFields = "Admission No.",Date,"Government Sponsered?",Cohorts;
            column(FORMAT_TODAY_0_4_;FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PAGENO)
            {
            }
            column(USERID;USERID)
            {
            }
            column(ApplicationNo;"Admission Form Header"."Admission No.")
            {
            }
            column(AppDate;"Admission Form Header".Date)
            {
            }
            column(AppSurname;"Admission Form Header".Surname)
            {
            }
            column(AppOtherNames;"Admission Form Header"."Other Names")
            {
            }
            column(AppGender;"Admission Form Header".Gender)
            {
            }
            column(AppFirstChoice;"Admission Form Header"."Degree Admitted To")
            {
            }
            column(AppPaymentsBy;"Admission Form Header"."Contuing Student No")
            {
            }
            column(AppIntake;"Admission Form Header".Cohorts)
            {
            }
            column(AppIDNo;"Admission Form Header"."ID No")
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

