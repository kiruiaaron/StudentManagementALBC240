

report 51523207 "Insert Card Register"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Insert Card Register.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            /*  DataItemTableView = WHERE("Customer Type" = CONST(Student),
                                       Status = CONST(Current)); *///TODO

            trigger OnAfterGetRecord()
            begin
                CardRegistrationCu.PopulateCardRegister(Customer);
                CountInserted += 1;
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

    trigger OnPostReport()
    begin
        MESSAGE('%1 records inserted', CountInserted);
    end;

    var
        CardRegistrationCu: Codeunit "Card Registration";
        CountInserted: Integer;
}

