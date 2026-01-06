

report 51523228 "Update Student Campus"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Student Campus.rdlc';

    dataset
    {
        dataitem(Customer;Customer)
        {
            RequestFilterFields = "Global Dimension 1 Code","Global Dimension 2 Code";
            column(StudentNo;Customer."No.")
            {
            }
            column(Campus;Customer."Global Dimension 1 Code")
            {
            }
            column(Department;Customer."Global Dimension 2 Code")
            {
            }
            column(RNo_;RNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                RNo:=RNo+1;

                IF Customer."Global Dimension 1 Code" IN ['','KERICHO'] THEN BEGIN
                Customer."Global Dimension 1 Code":='MAIN';
                Customer.MODIFY;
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
        RNo: Integer;
}

