
page 51523271 "Exemptions List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Exemption Codes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Stage; Rec.Stage)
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
        area(creation)
        {
            action("Exemption Lines")
            {
                Image = Line;
                RunObject = Page "Units Exemption Lines";
               //TODO RunPageLink = "Line No"=FIELD(Code);
            }
        }
    }
}

