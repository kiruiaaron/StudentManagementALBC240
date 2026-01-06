page 51523434 "Club Information"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Club Information";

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

