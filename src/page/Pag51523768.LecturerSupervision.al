page 51523768 "Lecturer-Supervision"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Lecturer-Supervision";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Semester Code";Rec."Semester Code")
                {
                }
                field("Student Name";Rec."Student Name")
                {
                }
                field("Student No.";Rec."Student No.")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Unit Name";Rec."Unit Name")
                {
                }
                field("Lecturer Code";Rec."Lecturer Code")
                {
                }
                field("Lecturer Name";Rec."Lecturer Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

