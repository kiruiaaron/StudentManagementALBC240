query 51523008 "Payroll Period"
{
    Caption = 'Payroll Period';
    QueryType = Normal;
    
    elements
    {
        dataitem(Payroll_Period;"Payroll Period")
        {
            column(Starting_Date;"Starting Date")
            {
            }
            column(Name; Name)
            {
            }
            column(Closed; Closed)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
