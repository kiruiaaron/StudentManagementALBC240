query 51523023 "Semester List"
{
    Caption = 'Semester List';
    QueryType = Normal;
    
    elements
    {
        dataitem(Semester; Semester)
        {
            column("Code"; "Code")
            {
            }
            column(Description; Description)
            {
            }
            column(From; From)
            {
            }
            column("To"; "To")
            {
            }
            column(Current_Semester;"Current Semester")
            {
            }
            column(Academic_Year;"Academic Year")
            {
            }
            column(Sign_Nominal_From;"Sign Nominal From")
            {
            }
            column(Sign_Nominal_To;"Sign Nominal To")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
