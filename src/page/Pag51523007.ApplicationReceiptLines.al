

page 51523007 "Application Receipt Lines"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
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

