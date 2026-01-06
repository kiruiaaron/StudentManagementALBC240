

report 51523219 UpdateLeave
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/UpdateLeave.rdlc';

    dataset
    {
        dataitem("Employee Leaves"; "Employee Leaves")
        {
            RequestFilterFields = "Employee No", "Leave Code", "Maturity Date";

            trigger OnAfterGetRecord()
            begin
                LeaveTypes.RESET;
                LeaveTypes.SETRANGE(LeaveTypes.Code, "Leave Code");
                LeaveTypes.SETRANGE("Annual Leave", TRUE);
                IF LeaveTypes.FIND('-') THEN BEGIN
                    "Employee Leaves".CALCFIELDS("Total Days Taken");
                    "Employee Leaves".Balance := "Employee Leaves"."Earned To Date" + "Employee Leaves"."Balance Brought Forward" - "Employee Leaves"."Total Days Taken";
                    //ELSE ERROR('Earned to date is only applicable for Annual Leave Types Only');

                    "Employee Leaves".MODIFY;

                    "Employee Leaves".VALIDATE(Balance);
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

    trigger OnPreReport()
    begin
        //ERROR('You are not allowed to Run this Report!');
    end;

    var
        LeaveTypes: Record "Leave Types";
}

