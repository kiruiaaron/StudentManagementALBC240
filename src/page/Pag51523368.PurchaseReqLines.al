

page 51523368 PurchaseReqLines
{
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Req Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Selected; Rec.Selected)
                {
                }
                field("No."; Rec."No.")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Type No."; Rec."Type No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Purpose; Rec.Purpose)
                {
                }
                field(Qty; Rec.Qty)
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field(Specification; Rec.Specification)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        PurchaseReqLine: Record "Purchase Req Line";
        RFQLines: Record "RFQ Lines";
        Lineno: Integer;
        RFQLines2: Record "RFQ Lines";
    begin
    end;

    var
        RFQNO: Code[20];

    procedure GETRFQ(lRfqno: Code[20])
    begin
        RFQNO := lRfqno;
    end;

    procedure SetSelection(var PurchaseReqLine: Record "Purchase Req Line")
    begin
        CurrPage.SETSELECTIONFILTER(PurchaseReqLine);
    end;
}

