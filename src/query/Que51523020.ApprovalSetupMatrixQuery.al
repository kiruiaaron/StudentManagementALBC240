query 51523020 "Approval_Setup_Matrix_Query"
{
    Caption = 'Approval_Setup_Matrix_Query';
    QueryType = Normal;

    elements
    {
        dataitem(Approval_Setup_Matrix; "Approval Setup Matrix")
        {
            column(Department_Code; "Department Code")
            {
            }
            column(User_ID; "User ID")
            {
            }
            column(Email; Email)
            {
            }
            column(HOD_Approver; "HOD Approver")
            {
            }
            column(HOD; HOD)
            {
            }
            dataitem(User_Setup; "User Setup")
            {
                DataItemLink = "User ID" = Approval_Setup_Matrix."User ID";
                column(Employee_ID; "Employee ID")
                {
                }
                dataitem(User; User)
                {
                    DataItemLink = "User Name" = User_Setup."User ID";
                    column(Full_Name; "Full Name")
                    {
                    }
                }
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
