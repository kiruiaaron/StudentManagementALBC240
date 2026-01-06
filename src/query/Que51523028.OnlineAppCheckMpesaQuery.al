query 51523028 OnlineAppCheckMpesaQuery
{
    Caption = 'OnlineAppCheckMpesaQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(MPESA; MPESA)
        {
            column(TransID; TransID)
            {
            }
            column(TransAmount; TransAmount)
            {
            }
            column(TransDate; TransDate)
            {
            }
            column(StudentNo; StudentNo)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
