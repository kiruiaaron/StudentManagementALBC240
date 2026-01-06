

report 51523126 "Generate Portal Password"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Generate Portal Password.rdlc';

    dataset
    {
        dataitem("HR Employee";"HR Employee")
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
            column(No_HREmployee;"HR Employee"."No.")
            {
            }
            column(FirstName_HREmployee;"HR Employee"."First Name")
            {
            }
            column(MiddleName_HREmployee;"HR Employee"."Middle Name")
            {
            }
            column(LastName_HREmployee;"HR Employee"."Last Name")
            {
            }
            column(PortalPassword_HREmployee;"HR Employee"."Portal Password")
            {
            }

            trigger OnAfterGetRecord()
            begin

                "HR Employee"."Portal Password":="HR Employee"."No."+'_'+FORMAT( RANDOM(10000));
                "HR Employee"."Changed Password":=FALSE;
                "HR Employee".MODIFY;
            end;

            trigger OnPreDataItem()
            begin
                RANDOMIZE;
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
}

