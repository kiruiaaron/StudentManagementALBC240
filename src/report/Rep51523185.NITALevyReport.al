

report 51523185 "NITA Levy Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/NITA Levy Report.rdlc';

    dataset
    {
        dataitem("HR Employee";"HR Employee")
        {
            DataItemTableView = WHERE(Status=FILTER(Normal));
            RequestFilterFields = "Contract Type";
            column(EmployeeNo_;"HR Employee"."No.")
            {
            }
            column(EmployeeName_;"HR Employee"."First Name"+' '+ "HR Employee"."Last Name")
            {
            }
            column(EmployeeKRAPin_;"HR Employee"."PIN Number")
            {
            }
            column(EmployeeIDNo_;"HR Employee"."ID Number")
            {
            }
            column(RNo_;RNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                RNo:=RNo+1;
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
        RNo: Integer;
}

