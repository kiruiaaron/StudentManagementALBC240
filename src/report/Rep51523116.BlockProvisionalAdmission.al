

report 51523116 "Block Provisional Admission"
{
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem( "Admission Form Header"; "Admission Form Header")
        {
            DataItemTableView = WHERE("Provisional Admission" = FILTER(true));

            trigger OnAfterGetRecord()
            begin
                IF "Admission Form Header"."End of Provisional" > TODAY THEN BEGIN
                    Cust.RESET;
                    Cust.SETRANGE(Cust."Application No", "Admission Form Header"."Application No.");
                    IF Cust.FIND('-') THEN BEGIN
                       //TODO Cust.Status := Cust.Status::Provisional;
                        Cust.MODIFY;
                    END;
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

