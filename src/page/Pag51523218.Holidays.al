page 51523218 Holidays
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Holidays;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

