
page 51523312 "Succession Requirements"
{
    PageType = ListPart;
    SourceTable = "HR Company or Other Training";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Course Title";Rec."Course Title")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Approved; Rec.Approved)
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

