query 51523022 DisabilityStatusQuery
{
    Caption = 'DisabilityStatusQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Disability_Status;"Disability Status")
        {
            column("Code"; "Code")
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
