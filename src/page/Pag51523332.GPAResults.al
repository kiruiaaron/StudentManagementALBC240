page 51523332 "GPA Results"
{
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "GPA Results";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No"; Rec."Student No")
                {
                }
                field("Unit Code"; Rec."Unit Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Credit Hours"; Rec."Credit Hours")
                {
                }
                field(Grade; Rec.Grade)
                {
                }
                field(Points; Rec.Points)
                {
                }
                field("Year Option";Rec."Year Option")
                {
                }
                field("Start Period";Rec."Start Period")
                {
                }
                field("End Period";Rec."End Period")
                {
                }
                field("Start Year";Rec."Start Year")
                {
                }
                field("End Year";Rec."End Year")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
            }
        }
    }

    actions
    {
    }
}

