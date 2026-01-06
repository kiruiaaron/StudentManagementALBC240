

report 51523181 "Disability Information"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Disability Information.rdlc';

    dataset
    {
        dataitem("Disability Information";"Disability Information")
        {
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
            column(DisabilityCode;"Disability Information".Code)
            {
            }
            column(DisabilityLiving;LivingDisability)
            {
            }
            column(DisabilityNature;"Disability Information"."Nature of disability")
            {
            }
            column(DisabilityNC;NC)
            {
            }
            column(DisabilityMemberNo;"Disability Information"."Membership No.")
            {
            }
            column(DisabilityNo;"Disability Information"."No.")
            {
            }
            column(DisabilityPersonType;"Disability Information".Type)
            {
            }
            column(DisabilityDescription;"Disability Information".Description)
            {
            }
            column(RNo;RNo)
            {
            }
            column(No_DisabilityInformation;"Disability Information"."No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                RNo:=RNo+1;

                IF "Disability Information"."Are you living with Disability" = TRUE THEN
                LivingDisability:='true'
                ELSE
                LivingDisability:='No';

                IF "Disability Information"."NC for person disabilty" = TRUE THEN
                NC := 'true'
                ELSE
                NC := 'No';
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
        RNo: Integer;
        LivingDisability: Text;
        NC: Text;
}

