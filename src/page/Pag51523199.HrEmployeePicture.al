page 51523199 "Hr Employee Picture"
{
    Caption = 'Employee Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            field(Picture; Rec.Picture)
            {
            }
        }
    }

    actions
    {
    }
}

