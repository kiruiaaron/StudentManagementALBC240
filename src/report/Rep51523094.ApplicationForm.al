

report 51523094 "Application Form"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Application Form.rdlc';

    dataset
    {
        dataitem(DataItem1;"Application Form Header")
        {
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

