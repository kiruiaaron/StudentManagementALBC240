page 51523357 "Recruitment Stages"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Recruitment Stages";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Recruitement Stage";Rec."Recruitement Stage")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Failed Response Templates";Rec."Failed Response Templates")
                {
                }
                field("Passed Response Templates";Rec."Passed Response Templates")
                {
                }
            }
        }
    }

    actions
    {
    }
}

