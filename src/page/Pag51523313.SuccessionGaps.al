
page 51523313 SuccessionGaps
{
    PageType = ListPart;
    SourceTable = "Succession Gaps";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Qualification Type"; Rec."Qualification Type")
                {
                    Editable = false;
                }
                field("Qualification Code"; Rec."Qualification Code")
                {
                }
                field(Qualification; Rec.Qualification)
                {
                }
                field(Priority; Rec.Priority)
                {
                }
            }
        }
    }

    actions
    {
    }
}

