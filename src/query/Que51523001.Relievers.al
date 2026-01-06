query 51523001 Relievers
{
    Caption = 'Relievers';
    QueryType = Normal;
    
    elements
    {
        dataitem(HR_Employee; "HR Employee")
        {
            column(No; "No.")
            {
            }
            column(First_Name; "First Name")
            {
            }
            column(Middle_Name; "Middle Name")
            {
            }
            column(Last_Name; "Last Name")
            {
            }
            column(User_ID; "User ID")
            {
            }
            column(Department_Code; "Department Code")
            {
            }
            column(Disabled; Disabled)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
