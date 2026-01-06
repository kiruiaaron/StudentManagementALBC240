query 51523032 ProbationPerfEvaluationQuery
{
    Caption = 'ProbationPerfEvaluationQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(Probation_Perf_Evaluation;"Probation Perf Evaluation")
        {
            column(Line_No;"Line No")
            {
            }
            column(Appraisal_No;"Appraisal No")
            {
            }
            column(Appraisal_Period;"Appraisal Period")
            {
            }
            column(Agreed_Performance_Targets;"Agreed Performance Targets")
            {
            }
            column(Measure; Measure)
            {
            }
            column(Goals_Description;"Goals Description")
            {
            }
            column(Weighting; "Weighting(%)")
            {
            }
            column(Review_Comments__Achievements;"Review Comments/ Achievements")
            {
            }
            column(Performance_Ratings;"Performance Ratings(%)")
            {
            }
            column(Appraisal_Type;"Appraisal Type")
            {
            }
            column(Appraisal_Heading_Type;"Appraisal Heading Type")
            {
            }
            column(Employee_No;"Employee No")
            {
            }
            column(Area_of_Improvement;"Area of Improvement")
            {
            }
            column(Average_Rating;"Average Rating(%)")
            {
            }
            column(Actual_Performance;"Actual Performance")
            {
            }
            column(Supervisor_Rating;"Supervisor Rating(%)")
            {
            }
            column(Self_Rating;"Self Rating(%)")
            {
            }
            column(Weighted_Ratings;"Weighted Ratings(%)")
            {
            }
            column(Strategic_Perspective;"Strategic Perspective")
            {
            }
            column(Self_Assessment;"Self-Assessment")
            {
            }
            column(Supervisor_Assessment;"Supervisor Assessment")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
