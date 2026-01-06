query 51523024 AppraisalFormPageQuery
{
    Caption = 'AppraisalFormPageQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Employee_Appraisal;"Employee Appraisal")
        {
            column(General_Comments;"General Comments")
            {
            }
            column(Appraisal_No;"Appraisal No")
            {
            }
            //TODO column(Employee_Comments;"Employee Comments")
            // {
            // }
            //TODO column(Comments_Dean__Head_of_Campus;"Comments Dean /Head of Campus")
            // {
            // }
            //TODO column(Comments_DVC;"Comments DVC")
            // {
            // }
            //TODO column(HRD_Comments;"HRD Comments")
            // {
            // }
            //TODO column(VC_Comments;"VC Comments")
            // {
            // }
            //TODO column(HOD_Comments;"HOD Comments")
            // {
            // }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
