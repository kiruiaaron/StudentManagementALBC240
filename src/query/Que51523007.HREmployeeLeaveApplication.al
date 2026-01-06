query 51523007 "HR Employee Leave Application"
{
    Caption = 'HR Employee Leave Application';
    QueryType = Normal;

    elements
    {
        dataitem(Leave_Application;"Leave Application")
        {
            column(Employee_No;"Employee No")
            {
            }
            column(Application_Code;"Application Code")
            {
            }
            column(Leave_Code;"Leave Code")
            {
            }
            column(Days_Applied;"Days Applied")
            {
            }
            column(Return_Date;"Return Date")
            {
            }
            column(Start_Date;"Start Date")
            {
            }
            column(Leave_Status;"Leave Status")
            {
            }
            column(Reliever; Reliever)
            {
            }
            column(Posted; Posted)
            {
            }
            column(HOD_ID;"HOD ID")
            {
            }
            column(Application_Date;"Application Date")
            {
            }
            dataitem(HR_Employee;"HR Employee")
            {

                DataItemLink = "No." = Leave_Application."Employee No";
                column(First_Name;"First Name")
                {
                }
                column(Middle_Name;"Middle Name")
                {
                }
                column(Department_Code; "Department Code")
                {
                }
                column(Last_Name;"Last Name")
                {
                }

                dataitem(Leave_Types;"Leave Types")
            {
                DataItemLink = Code =Leave_Application."Leave Code";

                column(Code;Code)
                {
                }
                column(Description; Description)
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
