page 51523198 "HR Asset Return Form"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    RefreshOnActivate = true;
    SourceTable = 5214;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Misc. Article Code"; Rec."Misc. Article Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("From Date"; Rec."From Date")
                {
                }
                field("To Date"; Rec."To Date")
                {
                }
                field("In Use"; Rec."In Use")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
            }
        }
    }

    actions
    {
    }

    procedure refresh()
    begin
        CurrPage.UPDATE(FALSE);
    end;
}

