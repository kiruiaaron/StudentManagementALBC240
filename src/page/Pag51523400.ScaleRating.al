page 51523400 "Scale Rating"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Scale Rating";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Descritption; Rec.Descritption)
                {
                }
                field(Rate; REC.Rate)
                {
                }
            }
        }
    }

    actions
    {
    }
}

