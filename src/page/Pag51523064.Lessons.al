page 51523064 Lessons
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Lessons;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Code; Rec.Code)
                {
                }
                field(Descrition; Rec.Descrition)
                {
                }
                field("Start Time"; Rec."Start Time")
                {
                }
                field("End Time"; Rec."End Time")
                {
                }
                field("No Of Hours"; Rec."No Of Hours")
                {
                }
                field("Full Time/Part Time"; Rec."Full Time/Part Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

