

page 51523130 "Payment Lines"
{
    PageType = ListPart;
    SourceTable = "Payment Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Document No"; Rec."Document No")
                {
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    Visible = false;
                }
                field(Grouping; Rec.Grouping)
                {
                }
                field("PO/INV No"; Rec."PO/INV No")
                {
                }
                field("Account Type"; Rec."Account Type")
                {
                }
                field("Document Line"; Rec."Document Line")
                {
                    Visible = false;
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                    Visible = false;
                }
                field("Account Name"; Rec."Account Name")
                {
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                }
                field("VAT Code"; Rec."VAT Code")
                {
                }
                field("VAT Rate"; Rec."VAT Rate")
                {
                    Editable = false;
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                    Editable = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    Editable = false;
                }
                field("Withholding Tax Code"; Rec."Withholding Tax Code")
                {
                }
                field("Withholding Tax Amount"; Rec."Withholding Tax Amount")
                {
                }
                field("Retention Code"; Rec."Retention Code")
                {
                }
                field("Retention  Amount"; Rec."Retention  Amount")
                {
                }
                field("Amount With VAT"; Rec."Amount With VAT")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Net Amount"; Rec."Net Amount")
                {
                }
                field("Applies-to Doc. Type1"; Rec."Applies-to Doc. Type1")
                {
                }
                field("Applies-to Doc. No.1"; Rec."Applies-to Doc. No.1")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
            }
        }
    }

    actions
    {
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

    procedure GetDocNo(): Code[20]
    begin
        //EXIT("Inv Doc No");
    end;
}

