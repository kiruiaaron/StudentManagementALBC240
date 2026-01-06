query 51523005 ProgrammeList
{
    Caption = 'ProgrammeList';
    QueryType = Normal;
    
    elements
    {
        dataitem(Programme; Programme)
        {
            column(Description; Description)
            {
            }
            column("Code"; "Code")
            {
            }
            column(KCAU_Programme;"KCAU Programme")
            {
            }
            column(Category; Category)
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
