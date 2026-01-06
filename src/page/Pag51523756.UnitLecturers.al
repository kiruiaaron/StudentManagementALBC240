page 51523756 "Unit Lecturers"
{
    PageType = List;
    SourceTable = "Unit Lecturer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Lecturer Code";Rec."Lecturer Code")
                {
                }
                field("Lecturer Name";Rec."Lecturer Name")
                {
                }
                field("Full Time";Rec."Full Time")
                {
                }
                field("Part Time";Rec."Part Time")
                {
                }
                field(Weekend;Rec.Weekend)
                {
                }
                field("Distance Learning";Rec."Distance Learning")
                {
                }
            }
        }
    }

    actions
    {
    }
}

