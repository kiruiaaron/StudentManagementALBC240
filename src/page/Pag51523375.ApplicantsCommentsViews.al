page 51523375 "Applicants Comments/Views"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Applicants Comments/Views";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                }
                field("Views/Comments";Rec."Views/Comments")
                {
                }
            }
        }
    }

    actions
    {
    }
}

