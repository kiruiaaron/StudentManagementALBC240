

page 51523579 "Department Key Perf Ind"
{
    PageType = ListPart;
    SourceTable = "Departmental Key Perform Ind";


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                }
                field("Line No"; Rec."Line No")
                {
                }
                field("Department Goal"; Rec."Department Goal")
                {
                }
                field("Key Performance Indicator"; Rec."Key Performance Indicator")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field(Target; Rec.Target)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Appraisal Type"; Rec."Appraisal Type")
                {
                }
                field("Appraisal Period"; Rec."Appraisal Period")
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
                field("Weighted Score"; Rec."Weighted Score")
                {
                }
                field("Performance Score"; Rec."Performance Score")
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
                //todo RunPageLink = "Key Department Goal"=FIELD("Line No");
            }
        }
    }
}

