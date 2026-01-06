
page 51523386 "Other Incidents"
{
    PageType = ListPart;
    SourceTable = "Other Incidents";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Incident Date";Rec."Incident Date")
                {
                }
                field(Incident; Rec.Incident)
                {
                }
                field(Comments; Rec.Comments)
                {
                }
            }
        }
    }

    actions
    {
    }
}

