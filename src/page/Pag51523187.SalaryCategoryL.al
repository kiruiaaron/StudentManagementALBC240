page 51523187 "Salary CategoryL"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Category;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Leave days"; Rec."Leave days")
                {
                }
            }
        }
    }

    actions
    {
    }
}

