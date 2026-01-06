report 51523723 "Validate Current Units"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Curriculum Unit")
        {

            trigger OnAfterGetRecord()
            begin
                //todo "Curriculum Unit".VALIDATE("Unit Code");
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

