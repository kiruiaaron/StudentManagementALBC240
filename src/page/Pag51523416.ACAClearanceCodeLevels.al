page 51523416 "ACA-Clearance Code Levels"
{
    Caption = 'Clearance Code Levels';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ACA-Clearance Level Codes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Clearance Level Code"; Rec."Clearance Level Code")
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Standard; Rec.Standard)
                {
                }
                field("Priority Level"; Rec."Priority Level")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Clearance Templates")
            {
                Caption = 'Clearance Templates';
                Image = ApplyTemplate;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "ACA-Clearance Templates";

                trigger OnAction()
                begin
                    // IF Rec.Standard THEN ERROR('Standard should not be true on Clearance levels.');
                    // templates.RESET;
                    // templates.SETRANGE(templates."Clearance Level Code", Rec."Clearance Level Code");
                    // IF Rec.templates.FIND('-') THEN BEGIN
                    // END;

                    // PAGE.RUN(51523417, Rec.templates);//todo
                end;
            }
            action("Standard Clearance Approvers")
            {
                Caption = 'Standard Clearance Approvers';
                Image = Approvals;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "ACA-Clearance Std Approvers";

                trigger OnAction()
                begin
                    IF NOT Rec.Standard THEN ERROR('This applies to standard Clearance approvals only.');
                    // stdClearance.RESET;
                    // stdClearance.SETRANGE(stdClearance."Clearance Level Code", "Clearance Level Code");
                    // IF stdClearance.FIND('-') THEN BEGIN
                    // END;

                    // PAGE.RUN(51523419, stdClearance);//todo
                end;
            }
            action("Clearance Conditions")
            {
                Caption = 'Clearance Conditions';
                Image = Components;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "ACA-Clearance Conditions List";
                RunPageLink = "Clearance Level Code" = FIELD("Clearance Level Code");

                trigger OnAction()
                begin
                    clconditions.RESET;
                    clconditions.SETRANGE(clconditions."Clearance Level Code", Rec."Clearance Level Code");
                    IF clconditions.FIND('-') THEN BEGIN

                    END;// else error('No Level selected!');
                    PAGE.RUN(51523427, clconditions);
                end;
            }
            action("Dept Clearance Approvers")
            {
                Caption = 'Dept Clearance Approvers';
                RunObject = Page "ACA-Clearance Dept. Approvers";
            }
        }
    }

    var
        stdClearance: Record "ACA-Clearance Std Approvers";
        templates: Record "ACA-Clearance templates";
        clconditions: Record "ACA-Clearance Conditions list";
}

