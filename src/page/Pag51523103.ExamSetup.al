
page 51523103 "Exam Setup"
{
    Caption = 'Exam Setup';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Exams Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Category; Rec.Category)
                {
                }
                field(Code; Rec.Code)
                {
                }
                field(Desription; Rec.Desription)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Max. Score"; Rec."Max. Score")
                {
                }
                field("% Contrib. Final Score"; Rec."% Contrib. Final Score")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Closed; Rec.Closed)
                {
                }
                field(Department; Rec.Department)
                {
                }
            }
        }
    }

    actions
    {
    }
}

