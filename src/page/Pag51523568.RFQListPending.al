

page 51523568 "RFQ List Pending"
{
    CardPageID = "RFQ Card";
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RFQ Header";
    SourceTableView = WHERE("App Status"=CONST(Pending));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Your Reference";Rec."Your Reference")
                {
                }
                field("Posting Description"; Rec."Posting Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

