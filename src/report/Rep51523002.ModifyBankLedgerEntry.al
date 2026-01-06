

report 51523002 "Modify Bank Ledger Entry"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Modify Bank Ledger Entry.rdlc';

    dataset
    {
        dataitem(DataItem1;"Bank Account Ledger Entry")
        {

            trigger OnAfterGetRecord()
            begin
                //"Statement Difference" := Amount;
                MODIFY;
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

