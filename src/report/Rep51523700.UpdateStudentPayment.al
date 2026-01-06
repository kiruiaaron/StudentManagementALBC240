

report 51523700 UpdateStudentPayment
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/UpdateStudentPayment.rdlc';

    dataset
    {
        dataitem(DataItem1000000000; Receipt)
        {
            RequestFilterFields = "Transaction Date";

            trigger OnAfterGetRecord()
            begin
                IF Semester =  'TRIM3 23' THEN BEGIN
                Semester:='TRIM1 24';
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
}

