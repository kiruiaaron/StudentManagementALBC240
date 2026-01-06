page 51523749 "Unit Campus"
{
    PageType = List;
    SourceTable = "Unit Campus";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

