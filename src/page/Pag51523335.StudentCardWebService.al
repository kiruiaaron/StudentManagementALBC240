page 51523335 StudentCardWebService
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                field("Allow Entrance From"; Rec."Allow Entrance From")
                {
                }
                field("Allow Entrance To"; Rec."Allow Entrance To")
                {
                }
                // field("ID No"; Rec."ID No")
                // {
                // }//todo
            }
        }
    }

    actions
    {
    }
}

