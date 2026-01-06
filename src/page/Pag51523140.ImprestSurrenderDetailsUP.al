

page 51523140 "Imprest Surrender Details UP"
{
    DeleteAllowed = false;
    ModifyAllowed = true;
    PageType = ListPart;
    SourceTable = "Imprest Surrender Details";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Account No:"; Rec."Account No:")
                {
                    Editable = false;
                }
                field("Surrender Doc No."; Rec."Surrender Doc No.")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Actual Spent"; Rec."Actual Spent")
                {
                }
                field("Cash Receipt No"; Rec."Cash Receipt No")
                {
                }
                field("Cash Receipt Amount"; Rec."Cash Receipt Amount")
                {
                    Caption = 'Amount Not Spent';
                }
                field("Imprest Holder"; Rec."Imprest Holder")
                {
                    Editable = false;
                }
                field("Apply to"; Rec."Apply to")
                {

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Apply to" := '';
                        Rec."Apply to ID" := '';

                        //Amt:=0;

                        Custledger.RESET;
                        Custledger.SETCURRENTKEY(Custledger."Customer No.", Open, "Document No.");
                        Custledger.SETRANGE(Custledger."Customer No.", Rec."Imprest Holder");
                        Custledger.SETRANGE(Open, TRUE);
                        //CustLedger.SETRANGE(CustLedger."Transaction Type",CustLedger."Transaction Type"::"Down Payment");
                        Custledger.CALCFIELDS(Custledger.Amount);
                        IF PAGE.RUNMODAL(25, Custledger) = ACTION::LookupOK THEN BEGIN

                            IF Custledger."Applies-to ID" <> '' THEN BEGIN
                                Custledger1.RESET;
                                Custledger1.SETCURRENTKEY(Custledger1."Customer No.", Open, "Applies-to ID");
                                Custledger1.SETRANGE(Custledger1."Customer No.", Rec."Imprest Holder");
                                Custledger1.SETRANGE(Open, TRUE);
                                //CustLedger1.SETRANGE("Transaction Type",CustLedger1."Transaction Type"::"Down Payment");
                                Custledger1.SETRANGE("Applies-to ID", Custledger."Applies-to ID");
                                IF Custledger1.FIND('-') THEN BEGIN
                                    REPEAT
                                        Custledger1.CALCFIELDS(Custledger1.Amount);
                                        Amt := Amt + ABS(Custledger1.Amount);
                                    UNTIL Custledger1.NEXT = 0;
                                END;

                                IF Amt <> Amt THEN
                                    //ERROR('Amount is not equal to the amount applied on the application form');
                                    /*Amount:=Amt;
                                    VALIDATE(Amount);*/
                           Rec."Apply to" := Custledger."Document No.";
                                Rec."Apply to ID" := Custledger."Applies-to ID";
                            END ELSE BEGIN
                                IF Rec.Amount <> ABS(Custledger.Amount) THEN
                                    Custledger.CALCFIELDS(Custledger."Remaining Amount");

                                /*Amount:=ABS(CustLedger."Remaining Amount");
                                 VALIDATE(Amount);*/
                                //ERROR('Amount is not equal to the amount applied on the application form');

                                Rec."Apply to" := Custledger."Document No.";
                                Rec."Apply to ID" := Custledger."Applies-to ID";

                            END;
                        END;

                        IF Rec."Apply to ID" <> '' THEN
                            Rec."Apply to" := '';

                        Rec.VALIDATE(Amount);

                    end;
                }
                field("Apply to ID"; Rec."Apply to ID")
                {
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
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
        Custledger: Record "Cust. Ledger Entry";
        Custledger1: Record "Cust. Ledger Entry";
        Amt: Decimal;
}

