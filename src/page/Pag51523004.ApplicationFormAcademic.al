page 51523004 "Application Form Academic"
{
    PageType = ListPart;
    SourceTable = "Application Form Academic";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Subject Code"; Rec."Subject Code")
                {
                }
                field(Grade; Rec.Grade)
                {
                }
                field(Points; Rec.Points)
                {
                    Editable = false;
                }
                field(Substitute; Rec.Substitute)
                {
                }
            }
        }
    }

    actions
    {
    }
}

