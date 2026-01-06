
page 51523019 "Admission Form Academic"
{
    PageType = ListPart;
    SourceTable = "Admission Form Academic";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Subject Code"; Rec."Subject Code")
                {
                }
                field(Subject; Rec.Subject)
                {
                }
                field(Grade; Rec.Grade)
                {
                }
            }
        }
    }

    actions
    {
    }
}

