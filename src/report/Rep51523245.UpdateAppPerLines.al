

report 51523245 "Update App Per Lines"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update App Per Lines.rdlc';

    dataset
    {
        dataitem("Appraisal Perf and Prof Lines"; "Appraisal Perf and Prof Lines")
        {

            trigger OnAfterGetRecord()
            begin
                IF EmpApp.GET("Appraisal Perf and Prof Lines"."Appraisal No") THEN BEGIN
                    "Appraisal Perf and Prof Lines"."Department Code" := EmpApp."Department Code";
                    "Appraisal Perf and Prof Lines".MODIFY;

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
        EmpApp: Record "Employee Appraisal";
}

