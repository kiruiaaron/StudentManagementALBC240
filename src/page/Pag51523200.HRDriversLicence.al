
page 51523200 "HR Drivers Licence"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Drivers Licence";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Drivers Licence"; Rec."Drivers Licence")
                {
                }
            }
        }
    }

    actions
    {
    }
}

