

page 51523010 "Application Receipt Lines1"
{
    PageType = ListPart;
    SourceTable = "Application Receipt Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Charge ID"; Rec."Charge ID")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Apply; Rec.Apply)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
            }
        }
    }

    actions
    {
    }
}

