

page 51523123 "Cash Payment Lines"
{
    PageType = ListPart;
    SourceTable = "Payment Line";
    SourceTableView = WHERE(Posted = CONST(false),
                           "Payment Type" = CONST("Petty Cash"),
                            Status = FILTER(<> Cancelled));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                }
                field("Paying Mobile No."; Rec."Paying Mobile No.")
                {
                }
                field("VAT Rate"; Rec."VAT Rate")
                {
                }
                field("Retention Code"; Rec."Retention Code")
                {
                }
                field("Withholding Tax Code"; Rec."Withholding Tax Code")
                {
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                }
                field("Withholding Tax Amount"; Rec."Withholding Tax Amount")
                {
                }
                field("Retention  Amount"; Rec."Retention  Amount")
                {
                }
                field("Net Amount"; Rec."Net Amount")
                {
                }
                field("Apply to ID"; Rec."Apply to ID")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Check Line Budget")
            {
                Caption = 'Check Line Budget';

                trigger OnAction()
                begin
                    "G/L Vote".RESET;
                    "G/L Vote".SETFILTER("G/L Vote"."No.", Rec."Account No.");
                    //todo  "G/L Vote".SETFILTER("G/L Vote"."Department Filter", Rec."Shortcut Dimension 2 Code");
                    // IF "G/L Vote".FIND('-') THEN
                    REPORT.RUN(50129, TRUE, TRUE, "G/L Vote");
                end;
            }
        }
    }

    var
        RecPayTypes: Record "Receipts and Payment Types";
        TarriffCodes: Record "Tariff Codes q";
        GenJnlLine: Record "Gen. Journal Line";
        DefaultBatch: Record 232;
        LineNo: Integer;
        CustLedger: Record 25;
        CustLedger1: Record 25;
        Amt: Decimal;
        TotAmt: Decimal;
        ApplyInvoice: Codeunit 402;
        VendEntries: Record 25;
        PInv: Record 122;
        VATPaid: Decimal;
        VATToPay: Decimal;
        PInvLine: Record 123;
        VATBase: Decimal;
        "G/L Vote": Record 15;
}

