
page 51523053 "HELB Data List-Archived"
{
    CardPageID = "HELB Data";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HELB Data";
    SourceTableView = WHERE(Posted = FILTER(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Total Amount"; Rec."Total Amount")
                {
                }
                field("Posted Date"; Rec."Posted Date")
                {
                }
                field("Posted Time"; Rec."Posted Time")
                {
                }
                field("Posted By"; Rec."Posted By")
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

