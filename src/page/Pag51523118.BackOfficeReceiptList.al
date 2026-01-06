

page 51523118 "Back Office Receipt List"
{
    CardPageID = "Back Office Receipts";
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Receipts;
    SourceTableView = WHERE(Posted = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                }
                field("Cheque Type"; Rec."Cheque Type")
                {
                }
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field("Received From"; Rec."Received From")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                }
                field("Cheque No"; Rec."Cheque No")
                {
                }
                field("Cheque Date"; Rec."Cheque Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

