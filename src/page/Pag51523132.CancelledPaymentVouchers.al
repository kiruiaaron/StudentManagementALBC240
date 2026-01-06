

page 51523132 "Cancelled Payment Vouchers"
{
    DeleteAllowed = false;
    Editable = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Payments Header";
    /* SourceTableView = WHERE("Payment Type" = CONST(Normal),
                            Status = FILTER(5)); *///todo

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Function Name"; Rec."Function Name")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                }
                field("Budget Center Name"; Rec."Budget Center Name")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field(Dim3; Rec.Dim3)
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                }
                field(Dim4; Rec.Dim4)
                {
                }
                field("Pay Mode"; Rec."Pay Mode")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Invoice Currency Code"; Rec."Invoice Currency Code")
                {
                }
                field("Paying Bank Account"; Rec."Paying Bank Account")
                {
                }
                field("Bank Name"; Rec."Bank Name")
                {
                }
                field(Payee; Rec.Payee)
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field(Cashier; Rec.Cashier)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Total Payment Amount"; Rec."Total Payment Amount")
                {
                }
                field("Total VAT Amount"; Rec."Total VAT Amount")
                {
                }
                field("Total Net Amount"; Rec."Total Payment Amount" - Rec."Total Witholding Tax Amount")
                {
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                }
                field("Payment Release Date"; Rec."Payment Release Date")
                {
                }
            }
            part("Payment Lines UP"; "Payment Lines UP")
            {
                SubPageLink = No = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Print/Preview")
            {
                Caption = 'Print/Preview';

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETFILTER("No.", Rec."No.");
                    REPORT.RUN(39005979, TRUE, TRUE, Rec);
                    Rec.RESET;
                end;
            }
            // separator()
            // {
            // }
            action("Re Open")
            {
                Caption = 'Re Open';

                trigger OnAction()
                begin

                    IF CONFIRM('Do you really want to re-open the document?') THEN BEGIN
                        Rec.Status := Rec.Status::Open;
                        Rec.MODIFY;
                    END;
                end;
            }
        }
    }

    var
        PayLine: Record "Payment Line";
        strFilter: Text[250];
        IntC: Integer;
        IntCount: Integer;
        Payments: Record "Payments Header";
        RecPayTypes: Record "Receipts and Payment Types";
        TarriffCodes: Record "Tariff Codes q";
        GenJnlLine: Record "Gen. Journal Line";
        DefaultBatch: Record 232;
        CashierLinks: Record "Cash Office User Template";
        LineNo: Integer;
        Temp: Record "Cash Office User Template";
        JTemplate: Code[10];
        JBatch: Code[10];
        PCheck: Codeunit "Posting Check FP";
        Post: Boolean;
        strText: Text[100];
        PVHead: Record "Payments Header";
        BankAcc: Record 270;
        CheckBudgetAvail: Codeunit "Budgetary Control";
        UserMgt: Codeunit "User Setup Management BR";
        JournlPosted: Codeunit "Journal Post Successful";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        VBank: Record 288;
}

