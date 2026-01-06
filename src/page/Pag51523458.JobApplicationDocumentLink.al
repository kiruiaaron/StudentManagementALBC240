

page 51523458 "Job Application Document Link"
{
    AutoSplitKey = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Job Application Document Link";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Description"; Rec."Document Description")
                {
                }
                field("Document Link"; Rec."Document Link")
                {
                }
            }
        }
    }

    actions
    {
    }
}

