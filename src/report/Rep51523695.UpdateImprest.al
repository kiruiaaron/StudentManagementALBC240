

report 51523695 "Update Imprest"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Imprest.rdlc';

    dataset
    {
        dataitem(DataItem1000000000; "Imprest Surrender Header")
        {

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET("Account No.") THEN BEGIN
                    "Account Name" := Cust.Name;
                    MODIFY;
                END;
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
        Cust: Record Customer;
}

