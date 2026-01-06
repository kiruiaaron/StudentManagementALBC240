page 51523239 "Academic Year List"
{
    CardPageID = "Academic Year Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Academic Year";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(From; Rec.From)
                {
                }
                field("To"; Rec."To")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Application_deadlines)
            {
                Image = Info;
                Promoted = true;
               // RunObject = Page 52017728;
              //  RunPageLink = Field1 = FIELD(Code);
            }
            action("Academic Year Schedule")
            {
                Image = CalendarMachine;
                Promoted = true;
                PromotedIsBig = true;
              //  RunObject = Page 52017710;
              //todo  RunPageLink = Field1 = FIELD(Code);
            }
        }
    }

    trigger OnInit()
    begin
        CurrPage.LOOKUPMODE := TRUE;
    end;
}

