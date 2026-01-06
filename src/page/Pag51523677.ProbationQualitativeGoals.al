

page 51523677 "Probation Qualitative Goals"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Probation Qualitative Goal";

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
            }
            part("Prob Notes Qualitative Goals"; "Prob Notes Qualitative Goals")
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
            part("Prob Notes Factbox"; "Prob Notes Factbox")
            {
                SubPageLink = Code = FIELD(Code);
            }
        }
    }

    actions
    {
    }
}

