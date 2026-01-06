

page 51523151 "Store Requistion List"
{
    CardPageID = "Approved Store Requisitin Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Store Requistion Header";
    SourceTableView = WHERE(Status = FILTER(<> Posted));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Request date"; Rec."Request date")
                {
                }
                field("Required Date"; Rec."Required Date")
                {
                }
                field("Requester ID"; Rec."Requester ID")
                {
                }
                field("Request Description"; Rec."Request Description")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }
}

