
page 51523094 "Unit Exceptions"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Unit Exceptions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Programme; Rec.Programme)
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Unit; Rec.Unit)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Excemption Group"; Rec."Excemption Group")
                {
                }
            }
        }
    }

    actions
    {
    }
}

