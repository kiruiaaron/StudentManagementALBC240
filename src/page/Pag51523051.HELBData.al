
page 51523051 "HELB Data"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HELB Data";
    ;

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PostedEditable;
                field(Code; Rec.Code)
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Posted; Rec.Posted)
                {
                    Visible = PostedVisible;
                }
                field("Posted Date"; Rec."Posted Date")
                {
                    Visible = PostedVisible;
                }
                field("Posted Time"; Rec."Posted Time")
                {
                    Visible = PostedVisible;
                }
                field("Posted By"; Rec."Posted By")
                {
                    Visible = PostedVisible;
                }
            }
            part("HELB Data Lines"; "HELB Data Lines")
            {
                Editable = PostedEditable;
                SubPageLink = Code = FIELD(Code);
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
        area(processing)
        {
            action(Post)
            {
                Caption = 'Post';
                Enabled = PostedEditable;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    ReceiptPost.PostReceipt(Rec);
                    IF Rec.Posted THEN
                        CurrPage.CLOSE;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IF Rec.Posted THEN BEGIN
            PostedVisible := TRUE;
            PostedEditable := FALSE;
        END ELSE BEGIN
            PostedVisible := FALSE;
            PostedEditable := TRUE;
        END;
    end;

    trigger OnInit()
    begin
        PostedVisible := FALSE;
        PostedEditable := TRUE;
    end;

    trigger OnOpenPage()
    begin
        IF Rec.Posted THEN BEGIN
            PostedVisible := TRUE;
            PostedEditable := FALSE;
        END ELSE BEGIN
            PostedVisible := FALSE;
            PostedEditable := TRUE;
        END;
    end;

    var
        ReceiptPost: Codeunit  "Receipts and Payments-Post";
        PostedVisible: Boolean;
        PostedEditable: Boolean;
}

