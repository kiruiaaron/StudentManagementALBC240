query 51523004 AllStudentInfo
{
    Caption = 'AllStudentInfo';
    QueryType = Normal;
    
    elements
    {
        dataitem(Customer; Customer)
        {
            column(No; "No.")
            {
            }
            column(Name; Name)
            {
            }
            column(Programme; Programme)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
