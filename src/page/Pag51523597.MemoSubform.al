

page 51523597 "Memo Subform"
{
    PageType = ListPart;
    SourceTable = "Memo Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Item; Rec.Item)
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("User Employee No."; Rec."User Employee No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
            }
        }
    }

    actions
    {
    }
}

