
page 51523050 "HELB Data List"
{
    AutoSplitKey = true;
    CardPageID = "HELB Data";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HELB Data";
    SourceTableView = WHERE(Posted = FILTER(false));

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
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
                field("Department Code"; Rec."Department Code")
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

    // var
    //     ImportHELBData: XMLport "51523013";//TODO
}

