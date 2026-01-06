

page 51523499 "Payment Vouchers Pending Appro"
{
    Caption = 'Payment Vouchers Pending Approval';
    CardPageID = "Payment Voucher Card-Pending";
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payments Header";
    SourceTableView = WHERE("Payment Type"=FILTER(=Normal),
                            Status=FILTER("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Memo No.";Rec."Memo No.")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                }
                field(Payee; Rec.Payee)
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field("Payment Narration"; Rec."Payment Narration")
                {
                }
                field(Cashier; Rec.Cashier)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action(postPv)
                {
                    Caption = 'Post Payment';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        //Post PV Entries
                        CurrPage.SAVERECORD;
                        /*CheckPVRequiredItems;
                        PostPaymentVoucher;*/

                    end;
                }
            }
        }
    }

    var
        Text001: Label 'This Document no %1 has printed Cheque No %2 which will have to be voided first before reposting.';
        Text000: Label 'Do you want to Void Check No %1';
        Text002: Label 'You have selected post and generate a computer cheque ensure that your cheque printer is ready do you want to continue?';
}

