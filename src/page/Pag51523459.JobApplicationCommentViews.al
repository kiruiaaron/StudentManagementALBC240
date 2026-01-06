

page 51523459 "Job Application Comment/Views"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Job Applicants Comments/Views";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                }
                field("Views/Comments"; Rec."Views/Comments")
                {
                }
            }
        }
    }

    actions
    {
    }
}

