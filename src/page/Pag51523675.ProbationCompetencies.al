page 51523675 "Probation Competencies"
{
    PageType = ListPart;
    SourceTable = 51523336;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Competency Type";Rec."Competency Type")
                {
                }
                field(Competency;rEC.Competency)
                {
                }
                field(Score;rEC.Score)
                {
                }
                field(Comments;Rec.Comments)
                {
                }
            }
        }
    }

    actions
    {
    }
}

