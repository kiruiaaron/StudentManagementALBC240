
page 51523026 "Class allowance for Student"
{
    PageType = CardPart;
    SourceTable = "Students Class Allowed Period";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No"; Rec."Student No")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Allow From"; Rec."Allow From")
                {
                }
                field("Allow To"; Rec."Allow To")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Posted By"; Rec."Posted By")
                {
                }
                field("Fee Balance"; Rec."Fee Balance")
                {
                }
            }
        }
    }

    actions
    {
    }
}

