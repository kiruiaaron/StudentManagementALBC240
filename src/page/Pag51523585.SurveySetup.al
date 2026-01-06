

page 51523585 "Survey Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Survey Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Survey Code"; Rec."Survey Code")
                {
                }
                field(SurveyUrl; Rec.SurveyUrl)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Created By"; Rec."Created By")
                {
                }
                field("Created Date"; Rec."Created Date")
                {
                }
                field("Activate on Print ExamCard"; Rec."Activate on Print ExamCard")
                {
                }
                field("Active on Course Reg."; Rec."Active on Course Reg.")
                {
                }
                field(Required; Rec.Required)
                {
                }
            }
        }
    }

    actions
    {
    }
}

