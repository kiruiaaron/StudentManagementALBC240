
page 51523363 "Applicant Work Experience"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Applicant Experience";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Position Code";Rec."Position Code")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Institution/Company";Rec."Institution/Company")
                {
                }
                field("From Date"; Rec."From Date")
                {
                }
                field("To Date"; Rec."To Date")
                {
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
            }
        }
    }

    actions
    {
    }
}

