page 51523244 "Vendor Selection"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Vendor Selection";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Vendor No"; Rec."Vendor No")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field(Email; Rec.Email)
                {
                    ExtendedDatatype = EMail;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("View RFQ")
            {
                Image = ViewOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    /*   CLEAR(PurchaseQuote);
                      PurchaseHeader.RESET;
                      PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Quote);
                      PurchaseHeader.SETRANGE("No.", Rec."Quote No");
                      PurchaseQuote.SETTABLEVIEW(PurchaseHeader);
                      PurchaseQuote.RUN; *///todo
                end;
            }
            action("Print RFQ")
            {
                Image = PrintDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CLEAR(PurchaseQuoteRpt);
                    PurchaseHeader.RESET;
                    PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::Quote);
                    PurchaseHeader.SETRANGE("No.", Rec."Quote No");
                    PurchaseQuoteRpt.SETTABLEVIEW(PurchaseHeader);
                    PurchaseQuoteRpt.RUN;
                end;
            }
        }
    }

    var
     //todo  PurchaseQuote: Page "Purchase Quote";
        PurchaseHeader: Record 38;
        PurchaseQuoteRpt: Report 404;
}

