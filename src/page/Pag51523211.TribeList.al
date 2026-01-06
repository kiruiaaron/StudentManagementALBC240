
page 51523211 "Tribe List"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Tribe;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Tribe; Rec.Tribe)
                {
                }
            }
        }
    }

    actions
    {
    }
}

