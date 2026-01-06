

page 51523668 "Employee Appr Initiatives"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Initiative and Responsible";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No."; Rec."Appraisal No.")
                {
                }
                field("Key Department Goal"; Rec."Key Department Goal")
                {
                }
                field("Line No"; Rec."Line No")
                {
                }
                field(Initiative; Rec.Initiative)
                {
                }
                field("Initiative Status"; Rec."Initiative Status")
                {
                }
                field("Deparment Code"; Rec."Deparment Code")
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
                field(Weight; Rec.Weight)
                {
                }
                field("Period Performance"; Rec."Period Performance")
                {
                }
                field("Actual Performance"; Rec."Actual Performance")
                {
                }
                field("Performance Score"; Rec."Performance Score")
                {
                }
                field("Weighted Score"; Rec."Weighted Score")
                {
                }
            }
        }
    }

    actions
    {
    }
}

