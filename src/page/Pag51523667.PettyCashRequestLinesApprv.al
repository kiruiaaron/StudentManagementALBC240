

page 51523667 "Petty Cash Request Lines-Apprv"
{
    Caption = 'Request Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Imprest Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Advance Type"; Rec."Advance Type")
                {
                }
                field(No; Rec.No)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Account No"; Rec."Account No")
                {
                }
                field("Account Name"; Rec."Account Name")
                {
                    Editable = true;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Unit Amount"; Rec."Unit Amount")
                {
                }
                field("Job Grade"; Rec."Job Grade")
                {
                }
                field(Amount; Rec.Amount)
                {

                    trigger OnValidate()
                    begin
                        /*{Get the total amount paid}
                        Bal:=0;
                        
                        PayHeader.RESET;
                        PayHeader.SETRANGE(PayHeader."Line No.",No);
                        IF PayHeader.FINDFIRST THEN
                          BEGIN
                            PayLine.RESET;
                            PayLine.SETRANGE(PayLine.No,PayHeader."Line No.");
                            IF PayLine.FIND('-') THEN
                              BEGIN
                                REPEAT
                                  Bal:=Bal + PayLine."Pay Mode";
                                UNTIL PayLine.NEXT=0;
                              END;
                          END;
                        //Bal:=Bal + Amount;
                        
                        IF Bal > PayHeader.Amount THEN
                          BEGIN
                            ERROR('Please ensure that the amount inserted does not exceed the amount in the header');
                          END;
                          */

                    end;
                }
                field("Imprest Holder"; Rec."Imprest Holder")
                {
                }
                field("Due Date"; Rec."Due Date")
                {
                }
                field("Date Issued"; Rec."Date Issued")
                {
                }
                field(Purpose; Rec.Purpose)
                {
                    Visible = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Budgetary Control A/C"; Rec."Budgetary Control A/C")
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
        area(processing)
        {
            action("Check Line Budget")
            {
                Caption = 'Check Line Budget';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    "G/L Vote".RESET;
                    "G/L Vote".SETFILTER("G/L Vote"."No.", Rec."Account No");
                    "G/L Vote".SETFILTER("G/L Vote"."Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                    // IF "G/L Vote".FIND('-') THEN
                    REPORT.RUN(50129, TRUE, TRUE, "G/L Vote");
                end;
            }
        }
    }

    var
        Bal: Decimal;
        "G/L Vote": Record 15;
        ImprestHeader: Record "Imprest Header";
}

