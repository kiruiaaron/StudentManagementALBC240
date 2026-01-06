page 51523705 "Space List"
{
    PageType = List;
    SourceTable = Space;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code;Rec.Code)
                {
                }
                field(Name;Rec.Name)
                {
                }
                field(Capacity;Rec.Capacity)
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field(Active;Rec.Active)
                {
                }
            }
        }
    }

    actions
    {
    }
}

