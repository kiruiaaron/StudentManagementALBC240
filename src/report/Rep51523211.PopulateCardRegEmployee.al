

report 51523211 "Populate Card Reg Employee"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Populate Card Reg Employee.rdlc';

    dataset
    {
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
        MESSAGE('%1 records inserted', CountPopulated);
    end;

    trigger OnPreReport()
    begin
        HREmployeeRec.RESET;
        HREmployeeRec.SETRANGE(Status, HREmployeeRec.Status::Normal);
        IF HREmployeeRec.FINDFIRST THEN
            REPEAT
                IF CardRegistrationCu.PopulateCardRegisterEmployee(HREmployeeRec) THEN
                    CountPopulated += 1;
            UNTIL HREmployeeRec.NEXT = 0;
    end;

    var
        HREmployeeRec: Record "HR Employee";
        CardRegistrationCu: Codeunit "Card Registration";
        CountPopulated: Integer;
}

