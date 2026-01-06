query 51523014 "Exams_Students_Query"
{
    Caption = 'Exams_Students_Query';
    QueryType = Normal;

    elements
    {
        dataitem(Exam_Results; "Exam Results")
        {
            column(Programme; Programme)
            {
            }
            column(Stage; Stage)
            {
            }
            column(Unit; Unit)
            {
            }
            column(Semester; Semester)
            {
            }
            column(Score; Score)
            {
            }
            column(Exam; Exam)
            {
            }
            column(ExamType; ExamType)
            {
            }
            column(Student_No; "Student No.")
            {
            }
            column(UserID; UserID)
            {
            }
            column(Last_Edited_By; "Last Edited By")
            {
            }
            column(Cancelled; Cancelled)
            {
            }
            column(Reg_Transaction_ID; "Reg. Transaction ID")
            {
            }
            dataitem(Student_Units; "Student Units")
            {
                DataItemLink = "Student No." = Exam_Results."Student No.", "Reg. Transacton ID" = Exam_Results."Reg. Transaction ID";

                column(Campus; Campus)
                {
                }
                column(Student_Type; "Student Type")
                {
                }
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
