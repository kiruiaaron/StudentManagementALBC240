query 51523010 Programme
{
    Caption = 'Programme';
    QueryType = Normal;
    
    elements
    {
        dataitem(Programme; Programme)
        {
            column("Code"; "Code")
            {
            }
            column(Description; Description)
            {
            }
            column(Programme_Level;"Programme Level")
            {
            }
            column(Faculty; Faculty)
            {
            }
            column(Exam_Category;"Exam Category")
            {
            }
            column(Exam_Department;"Exam Department")
            {
            }
            column(Billing_By;"Billing By")
            {
            }
            column(Min_No__of_Courses;"Min No. of Courses")
            {
            }
            column(Max_No__of_Courses;"Max No. of Courses")
            {
            }
            column(Min_No__of_Courses_GSS;"Min No. of Courses_GSS")
            {
            }
            column(Max_No__of_Courses_GSS;"Max No. of Courses_GSS")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
