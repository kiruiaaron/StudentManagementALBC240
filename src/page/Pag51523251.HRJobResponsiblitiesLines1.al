

page 51523251 "HR Job Responsiblities Lines1"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Job Responsiblities";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Remarks; Rec.Remarks)
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

