query 51523000 Dimensions
{
    Caption = 'Dimensions';
    QueryType = Normal;
    
    elements
    {
        dataitem(Dimension_Value;"Dimension Value")
        {
            column("Code"; "Code")
            {
            }
            column(Dimension_Code; "Dimension Code")
            {
            }
            column(Name; Name)
            {
            }
            column(Global_Dimension_No; "Global Dimension No.")
            {
            }
            column(Blocked; Blocked)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
