

page 51523682 "Probation Comptency Fact Box"
{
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
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
            }
        }
    }

    actions
    {
    }
}

