

page 51523680 "Probation Competency Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Probation Competency Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(Competencies; Rec.Competencies)
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field("Competency Type"; Rec."Competency Type")
                {
                }
                field(Level; Rec.Level)
                {
                }
            }
            part("Probation Comptency Lines"; "Probation Comptency Lines")
            {
                SubPageLink = Code = FIELD(Code);
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                Visible = true;
            }
            part("Probation Comptency Fact Box"; "Probation Comptency Fact Box")
            {
                SubPageLink = Code = FIELD(Code);
            }
        }
    }

    actions
    {
    }
}

