
page 51523201 "Contract Types"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Contract Types";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Contract; Rec.Contract)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Entitled Leave Days Per Month"; Rec."Entitled Leave Days Per Month")
                {
                }
            }
        }
    }

    actions
    {
    }
}

