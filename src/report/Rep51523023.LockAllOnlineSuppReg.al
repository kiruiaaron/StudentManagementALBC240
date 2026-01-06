
report 51523023 "Lock All Online Supp Reg"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Lock All Online Supp Reg.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Ascending);
            RequestFilterFields = "No.";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }

            trigger OnAfterGetRecord()
            begin

                Customer."Lock Supp Registration" := TRUE;
                Customer.MODIFY;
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

