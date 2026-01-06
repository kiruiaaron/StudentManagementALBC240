
page 51523062 "Supp Exam Time Table"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Time Table";
    SourceTableView = WHERE("Time Table Type"=CONST(Supplimentary));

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
                field(Period; Rec.Period)
                {
                }
                field("Day of Week"; Rec."Day of Week")
                {
                }
                field("Day Filter"; Rec."Day Filter")
                {
                }
                field("Lecture Room"; Rec."Lecture Room")
                {
                }
                field("Date Filter"; Rec."Date Filter")
                {
                }
                field(Class; Rec.Class)
                {
                }
                field("No. Of Hours"; Rec."No. Of Hours")
                {
                }
                field(Lecturer; Rec.Lecturer)
                {
                }
                field("Unit Class"; Rec."Unit Class")
                {
                }
                field(Exam; Rec.Exam)
                {
                }
                field("Exam Date"; Rec."Exam Date")
                {
                }
                field(Released; Rec.Released)
                {
                }
                field("Full Time/Part Time"; Rec."Full Time/Part Time")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field("Programme Option"; Rec."Programme Option")
                {
                }
                field("Room Type"; Rec."Room Type")
                {
                }
                field("Time Table Type"; Rec."Time Table Type")
                {
                }
                field("Unit Description"; Rec."Unit Description")
                {
                }
                field("Lecturer Name"; Rec."Lecturer Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

