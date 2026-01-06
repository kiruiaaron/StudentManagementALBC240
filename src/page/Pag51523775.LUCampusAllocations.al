page 51523775 "LU Campus Allocations"
{
    Caption = 'Campus Allocations';
    PageType = List;
    SourceTable = "Lecturer Campus Allocation";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Campus Code";Rec."Campus Code")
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

