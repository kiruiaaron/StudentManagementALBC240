query 51523029 PortalHREmployeeQuery
{
    Caption = 'PortalHREmployeeQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(HR_Employee;"HR Employee")
        {
            column(No; "No.")
            {
            }
            column(First_Name;"First Name")
            {
            }
            column(Middle_Name;"Middle Name")
            {
            }
            column(Last_Name;"Last Name")
            {
            }
            column(Initials; Initials)
            {
            }
            column(Changed_HR_Password;"Changed HR Password")
            {
            }
            column(Changed_Password;"Changed Password")
            {
            }
            column(HR_Password;"HR Password")
            {
            }
            column(Portal_Password;"Portal Password")
            {
            }
            column(Is_HOD;"Is HOD")
            {
            }
            column(Disabled; Disabled)
            {
            }
            column(Department_Code;"Department Code")
            {
            }
            column(Job_Grade;"Job Grade")
            {
            }
            column(Employee_Supervisor_ID;"Employee Supervisor ID")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
