query 51523026 RecordLinks
{
    Caption = 'RecordLinks';
    QueryType = Normal;
    
    elements
    {
        dataitem(Record_Link;"Record Link")
        {
            column(Link_ID;"Link ID")
            {
            }
            column(Record_ID;"Record ID")
            {
            }
            column(URL1; URL1)
            {
            }
            column(Description; Description)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
