

page 51523663 "VC_DVC Reportees"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "VC_DVC_Reportees";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Reportee Deparment"; Rec."Reportee Deparment")
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field("Reportee Deparment Head"; Rec."Reportee Deparment Head")
                {
                }
                field(Responsible; Rec.Responsible)
                {
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                }
                field("No. Of Staff"; Rec."No. Of Staff")
                {
                }
                field("Average Score"; Rec."Average Score")
                {
                }
                field("Dept Rating"; Rec."Dept Rating")
                {
                }
            }
        }
    }

    actions
    {
    }
}

