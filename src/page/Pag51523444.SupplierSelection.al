

page 51523444 "Supplier Selection"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Supplier Selection";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Supplier Name"; Rec."Supplier Name")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Invited; Rec.Invited)
                {
                }
                field(Comments; Rec.Comments)
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
            }
        }
    }

    actions
    {
    }
}

