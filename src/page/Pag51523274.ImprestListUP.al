

page 51523274 "Imprest List UP"
{
    CardPageID = "Imprest Request Card";
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Imprest Header";
    SourceTableView = WHERE(Status = FILTER('Open | Pending Approval|Released'));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field(Payee; Rec.Payee)
                {
                }
                field("Total Net Amount"; Rec."Total Net Amount")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

        //SETFILTER("Requested By",'=%1',USERID);
        //TODO Rec.SETFILTER("No of Approvals", '=%1', USERID);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        /*IF CloseAction = ACTION::LookupOK THEN
            LookupOKOnPush;*/

    end;
}

