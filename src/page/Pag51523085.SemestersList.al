

page 51523085 "Semesters List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Semester;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(From; Rec.From)
                {
                }
                field("To"; Rec."To")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Semester Select"; Rec."Semester Select")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Programme Filter"; Rec."Programme Filter")
                {
                }
                field("Stage Filter"; Rec."Stage Filter")
                {
                }
                field("Intake Filter"; Rec."Intake Filter")
                {
                }
                field("Campus Filter"; Rec."Campus Filter")
                {
                }
                field("Programme Category"; Rec."Programme Category")
                {
                }
                field("Current Semester"; Rec."Current Semester")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
                field("Semester Numbering"; Rec."Semester Numbering")
                {
                }
                field("Covid Grading System"; Rec."Covid Grading System")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Card)
            {
                Image = card;
                RunObject = Page "Semester Card";
                RunPageLink = Code = FIELD(Code);
            }
        }
    }
}

