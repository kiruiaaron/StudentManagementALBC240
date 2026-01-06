page 51523433 Sports
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Sports;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Descritpion; Rec.Descritpion)
                {
                }
            }
        }
    }

    actions
    {
    }
}

