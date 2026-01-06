

report 51523216 "Test Card Register Pic"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Test Card Register Pic.rdlc';

    dataset
    {
        dataitem("Card Register";"Card Register")
        {
            column(Picture_CardRegister;"Card Register".Picture)
            {
            }
            column(AccountNumber_CardRegister;"Card Register"."Account Number")
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Card Register".CALCFIELDS(Picture);
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE("Card Register"."Account Number",'22/07204');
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

