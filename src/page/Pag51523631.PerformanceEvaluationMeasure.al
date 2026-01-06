

page 51523631 "Performance Evaluation Measure"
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
                field(Initiative; Rec.Initiative)
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Period Performance"; Rec."Period Performance")
                {
                }
                field("Performance Score"; Rec."Performance Score")
                {
                }
                field("Weighted Score"; Rec."Weighted Score")
                {
                }
                field("Evidence/MOV"; Rec."Evidence/MOV")
                {
                }
                field("Line No"; Rec."Line No")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field("Actual Performance"; Rec."Actual Performance")
                {
                }
                field("Target Entry No"; Rec."Target Entry No")
                {
                }
                field(Target; Rec.Target)
                {
                }
                field("YTD Target"; Rec."YTD Target")
                {
                }
                field("Quarter Variance"; Rec."Quarter Variance")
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
                // }//todo
            }
            action("Initiative and Responsible")
            {
                Caption = 'Initiative and Responsible';
                Image = ResourceSkills;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Initiative and Responsible";
                //todo RunPageLink = "Key Department Goal"=FIELD("Line No");
            }
        }
    }
}

