
page 51523233 "Bracket Tables"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Bracket Tables";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Bracket Code"; Rec."Bracket Code")
                {
                }
                field("Bracket Description"; Rec."Bracket Description")
                {
                }
                field("Effective Starting Date"; Rec."Effective Starting Date")
                {
                }
                field("Effective End Date"; Rec."Effective End Date")
                {
                }
                field(Annual; Rec.Annual)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Brackets)
            {
                Caption = 'Brackets';
                Image = "Action";
                Promoted = true;
                RunObject = Page "Tax Table";
                RunPageLink = "Table Code" = FIELD("Bracket Code");
            }
        }
    }
}

