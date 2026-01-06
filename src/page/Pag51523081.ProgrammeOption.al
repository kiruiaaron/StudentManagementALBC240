

page 51523081 "Programme Option"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Programme Options";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Desription; Rec.Desription)
                {
                }
            }
        }
    }

    actions
    {
    }
}

