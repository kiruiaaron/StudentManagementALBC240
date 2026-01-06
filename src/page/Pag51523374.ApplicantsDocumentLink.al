page 51523374 "Applicants Document Link"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Applicants Document Link";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Description";Rec."Document Description")
                {
                }
                field("Document Link";Rec."Document Link")
                {
                }
            }
        }
    }

    actions
    {
    }
}

