page 51523781 "Staff Clearance Levels"
{
    PageType = List;
    SourceTable = "Staff Clearance Level";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Department;Rec.Department)
                {
                }
                field(Activity;Rec.Activity)
                {
                }
            }
        }
    }

    actions
    {
    }
}

