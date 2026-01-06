page 51523031 "Student Education History"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student Education History";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(From; Rec.From)
                {
                }
                field("To"; Rec."To")
                {
                }
                field(Qualifications; Rec.Qualifications)
                {
                }
                field(Instituition; Rec.Instituition)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
    }
}

