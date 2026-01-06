

report 51523697 "Update Unit CF"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Unit CF.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {
            DataItemTableView = WHERE("Project Unit" = FILTER(true),
                                      "Unit CF" = CONST(1));

            trigger OnAfterGetRecord()
            begin
                UnitsRec.RESET;
                UnitsRec.SETRANGE(UnitsRec."Programme Code", "Student Units".Programme);
                UnitsRec.SETRANGE(UnitsRec.Code, "Student Units".Unit);
                //UnitsRec.SETRANGE(UnitsRec."Stage Code","Student Units".Stage);
                UnitsRec.SETRANGE(UnitsRec."Project Unit", TRUE);
                IF UnitsRec.FIND('-') THEN BEGIN
                    /*IF  "Student Units"."Unit CF" = 0 THEN*/
                    IF UnitsRec."No. Units" > 0 THEN BEGIN
                        "Student Units"."Unit CF" := UnitsRec."No. Units";
                        "Student Units".MODIFY(TRUE);
                    END;
                END ELSE BEGIN
                    "Student Units"."Unit CF" := 2;
                    "Student Units".MODIFY(TRUE);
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

    trigger OnPostReport()
    begin
        MESSAGE('Done!');
    end;

    var
        UnitsRec: Record "Units/Subjects.";
}

