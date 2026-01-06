
page 51523210 "Leave Earned To Date"
{
    Editable = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Leave Earned To Date";

    layout
    {
        area(content)
        {
            repeater("Employee Numbers")
            {
                field("Start Date"; Rec."Start Date")
                {
                }
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Leave Type"; Rec."Leave Type")
                {
                }
                field("Date Earned"; Rec."Date Earned")
                {
                }
                field("Maturity Date"; Rec."Maturity Date")
                {
                }
                field("Processed By"; Rec."Processed By")
                {
                }
            }
        }
    }

    actions
    {
    }
}

