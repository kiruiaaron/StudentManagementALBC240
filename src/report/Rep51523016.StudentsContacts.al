

report 51523016 "Students Contacts"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Contacts.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
           /*  DataItemTableView = SORTING("No.")
                                WHERE("Customer Posting Group"=CONST(STUDENT));
            RequestFilterFields = "No.",Status,Gender,"Global Dimension 1 Code","Student Type","Date Of Birth",Religion,"Programme Filter","Former School"; *///TODO
            column(No_Customer;Customer."No.")
            {
            }
            column(Name_Customer;Customer.Name)
            {
            }
            column(PhoneNo_Customer;Customer."Phone No.")
            {
            }
            column(EMail_Customer;Customer."E-Mail")
            {
            }

            trigger OnAfterGetRecord()
            begin

                  IF Customer."Date Of Birth"<>0D THEN;
                  //TODO Age:=ROUND((TODAY-Customer."Date Of Birth")/365,1);
            end;

            trigger OnPreDataItem()
            begin

                  SETFILTER(Customer.Programme,GETFILTER(Customer."Programme Filter"));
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
}

