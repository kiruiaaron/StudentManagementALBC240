
page 51523292 Advertising
{
    PageType = ListPart;
    SourceTable = Advertising;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Advertising Media";Rec."Advertising Media")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
            }
        }
    }

    actions
    {
    }
}

