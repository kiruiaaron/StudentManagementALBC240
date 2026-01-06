query 51523011 "Exams Setup"
{
    Caption = 'Exams Setup';
    QueryType = Normal;
    
    elements
    {
        dataitem(Exams_Setup;"Exams Setup")
        {
            column(Category; Category)
            {
            }
            column("Code"; "Code")
            {
            }
            column(Desription; Desription)
            {
            }
            column(Max__Score;"Max. Score")
            {
            }
            column(Contrib__Final_Score;"% Contrib. Final Score")
            {
            }
            column("Type"; "Type")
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
