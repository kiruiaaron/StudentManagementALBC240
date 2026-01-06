

report 51523208 "HELB Data Lines_Update"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/HELB Data Lines_Update.rdlc';

    dataset
    {
        dataitem(DataItem1000000000; "HELB Data Lines")
        {

            trigger OnAfterGetRecord()
            begin
                IF "Student Name" = '' THEN BEGIN

                    IF Cust.GET("Account No") THEN
                        "Student Name" := Cust.Name;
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

