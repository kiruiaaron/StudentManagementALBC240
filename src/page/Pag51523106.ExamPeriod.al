page 51523106 "Exam Period"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Exam Periods";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(DeadLine; Rec.DeadLine)
                {
                }
                field("Current Period"; Rec."Current Period")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
            }
        }
    }

    actions
    {
    }
}

