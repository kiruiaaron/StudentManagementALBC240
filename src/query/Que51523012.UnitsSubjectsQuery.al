query 51523012 UnitsSubjectsQuery
{
    Caption = 'UnitsSubjectsQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Units_Subjects;"Units/Subjects.")
        {
            column("Code"; "Code")
            {
            }
            column(Desription; Desription)
            {
            }
            column(Programme_Code;"Programme Code")
            {
            }
            column(Stage_Code;"Stage Code")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
