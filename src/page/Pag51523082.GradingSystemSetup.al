

page 51523082 "Grading System Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Grading System Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Category; Rec.Category)
                {
                }
                field(Grade; Rec.Grade)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Up to"; Rec."Up to")
                {
                }
                field(Range; Rec.Range)
                {
                }
                field("4.0 Scale Points"; Rec."4.0 Scale Points")
                {
                }
                field(Failed; Rec.Failed)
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

