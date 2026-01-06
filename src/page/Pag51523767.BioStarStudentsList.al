page 51523767 "BioStar Students List"
{
    CardPageID = "Student Registration";
    Editable = false;
    PageType = List;
    SourceTable = "BioStar-Customer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No.";Rec."No.")
                {
                }
                field(Name;Rec.Name)
                {
                }
                field("Global Dimension 1 Code";Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code";Rec."Global Dimension 2 Code")
                {
                }
                field("BioStar Status";Rec."BioStar Status")
                {
                }
                field("BioStar Response";Rec."BioStar Response")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Disable User")
            {
                Image = DisableBreakpoint;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to deactivate user %1 on BioStar?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."No."),TRUE) THEN
                      BioStarIntegration.DisableEnableUserOnBioStar(Rec,0)
                    ELSE
                      EXIT;
                end;
            }
            action("Enable User")
            {
                Image = ActivateDiscounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to activate user %1 on BioStar?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."No."),TRUE) THEN
                      BioStarIntegration.DisableEnableUserOnBioStar(Rec,1)
                    ELSE
                      EXIT;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        BioStarSetup.GET;

        Rec.FILTERGROUP(2);
        Rec.SETFILTER("Date Registered",'>=%1',BioStarSetup."Cutoff Date");
        Rec.FILTERGROUP(0);
    end;

    var
        BioStarIntegration: Codeunit "51523064";
        BioStarSetup: Record "51523423";
}

