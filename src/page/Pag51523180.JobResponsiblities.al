page 51523180 "Job Responsiblities"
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
                field("Job ID"; Rec."Job ID")
                {
                    Editable = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    Caption = 'Responsibilities';
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Grade; Rec.Grade)
                {
                }
            }
        }
    }

    actions
    {
    }
}

