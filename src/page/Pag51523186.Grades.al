
page 51523186 Grades
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Grades;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Grade; Rec.Grade)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Grade Rates")
            {
                Caption = 'Grade Rates';
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page  "Grade Rate";
                RunPageLink = Grade = FIELD(Grade);
            }
        }
    }
}

