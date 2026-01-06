page 51523143 "Posted Travel Advs. Accounting"
{
    CardPageID = "Posted Imprest Surrender UP";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Approvals,Cancellation,Category6_caption,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "Imprest Surrender Header";
    SourceTableView = ORDER(Descending)
                      WHERE(Posted=CONST(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No;Rec.No)
                {
                }
                field("Surrender Date";Rec."Surrender Date")
                {
                }
                field("Account No.";Rec."Account No.")
                {
                }
                field("Account Name";Rec."Account Name")
                {
                }
                field("Imprest Issue Doc. No";Rec."Imprest Issue Doc. No")
                {
                }
                field("Imprest Issue Date";Rec."Imprest Issue Date")
                {
                }
                field(Surrendered;Rec.Surrendered)
                {
                }
                field(Amount;Rec.Amount)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes;Notes)
            {
            }
            systempart(MyNotes;MyNotes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action1102756004>")
            {
                Caption = 'Functions';
            }
            action("<Action1102758001>")
            {
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETFILTER(No,Rec.No);
                    REPORT.RUN(39005480,TRUE,TRUE,Rec);
                    Rec.RESET;
                end;
            }
            action("<Page Attachments>")
            {
                Caption = 'File Attachment';
                Image = Filed;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page Attachments;
                //todo RunPageLink = "Document No."=FIELD(No);
            }
        }
    }

    var
        Text000: Label 'You have not specified the Actual Amount Spent. This document will only reverse the committment and you will have to receipt the total amount returned.';
        Text001: Label 'Document Not Posted';
        Text002: Label 'Are you sure you want to Cancel this Document?';
        Text19053222: Label 'Enter Advance Accounting Details below';
}

