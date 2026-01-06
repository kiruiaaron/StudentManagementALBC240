

page 51523442 "Tender Mandatory Requirements"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Tender Mandatory Requirements";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tender No"; Rec."Tender No")
                {
                }
                field(Specification; Rec.Specification)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(No; Rec.No)
                {
                }
                field(Description; Rec.Description)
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

