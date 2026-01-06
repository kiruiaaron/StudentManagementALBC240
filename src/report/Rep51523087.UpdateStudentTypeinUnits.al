

report 51523087 "Update Student Type in Units"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Student Type in Units.rdlc';

    dataset
    {
        dataitem("Student Units"; "Student Units")
        {

            trigger OnAfterGetRecord()
            begin

                CReg.RESET;
                CReg.SETRANGE(CReg."Reg. Transacton ID", "Student Units"."Reg. Transacton ID");
                CReg.SETRANGE(CReg."Student No.", "Student Units"."Student No.");
                CReg.SETRANGE(CReg.Programme, "Student Units".Programme);
                CReg.SETRANGE(CReg.Semester, "Student Units".Semester);
                CReg.SETRANGE(CReg.Stage, "Student Units".Stage);
                IF CReg.FIND('-') THEN BEGIN
                    "Student Units"."Student Type" := CReg."Student Type";
                    "Student Units".MODIFY;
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
        CReg: Record "Course Registration";
}

