query 51523017 "Lecturer_Units"
{
    Caption = 'Lecturer_Units';
    QueryType = Normal;

    elements
    {
        dataitem(HR_Employee; "HR Employee")
        {
            column(No; "No.")
            {
            }
            dataitem(Lecturers_Units; "Lecturers Units")
            {
                DataItemLink = Lecturer = HR_Employee."No.";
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
                column(Unit_Name; "Unit Name")
                {
                }
                column(Lecturer_Name; "Lecturer Name")
                {
                }

            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
