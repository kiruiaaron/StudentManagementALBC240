

report 51523250 "Update Application Form"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Application Form.rdlc';

    dataset
    {
        dataitem("Application Form Header"; "Application Form Header")
        {
            DataItemTableView = WHERE("Online Application"=FILTER(true));
            RequestFilterFields = "Application No.";

            trigger OnAfterGetRecord()
            begin
                IF ("Application Form Header"."Email Address" = '') AND ("Application Form Header".Email <>'')THEN BEGIN
                  "Application Form Header"."Email Address":="Application Form Header".Email;
                "Application Form Header".MODIFY;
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
}

