
page 51523272 "Units Exemption Lines"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Exemption Code Units";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Programme; Rec.Programme)
                {
                }
                field("Unit Code"; Rec."Unit Code")
                {
                }
                field("Unit Description"; Rec."Unit Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

