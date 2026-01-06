

page 51523643 "BulkSMS Setup"
{
    PageType = Card;
    SourceTable = "BulkSMS Setup";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("User Name"; Rec."User Name")
                {
                }
                field(PasswordTemp; PasswordTemp)
                {
                    Caption = 'Password';
                    ExtendedDatatype = Masked;

                    trigger OnValidate()
                    begin
                        Rec.SetPassword(PasswordTemp);
                        COMMIT;
                        CurrPage.UPDATE;
                    end;
                }
                field(Credits; Rec.Credits)
                {
                }
                field("Credits Checked At"; Rec."Credits Checked At")
                {
                }
                field(UserID; UserID)
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Use Two Factor Authentication"; Rec."Use Two Factor Authentication")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(GetCredits)
            {
                Caption = 'Get Credits';
                Image = Currencies;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.GetCredits;
                    CurrPage.UPDATE;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PasswordTemp := '';
        IF (Rec."User Name" <> '') AND (NOT ISNULLGUID(Rec."Password Key")) THEN
            PasswordTemp := '**********';
    end;

    trigger OnOpenPage()
    begin
        Rec.RESET;
        IF NOT REC.GET THEN BEGIN
            Rec.INIT;
            Rec.INSERT;
        END;
    end;

    var
        PasswordTemp: Text;
}

