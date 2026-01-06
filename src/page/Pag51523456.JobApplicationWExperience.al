page 51523456 "Job Application W. Experience"
{
    AutoSplitKey = true;
    PageType = List;
    SourceTable = "Job Application Experience";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Position;Rec.Position)
                {
                }
                field("Institution/Company";Rec."Institution/Company")
                {
                }
                field(Responsibility;Rec.Responsibility)
                {
                }
                field("From Date";Rec."From Date")
                {
                }
                field("To Date";Rec."To Date")
                {
                }
                field("Is Current Employer";Rec."Is Current Employer")
                {
                }
            }
        }
    }

    actions
    {
    }
}

