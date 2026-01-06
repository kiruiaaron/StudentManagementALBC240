query 51523013 GeneralSetupQuery
{
    Caption = 'GeneralSetupQuery';
    QueryType = Normal;
    
    elements
    {
        dataitem(General_Set_Up;"General Set-Up")
        {
            column(Min_Allowed_Fee_Balance;"Min Allowed Fee Balance")
            {
            }
            column(Govt_Sponsored_Intake_Start;"Govt Sponsored Intake Start")
            {
            }
            column(Max__Students_Per_Supervisor;"Max. Students Per Supervisor")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
