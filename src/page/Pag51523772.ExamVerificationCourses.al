page 51523772 "Exam Verification Courses"
{
    Editable = false;
    PageType = List;
    SourceTable = "Exam Verification Course";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Semester Code";Rec."Semester Code")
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
                field("Created DateTime";Rec."Created DateTime")
                {
                }
                field("Last Modified DateTime";Rec."Last Modified DateTime")
                {
                }
                field(Verified;Rec.Verified)
                {
                }
                field("Verified By";Rec."Verified By")
                {
                }
            }
        }
    }

    actions
    {
    }
}

