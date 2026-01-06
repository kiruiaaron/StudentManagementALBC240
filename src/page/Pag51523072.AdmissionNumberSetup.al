

page 51523072 "Admission Number Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Admissions Number Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Degree; Rec.Degree)
                {
                }
                field("Degree Name"; Rec."Degree Name")
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field(Year; Rec.Year)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Prefix; Rec.Prefix)
                {
                }
            }
        }
    }

    actions
    {
    }
}

