

report 51523151 "Unlock Student For Online Reg"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Unlock Student For Online Reg.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            /* DataItemTableView = WHERE("Customer Type" = FILTER(Student),
                                      Status = FILTER(Current));
            RequestFilterFields = "No.", "Intake Period", "Global Dimension 1 Code", "Global Dimension 2 Code"; *///TODO

            trigger OnAfterGetRecord()
            begin
                Customer."Lock Online Application" := FALSE;
                Customer.MODIFY;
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
        MESSAGE('Unlocking Process Complete!');
    end;

    trigger OnPreReport()
    begin
       /*  IF GUserRec.GET(USERID) AND (GUserRec."NAV Admin") THEN BEGIN
            IF CONFIRM('Are you sure you want to unlock the online coourse registration?') = FALSE THEN
                ERROR('Process Terminated!');
        END ELSE
            ERROR('You do not have rights to run this report!'); *///TODO
    end;

    var
        GUserRec: Record "User Setup";
}

