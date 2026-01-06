page 51523006 "Application Form Employment"
{
    PageType = ListPart;
    SourceTable = "Application Form Employment";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Organisation; Rec.Organisation)
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                }
                field(Duration; Rec.Duration)
                {
                }
            }
        }
    }

    actions
    {
    }
}

