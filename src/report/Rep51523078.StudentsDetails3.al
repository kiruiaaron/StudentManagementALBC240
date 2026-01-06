

report 51523078 "Students Details3"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Details3.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
           /*  DataItemTableView = SORTING("No.")
                                WHERE("Customer Posting Group" = CONST(STUDENT));
            RequestFilterFields = "No.", Status, Gender, "Global Dimension 1 Code", "Student Type", "Date Of Birth", Religion, "Programme Filter", "Former School"; *///TODO
            column(No_Customer; Customer."No.")
            {
            }
            column(Name_Customer; Customer.Name)
            {
            }
            column(PhoneNo_Customer; Customer."Phone No.")
            {
            }
            column(EMail_Customer; Customer."E-Mail")
            {
            }
            column(Balance_Customer; Customer.Balance)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }

            trigger OnAfterGetRecord()
            begin

                IF Customer."Date Of Birth" <> 0D THEN
                    //TODO Age := ROUND((TODAY - Customer."Date Of Birth") / 365, 1);

                CReg.RESET;
                CReg.SETRANGE(CReg."Student No.", Customer."No.");
                CReg.SETFILTER(CReg.Programme, Customer.GETFILTER(Customer."Programme Filter"));
                IF NOT CReg.FIND('-') THEN CurrReport.SKIP;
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
        Age: Integer;
        CReg: Record "Course Registration";
}

