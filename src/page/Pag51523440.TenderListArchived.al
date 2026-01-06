

page 51523440 "Tender List-Archived"
{
    CardPageID = "Tender-Archived";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Procurement Request";
    SourceTableView = WHERE("Process Type"=CONST(Tender),
                            Status=FILTER(Archived));

    layout
    {
        area(content)
        {
            repeater(Grooup)
            {
                field(No; Rec.No)
                {
                }
                field(Title; Rec.Title)
                {
                }
                field("Requisition No"; Rec."Requisition No")
                {
                }
                field("Procurement Plan No"; Rec."Procurement Plan No")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Procurement Method"; Rec."Procurement Method")
                {
                }
                field("Return Date"; Rec."Return Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

