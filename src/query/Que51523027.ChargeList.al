query 51523027 ChargeList
{
    Caption = 'ChargeList';
    QueryType = Normal;
    
    elements
    {
        dataitem(Charge; Charge)
        {
            column("Code"; "Code")
            {
            }
            column(Description; Description)
            {
            }
            column(Amount; Amount)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
