

page 51523685 "Item Reorders"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Item Reorder";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Select; Rec.Select)
                {
                }
                field(Code; Rec.Code)
                {
                }
                field(Item; Rec.Item)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                }
                field("Reorder Date"; Rec."Reorder Date")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Memo Requisition"; Rec."Memo Requisition")
                {
                }
            }
        }
    }

    actions
    {
    }
}

