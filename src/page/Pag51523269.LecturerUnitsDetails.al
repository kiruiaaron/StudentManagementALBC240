
page 51523269 "Lecturer Units Details"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Lecturers Units";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Programme; Rec.Programme)
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Unit; Rec.Unit)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("No. Of Hours"; Rec."No. Of Hours")
                {
                }
                field("No. Of Hours Contracted"; Rec."No. Of Hours Contracted")
                {
                }
                field("Available From"; Rec."Available From")
                {
                }
                field("Available To"; Rec."Available To")
                {
                }
            }
        }
    }

    actions
    {
    }
}

