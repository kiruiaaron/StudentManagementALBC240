

page 51523681 "Probation Comptency Lines"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Probation Competency Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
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

