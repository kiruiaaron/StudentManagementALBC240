
page 51523063 "Days Of Week"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Day Of Week";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Day; Rec.Day)
                {
                }
                field("Start Time"; Rec."Start Time")
                {
                }
                field("End Time"; Rec."End Time")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Hours; Rec.Hours)
                {
                }
                field("No."; Rec."No.")
                {
                }
                field("Programme Filter"; Rec."Programme Filter")
                {
                }
                field("Stage Filter"; Rec."Stage Filter")
                {
                }
                field("Unit Filter"; Rec."Unit Filter")
                {
                }
                field("Semester Filter"; Rec."Semester Filter")
                {
                }
                // field("Lecture Room Filter"; Rec."Lecture Room Filter")
                // {
                // }//todo
                field("Lecture Room Filter"; Rec."Lecture Room Filter")
                {
                }
                field("Student Type"; Rec."Student Type")
                {
                }
                field("Lecturer Filter"; Rec."Lecturer Filter")
                {
                }
                field("Unit Class Filter"; Rec."Unit Class Filter")
                {
                }
                field("Exam Filter"; Rec."Exam Filter")
                {
                }
                field("Department Filter"; Rec."Department Filter")
                {
                }
                field(Exams; Rec.Exams)
                {
                }
                field("Exam No."; Rec."Exam No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

