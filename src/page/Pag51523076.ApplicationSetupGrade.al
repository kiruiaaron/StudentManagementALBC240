

page 51523076 "Application Setup Grade"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Application Setup Grade";
    SourceTableView = SORTING(Points)
                      ORDER(Descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Grade; Rec.Grade)
                {
                }
                field(Points; Rec.Points)
                {
                }
            }
        }
    }

    actions
    {
    }
}

