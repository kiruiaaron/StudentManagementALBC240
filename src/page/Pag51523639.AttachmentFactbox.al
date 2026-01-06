

page 51523639 "Attachment Factbox"
{
    Caption = 'Attachments';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "File Attachment";
    SourceTableView = WHERE("Is Attached"=FILTER(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {

                    trigger OnDrillDown()
                    begin
                        Showdetails;
                    end;
                }
            }
        }
    }

    actions
    {
    }

    local procedure Showdetails()
    begin
        PAGE.RUN(PAGE::Attachments,Rec);
    end;
}

