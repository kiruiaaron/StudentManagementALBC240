page 51523248 "Salary Scale"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Salary Steps";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Step Code";Rec."Step Code")
                {
                }
                field("Category code";Rec."Category code")
                {
                }
                field("Basic amount";Rec."Basic amount")
                {
                }
                field(Increment;Rec.Increment)
                {
                }
                field("House allowance";Rec."House allowance")
                {
                }
            }
        }
    }

    actions
    {
    }
}

