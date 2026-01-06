
page 51523217 "Leave Types"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Types";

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
                field(Days; Rec.Days)
                {
                }
                field("Unlimited Days"; Rec."Unlimited Days")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field(Balance; Rec.Balance)
                {
                }
                field("Max Carry Forward Days"; REC."Max Carry Forward Days")
                {
                }
                field("Inclusive of Holidays"; Rec."Inclusive of Holidays")
                {
                }
                field("Inclusive of Saturday"; Rec."Inclusive of Saturday")
                {
                }
                field("Inclusive of Sunday"; Rec."Inclusive of Sunday")
                {
                }
                field("Off/Holidays Days Leave"; Rec."Off/Holidays Days Leave")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        CurrPage.LOOKUPMODE := TRUE;
    end;
}

