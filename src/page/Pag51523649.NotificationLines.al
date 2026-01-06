

page 51523649 "Notification Lines"
{
    AutoSplitKey = true;
    Caption = 'Notification Lines';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Notification Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Text; Rec.Text)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
        }
    }

    trigger OnDeleteRecord(): Boolean
    var
        ReservePurchLine: Codeunit 99000834;
    begin
    end;

    var
        Text000: Label 'Unable to execute this function while in view only mode.';
}

