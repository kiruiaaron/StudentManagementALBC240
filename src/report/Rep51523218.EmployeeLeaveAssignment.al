report 51523218 "Employee Leave Assignment"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Employee Leave Assignment.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Employee Leaves")
        {
            RequestFilterFields = "Employee No","Leave Code","Maturity Date";
            column(RNo_;RNo)
            {
            }
            column(EmpNo_;"Employee No")
            {
            }
            column(EmpName_;EmpName)
            {
            }
            column(EmpContType_;ContractType)
            {
            }
            column(Dept_;Dept)
            {
            }
            column(LeaveCode_;"Leave Code")
            {
            }
            column(MatDate_;"Maturity Date")
            {
            }
            column(Entiled_;Entitlement)
            {
            }
            column(EarntoDate_;"Earned To Date")
            {
            }
            column(BalBForward_;"Balance Brought Forward")
            {
            }
            column(DaysTaken_;"Total Days Taken")
            {
            }
            column(Bal_;Balance)
            {
            }

            trigger OnAfterGetRecord()
            begin
                RNo:=RNo+1;

                EmpName:='';
                ContractType:='';

                IF HREmp.GET("Employee No") THEN BEGIN
                EmpName:=HREmp."First Name"+' '+HREmp."Last Name";
                ContractType:=FORMAT(HREmp."Contract Type");
                Dept:=HREmp."Department Code";
                END;

                VALIDATE("Balance Brought Forward");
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
        EmpName: Text;
        HREmp: Record "HR Employee";
        ContractType: Text;
        RNo: Integer;
        Dept: Code[50];
}

