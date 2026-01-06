query 51523015 "Exam Category"
{
    Caption = 'Exam Category';
    QueryType = Normal;
    
    elements
    {
        dataitem(Exam_Category;"Exam Category")
        {
            column("Code"; "Code")
            {
            }
            column(Block_Results_Entry;"Block Results Entry")
            {
            }
            column(Block_Results_Viewing;"Block Results Viewing")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
