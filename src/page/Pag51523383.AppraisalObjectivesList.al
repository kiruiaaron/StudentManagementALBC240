page 51523383 "Appraisal Objectives List"
{
    CardPageID = "Employee Appraisal ObjectivesC";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Appraisal Qualitative Lines";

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
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                }
                field("Qualitative Goal"; Rec."Qualitative Goal")
                {
                }
                // field("No. Supervised (In-Directly)"; Rec."No. Supervised (In-Directly)")
                // {
                // }//todo
                // field("Job ID"; Rec."Job ID")
                // {
                // }//todo
                // field("Agreement With Rating"; Rec."Agreement With Rating")
                // {
                // }//todo
                // field("General Comments"; Rec."General Comments")
                // {
                // }//todo
                field("Review Comments/ Achievements"; Rec."Review Comments/ Achievements")
                {
                }
                // field(Rating; Rec.Rating)
                // {
                // }//todo
                // field("Rating Description"; Rec."Rating Description")
                // {
                // }//todo
                field("Appraisal Type"; Rec."Appraisal Type")
                {
                }
                field("Appraiser's Comments"; Rec."Appraiser's Comments")
                {
                }
                field("Appraisee's comments"; Rec."Appraisee's comments")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Appraisal Heading Type"; Rec."Appraisal Heading Type")
                {
                }
                field("Appraisal Header"; Rec."Appraisal Header")
                {
                }
                field(Bold; Rec.Bold)
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                // field("Objective No"; Rec."Objective No")
                // {
                // }//todo
                field(Dropped; Rec.Dropped)
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

