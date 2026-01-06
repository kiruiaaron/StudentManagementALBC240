query 51523019 EmployeeLeaveAssignment
{
    Caption = 'EmployeeLeaveAssignment';
    QueryType = Normal;

    elements
    {
        dataitem(Employee_Leaves; "Employee Leaves")
        {
            column(Employee_No; "Employee No")
            {
            }
            column(Leave_Code; "Leave Code")
            {
            }
            column(Maturity_Date; "Maturity Date")
            {
            }
            column("Entitlement"; "Entitlement")
            {
            }
            column(Total_Days_Taken; "Total Days Taken")
            {
            }
            column(Balance_Brought_Forward; "Balance Brought Forward")
            {
            }
            column(Balance; Balance)
            {
            }
            column(Current; Current)
            {
            }
            dataitem(Leave_Types; "Leave Types")
            {
                DataItemLink = Code = Employee_Leaves."Leave Code";
                column(Gender; Gender)
                {
                }
                column(Description; Description)
                {
                }
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
