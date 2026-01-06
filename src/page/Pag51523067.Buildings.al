page 51523067 Buildings
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Building;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Building Code"; Rec."Building Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Lecture Room"; Rec."Lecture Room")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Building)
            {
                Caption = 'Building';
                action("")
                {
                    Image = BOM;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Lecture Rooms";
                  //TODO  RunPageLink = "Building Code"=FIELD("Building Code");
                }
            }
        }
    }
}

