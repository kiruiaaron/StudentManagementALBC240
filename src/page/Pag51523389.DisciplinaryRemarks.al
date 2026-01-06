page 51523389 "Disciplinary Remarks"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Disciplinary Remarks";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Remark; Rec.Remark)
                {
                }
                field(Description; Rec.Description)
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

