

page 51523621 "Fixed Asset Creation Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = 5600;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                }
                field("Responsible Employee"; Rec."Responsible Employee")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                // field(TAG; Rec.TAG)
                // {
                // }//todo
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Complete)
            {
                Image = Completed;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to complete this?') THEN BEGIN
                       //todo Rec.TESTFIELD(TAG);
                        Rec.TESTFIELD("Serial No.");
                       //todo Rec."Procurement Complete" := TRUE;
                        Rec.MODIFY;

                    END;
                    CurrPage.CLOSE;
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Incomplete := TRUE;
        // "Created By" := USERID;
        // "Created Date" := TODAY;//todo
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF Rec.Description = '' THEN
            ERROR('Description Empty!');
        IF Rec."Responsible Employee" = '' THEN
            ERROR('Responsible Employee Empty!');
    end;
}

