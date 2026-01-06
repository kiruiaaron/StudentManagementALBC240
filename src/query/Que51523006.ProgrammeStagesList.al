query 51523006 ProgrammeStagesList
{
    Caption = 'ProgrammeStagesList';
    QueryType = Normal;

    elements
    {
        dataitem(Programme_Stages;"Programme Stages")
        {
            column("Code"; "Code")
            {
            }
            column(Programme_Code;"Programme Code")
            {
            }
            column(Fees_Type;"Fees Type")
            {
            }
            column(Time_Table_Stage;"Time Table Stage")
            {
            }
            dataitem(Programme; Programme)
            {
                DataItemLink = Code = Programme_Stages."Programme Code";
                column(Description; Description)
                {
                }
            }

        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
