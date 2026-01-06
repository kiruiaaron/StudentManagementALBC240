query 51523018 ProjectSupervisors
{
    Caption = 'ProjectSupervisors';
    QueryType = Normal;

    elements
    {
        dataitem(HR_Employee; "HR Employee")
        {
            column(No; "No.")
            {
            }
            column(First_Name; "First Name")
            {
            }
            column(Middle_Name; "Middle Name")
            {
            }
            column(Last_Name; "Last Name")
            {
            }
            column(Department_Code; "Department Code")
            {
            }
            dataitem(Students_Project_Supervisor; "Students Project Supervisor")
            {
                DataItemLink = "Supervisor No" = HR_Employee."No.";
                column(Supervisor_No; "Supervisor No")
                {
                }
                column(Programme; Programme)
                {
                }
                column(Stage; Stage)
                {
                }
                column(Semester; Semester)
                {
                }
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
