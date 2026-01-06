

page 51523500 "Payment Vouchers Approved"
{
    CardPageID = "Payment Voucher Card-Approved";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Payments Header";
    /*  SourceTableView = WHERE("Payment Type" = FILTER(= Normal),
                             Status = FILTER(Released),
                             "Cancellation Remarks" = CONST(<>Paid)); *///todo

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
                field(Payee; Rec.Payee)
                {
                }
                field("On Behalf Of"; Rec."On Behalf Of")
                {
                }
                field(Paid; Rec."Cancellation Remarks")
                {
                }
                field("Total VAT Amount"; Rec."Total VAT Amount")
                {
                }
                field("Total Payment Amount LCY"; Rec."Total Payment Amount LCY")
                {
                }
                field("Total Net Amount"; Rec."Total Net Amount")
                {
                }
                field("Total Payment Amount"; Rec."Total Payment Amount")
                {
                }
                field(Cashier; Rec.Cashier)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Sent to Bank"; Rec."Sent to Bank")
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
                // separator()
                // {
                // }
                action("Send Batch to Bank")
                {
                    Image = SendToMultiple;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PVHead: Record "Payments Header";
                        DBType: Code[10];
                    begin
                        IF NOT (USERID IN ['KCAU\DEVELOPER', 'KCAU\KISATO', 'CBSL\JNAKH']) THEN
                            ERROR('This is under Development');

                        IF CONFIRM(Text003) = TRUE THEN BEGIN

                            CurrPage.SETSELECTIONFILTER(PVHead);
                            PVHead.SETRANGE("Sent to Bank", FALSE);
                            IF PVHead.FIND('-') THEN BEGIN
                                BankIntegrationSetup.GET(PVHead."Paying Bank Account");
                                BatchRefNo := NoSeriesMgt.GetNextNo(BankIntegrationSetup."Batch No. Series", TODAY, TRUE);
                                REPEAT
                                //todo BankIntegration.FnTransferPaymenttoH2H(PVHead, BatchRefNo);
                                UNTIL PVHead.NEXT = 0;
                                EVALUATE(DBType, FORMAT(Rec."Debit Type"::SD));
                                //todo BankIntegration.FnSendPaymentToBank(BatchRefNo, DBType);
                            END;

                        END ELSE
                            EXIT;
                    end;
                }
                // separator()
                // {
                // }
            }
        }
    }

    var
        Text001: Label 'This Document no %1 has printed Cheque No %2 which will have to be voided first before reposting.';
        Text000: Label 'Do you want to Void Check No %1';
        Text002: Label 'You have selected post and generate a computer cheque ensure that your cheque printer is ready do you want to continue?';
        Text003: Label 'Send the payment details to the H2H Portal?';
        BankIntegration: Codeunit "Bank Integration";
        BatchRefNo: Code[20];
        NoSeriesMgt: Codeunit "No. Series";
        BankIntegrationSetup: Record "Bank Integration Setup";
}

