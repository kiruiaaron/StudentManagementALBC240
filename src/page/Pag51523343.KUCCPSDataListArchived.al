page 51523343 "KUCCPS Data List-Archived"
{
    AutoSplitKey = true;
    CardPageID = "KUCCPS Data-Archived";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "KUCCPS Data";
    SourceTableView = WHERE(Archive = FILTER(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Desciption; Rec.Desciption)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Archive; Rec.Archive)
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
       //todo ImportHELBData: XMLport "51523013";
}

