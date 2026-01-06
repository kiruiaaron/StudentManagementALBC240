page 51523195 Responsibilities
{
    PageType = ListPart;
    SourceTable = "HR Job Responsibilities Lines_";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                }
                field(Responsibility; Rec.Responsibility)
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

