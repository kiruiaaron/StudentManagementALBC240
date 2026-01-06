
page 51523263 "KUCCPS Data List"
{
    AutoSplitKey = true;
    CardPageID = "KUCCPS Data";
   DeleteAllowed = false;
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "KUCCPS Data";
    SourceTableView = WHERE(Archive = FILTER(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field("Default Intake"; Rec."Default Intake")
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
       //TODO ImportHELBData: XMLport "51523013";
}

