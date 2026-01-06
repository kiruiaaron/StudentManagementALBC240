

page 51523156 "Cash Office Setup UP"
{
    PageType = Card;
    SourceTable = "Cash Office Setup";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Normal Payments No"; Rec."Normal Payments No")
                {
                    Caption = 'Payment Voucher';
                }
                field("Cheque Reject Period"; Rec."Cheque Reject Period")
                {
                }
                field("Petty Cash Payments No"; Rec."Petty Cash Payments No")
                {
                }
                field("Current Budget"; Rec."Current Budget")
                {
                }
                field("Current Budget Start Date"; Rec."Current Budget Start Date")
                {
                }
                field("Current Budget End Date"; Rec."Current Budget End Date")
                {
                }
                field("Bank Deposit No."; Rec."Bank Deposit No.")
                {
                }
                field("InterBank Transfer No."; Rec."InterBank Transfer No.")
                {
                }
                field("Surrender Template"; Rec."Surrender Template")
                {
                }
                field("Surrender  Batch"; Rec."Surrender  Batch")
                {
                }
                field("Receipts No"; Rec."Receipts No")
                {
                }
                field("Cashier Transfer Nos"; Rec."Cashier Transfer Nos")
                {
                }
                field("Default Bank Deposit Slip A/C"; Rec."Default Bank Deposit Slip A/C")
                {
                }
                field("Imprest Req No"; Rec."Imprest Req No")
                {
                    Caption = 'Imprest Req No.';
                }
                field("Petty Cash Request Nos"; Rec."Petty Cash Request Nos")
                {
                }
                field("Imprest Surrender No"; Rec."Imprest Surrender No")
                {
                }
                field("PV Template"; Rec."PV Template")
                {
                }
                field("PV  Batch"; Rec."PV  Batch")
                {
                }
                field("Imprest Surrender Folder"; Rec."Imprest Surrender Folder")
                {
                }
            }
        }
    }

    actions
    {
    }
}

