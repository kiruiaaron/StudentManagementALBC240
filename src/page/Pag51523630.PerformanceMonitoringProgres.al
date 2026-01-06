

page 51523630 "Performance Monitoring Progres"
{
    PageType = ListPart;
    SourceTable = "Initiative and Responsible";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Key Department Goal"; Rec."Key Department Goal")
                {
                }
                field("Line No"; Rec."Line No")
                {
                }
                field(Initiative; Rec.Initiative)
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Target for Period"; Rec."Target for Period")
                {
                }
                field("YTD Target"; Rec."YTD Target")
                {
                }
                field("Cummulative Perfomance"; Rec."Cummulative Perfomance")
                {
                }
                field("Quarter Variance"; Rec."Quarter Variance")
                {
                }
                field("YTD Variance"; Rec."YTD Variance")
                {
                }
                field("Period Performance"; Rec."Period Performance")
                {
                }
                field("Target Entry No"; Rec."Target Entry No")
                {
                }
                field(Target; Rec.Target)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Course Reg F&unctions")
            {
                Caption = 'Course Reg F&unctions';
                Image = "Action";
                // separator()
                // {
                // }
            }
            action("Initiative and Responsible")
            {
                Caption = 'Initiative and Responsible';
                Image = ResourceSkills;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Initiative and Responsible";
                //todo  RunPageLink = "Key Department Goal"=FIELD("Line No");
            }
        }
    }
}

