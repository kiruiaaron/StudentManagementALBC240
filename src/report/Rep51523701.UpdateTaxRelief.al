

report 51523701 UpdateTaxRelief
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/UpdateTaxRelief.rdlc';

    dataset
    {
        dataitem("Assignment Matrix";"Assignment Matrix")
        {
           //TODO DataItemTableView = WHERE(Code=CONST(196));
            RequestFilterFields = "Payroll Period";

            trigger OnAfterGetRecord()
            begin
                IF "Assignment Matrix".Code = '196' THEN
                  IF NOT "Assignment Matrix"."Tax Relief" THEN BEGIN
                    "Assignment Matrix"."Tax Relief":=TRUE;
                  "Assignment Matrix".MODIFY;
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

