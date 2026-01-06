

page 51523087 "Payment By"
{
    Editable = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payment By";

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
                field("Government Sponsor"; Rec."Government Sponsor")
                {
                }
            }
        }
    }

    actions
    {
    }
}

