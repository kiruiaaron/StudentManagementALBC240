

page 51523564 "Grade Rate"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Grade Rate";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Rate Code";Rec."Rate Code")
                {
                }
                field("Rate Description";Rec."Rate Description")
                {
                }
                field("Rate Amount(Nairobi)";Rec."Rate Amount(Nairobi)")
                {
                    Caption = 'Rate Amount-Nairobi';
                }
                field("Rate Amount- Outside Nairobi";Rec."Rate Amount- Outside Nairobi")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
    }
}

