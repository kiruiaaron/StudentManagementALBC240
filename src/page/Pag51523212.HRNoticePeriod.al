
page 51523212 "HR Notice Period"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Notice Period";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Caption = 'Notice Period';
                }
            }
        }
    }

    actions
    {
    }
}

