query 51523030 LeaveApplcationQuery
{
    Caption = 'LeaveApplcationQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Leave_Application;"Leave Application")
        {
            column(Application_Code;"Application Code")
            {
            }
            column(Employee_No;"Employee No")
            {
            }
            column(Leave_Code;"Leave Code")
            {
            }
            column(Days_Applied;"Days Applied")
            {
            }
            column(Application_Date;"Application Date")
            {
            }
            column(Approved_Days;"Approved Days")
            {
            }
            column(Start_Date;"Start Date")
            {
            }
            column(Return_Date;"Return Date")
            {
            }
            column(Leave_Status;"Leave Status")
            {
            }
            column(Department_Code;"Department Code")
            {
            }
            column(Employee_Name;"Employee Name")
            {
            }
            column(HOD_ID;"HOD ID")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
