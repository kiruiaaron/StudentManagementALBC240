page 51523491 "Interviews Scale"
{
    AutoSplitKey = true;
    PageType = List;
    SourceTable = "Interview Scale";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No.";Rec."Line No.")
                {
                }
                field(From;Rec.From)
                {
                }
                field("To";Rec."To")
                {
                }
                field(Outcome;Rec.Outcome)
                {
                }
            }
        }
    }

    actions
    {
    }
}

