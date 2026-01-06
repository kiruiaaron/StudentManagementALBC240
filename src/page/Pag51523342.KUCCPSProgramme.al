page 51523342 "KUCCPS Programme"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "KUCCPS Programmes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("KUCCPS Programme Code";Rec."KUCCPS Programme Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("KCA Programme Code"; Rec."KCA Programme Code")
                {
                }
                field("Programme Description";Rec."Programme Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

