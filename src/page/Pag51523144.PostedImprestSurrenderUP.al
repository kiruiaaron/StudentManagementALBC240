

page 51523144 "Posted Imprest Surrender UP"
{
    Editable = false;
    InsertAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Imprest Surrender Header";
    SourceTableView = WHERE(Posted = CONST(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(No; Rec.No)
                {
                }
                field("Surrender Date"; Rec."Surrender Date")
                {
                }
                field("Account No."; Rec."Account No.")
                {
                }
                field("Imprest Issue Doc. No"; Rec."Imprest Issue Doc. No")
                {
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Imprest Issue Date"; Rec."Imprest Issue Date")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field(Posted; Rec.Posted)
                {
                    Editable = false;
                }
                field("Date Posted"; Rec."Date Posted")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field(Cashier; Rec.Cashier)
                {
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Editable = false;
                }
            }
            part("Imprest Surrender Details UP"; "Imprest Surrender Details UP")
            {
                Editable = false;
                SubPageLink = "Surrender Doc No."=FIELD(No);
            }
            // field(; '')
            // {
            //     CaptionClass = Text19044471;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//todo
        }
    }

    actions
    {
        area(processing)
        {
            action(Print)
            {
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETFILTER(No, Rec.No);
                    REPORT.RUN(39005480, TRUE, TRUE, Rec);
                    Rec.RESET;
                end;
            }
        }
    }

    var
        Text19044471: Label 'Enter Imprest Surrendered Details below';
}

