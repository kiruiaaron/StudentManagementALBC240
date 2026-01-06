page 51523327 "Students Project Supervisor"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Students Project Supervisor";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No"; Rec."Student No")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Unit Code"; Rec."Unit Code")
                {
                }
                field("Supervisor No";Rec."Supervisor No")
                {
                }
                field("Supervisor Name";Rec."Supervisor Name")
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(RegID; Rec.RegID)
                {
                }
                field("Date Registered"; Rec."Date Registered")
                {
                }
            }
        }
    }

    actions
    {
    }
}

