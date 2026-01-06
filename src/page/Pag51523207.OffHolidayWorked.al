
page 51523207 "Off/Holiday Worked"
{
    PageType = ListPart;
    SourceTable = "Employee Off/Holidays";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                }
                field(Approved; Rec.Approved)
                {
                }
            }
        }
    }

    actions
    {
    }
}

