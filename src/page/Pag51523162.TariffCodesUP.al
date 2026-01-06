

page 51523162 "Tariff Codes UP"
{
    DeleteAllowed = false;
    Editable = true;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Tariff Codes q";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(Percentage; Rec.Percentage)
                {
                }
                field("G/L Account"; Rec."G/L Account")
                {
                }
            }
        }
    }

    actions
    {
    }
}

