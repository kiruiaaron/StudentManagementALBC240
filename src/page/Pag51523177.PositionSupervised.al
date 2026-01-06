page 51523177 "Position Supervised"
{
    PageType = ListPart;
    SourceTable = "Position Supervised";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Position Supervised"; Rec."Position Supervised")
                {
                    Caption = 'Job ID';
                }
                field(Description; Rec.Description)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
    }
}

