
page 51523197 "Appointment Checklist"
{
    PageType = ListPart;
    SourceTable = "HR Appointment Checklist";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Item; Rec.Item)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Signed; Rec.Signed)
                {
                }
            }
        }
    }

    actions
    {
    }
}

