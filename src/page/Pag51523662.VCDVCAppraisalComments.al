

page 51523662 "VC_DVC Appraisal Comments"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Appraisal VC Comments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Text; Rec.Text)
                {
                }
                field(Deparment; Rec.Deparment)
                {
                }
            }
        }
    }

    actions
    {
    }
}

