
page 51523089 Religions1
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Religions;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Religion; Rec.Religion)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
    }
}

