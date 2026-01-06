query 51523016 AllowExamResultsQuery
{
    Caption = 'AllowExamResultsQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Programme_Semesters;"Programme Semesters")
        {
            column(Programme_Code;"Programme Code")
            {
            }
            column(Semester; Semester)
            {
            }
            column(Campus; Campus)
            {
            }
            column(Allow_Online_Results;"Allow Online Results")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
