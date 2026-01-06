page 51523069 "Lecturers Units"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable =  "HR Employee";
    SourceTableView = WHERE(Lecturer=CONST(true),
                            Status=CONST(Normal));

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;
                field("No.";Rec."No.")
                {
                }
                field("First Name";Rec."First Name")
                {
                }
                field("Middle Name";Rec."Middle Name")
                {
                }
                field("Last Name";Rec."Last Name")
                {
                }
                field(Initials;Rec.Initials)
                {
                }
                field("ID Number";Rec."ID Number")
                {
                }
                field(Gender;Rec.Gender)
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field(Position;Rec.Position)
                {
                }
                field("Contract Type";Rec."Contract Type")
                {
                }
                field("Date Of Join";Rec."Date Of Join")
                {
                }
                field("Can Assign Project Marks";Rec."Can Assign Project Marks")
                {
                }
            }
            part("Lecturers Units/Subjects";"Lecturers Units/Subjects")
            {
                SubPageLink = Lecturer=FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
    }

    var
        ProgSemesters: Record "Programme Semesters";
}

