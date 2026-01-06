

page 51523558 "Payment Vouchers Approved/Paid"
{
    CardPageID = "Payment Voucher Card-Approved";
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payments Header";
   SourceTableView = WHERE("Payment Type"=FILTER(=Normal),
                            Status=FILTER(Released),
                            "Cancellation Remarks"=CONST('Paid'),
                            Posted=CONST(false));
 
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Currency Factor";Rec."Currency Factor")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field(Payee; Rec.Payee)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field(Cashier; Rec.Cashier)
                {
                }
                field("Date Posted"; Rec."Date Posted")
                {
                }
                field("Time Posted";Rec."Time Posted")
                {
                }
                field("Posted By"; Rec."Posted By")
                {
                }
                field(Paid;Rec."Cancellation Remarks")
                {
                }
                field("Total VAT Amount"; Rec."Total VAT Amount")
                {
                }
                field("Total Payment Amount LCY";Rec. "Total Payment Amount LCY")
                {
                }
                field("Total Net Amount"; Rec."Total Net Amount")
                {
                }
                field("Total Payment Amount"; Rec."Total Payment Amount")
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

