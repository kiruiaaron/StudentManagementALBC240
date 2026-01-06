

page 51523603 "Memo Categories"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Memo Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Category Code"; Rec."Category Code")
                {
                }
                field("Category Name"; Rec."Category Name")
                {
                }
                field("Away Permission"; Rec."Away Permission")
                {
                }
            }
        }
    }

    actions
    {
    }
}

