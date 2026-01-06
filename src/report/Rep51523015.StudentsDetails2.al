

report 51523015 "Students Details2"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Details2.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            /* DataItemTableView = SORTING("No.")
                                WHERE("Customer Posting Group" = CONST(STUDENT));
            RequestFilterFields = "No.", Status, Gender, "Global Dimension 1 Code", "Student Type", "Date Of Birth", Religion, "Programme Filter", "Former School", Citizenship, "Cleared for Graduation", "Graduation Period"; *///TODO
            column(No_Customer; Customer."No.")
            {
            }
            column(Name_Customer; Customer.Name)
            {
            }
            column(Age_Customer; Customer.Age)
            {
            }
            // column(Gender_Customer; Customer.Gender)
            // {
            // }//TODO
            column(DateOfBirth_Customer; Customer."Date Of Birth")
            {
            }
            column(Address2_Customer; Customer."Address 2")
            {
            }
            // column(LeaveForm_Customer; Customer."Leave Form")
            // {
            // }//TODO
            column(LeaveTo_Customer; Customer."Leave To")
            {
            }
            column(Citizenship_Customer; Customer.Citizenship)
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

