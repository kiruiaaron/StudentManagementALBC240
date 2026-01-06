query 51523031 InitiativeAndResponsibleQuery
{
    Caption = 'InitiativeAndResponsibleQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Initiative_and_Responsible;"Initiative and Responsible")
        {
            column(Key_Department_Goal;"Key Department Goal")
            {
            }
            column(Line_No;"Line No")
            {
            }
            column(FromSameDepartment; FromSameDepartment)
            {
            }
            column(Responsible; Responsible)
            {
            }
            column(Initiative; Initiative)
            {
            }
            column(Departmental_Comments;"Departmental Comments")
            {
            }
            column(Initiative_Status;"Initiative Status")
            {
            }
            column(Appraisal_No_;"Appraisal No.")
            {
            }
            column(Deparment_Code;"Deparment Code")
            {
            }
            column(Period_Performance;"Period Performance")
            {
            }
            column(YTD_Target;"YTD Target")
            {
            }
            column(Cummulative_Perfomance;"Cummulative Perfomance")
            {
            }
            column(Quarter_Variance;"Quarter Variance")
            {
            }
            column(Performance_Score;"Performance Score")
            {
            }
            column(Weighted_Score;"Weighted Score")
            {
            }
            column(Evidence_MOV;"Evidence/MOV")
            {
            }
            column(Actual_Performance;"Actual Performance")
            {
            }
            column(Target_Entry_No;"Target Entry No")
            {
            }
            column(Target_for_Period;"Target for Period")
            {
            }
            column(YTD_Variance;"YTD Variance")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
