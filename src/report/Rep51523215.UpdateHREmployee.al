
report 51523215 "Update HR Employee"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update HR Employee.rdlc';

    dataset
    {
        dataitem(DataItem1000000000; "HR Employee")
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                /*IF "Memo Header"."Employee No."<>'' THEN BEGIN
                  UserSetup.RESET;
                  UserSetup.SETRANGE("Employee ID","Memo Header"."Employee No.");
                  IF UserSetup.FINDFIRST THEN
                    "Memo Header"."User ID":=UserSetup."User ID";
                  "Memo Header".MODIFY;
                  END;
                */

                /*UserSetup.RESET;
                UserSetup.SETRANGE("Employee ID","No.");
                IF UserSetup.FINDFIRST THEN BEGIN
                
                  IF UserSetup2.GET(UserSetup."Approver ID") THEN BEGIN
                  IF UserSetup2."Employee ID" <> '' THEN
                  "HR Employee"."Employee Supervisor ID":=UserSetup2."Employee ID";
                  MODIFY;
                  END;
                
                END;*/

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
        UserSetup: Record "User Setup";
        UserSetup2: Record "User Setup";
}

