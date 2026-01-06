query 51523025 UsersetupQuery
{
    Caption = 'UsersetupQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(UserSetup; "User Setup")
        {
            column(UserID; "User ID")
            {
            }
            column(Employee_ID;"Employee ID")
            {
            }
            column(Approver_ID;"Approver ID")
            {
            }
            column(E_Mail;"E-Mail")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
