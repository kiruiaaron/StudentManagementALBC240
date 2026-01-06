page 51523760 "Moodle Users"
{
    Editable = false;
    PageType = List;
    SourceTable = "Moodle User";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Semester Code";Rec."Semester Code")
                {
                }
                field(Type;Rec.Type)
                {
                }
                field("User ID";Rec."User ID")
                {
                }
                field("Full Name";Rec."Full Name")
                {
                }
                field("National ID";Rec."National ID")
                {
                }
                field("Email Address";Rec."Email Address")
                {
                }
                field("Fees Balance";Rec."Fees Balance")
                {
                }
                field("Exempt Fee Check";Rec."Exempt Fee Check")
                {
                }
                field("Moodle ID";Rec."Moodle ID")
                {
                    BlankZero = true;
                }
                field("Moodle UserName";Rec."Moodle UserName")
                {
                }
                field("Created DateTime";Rec."Created DateTime")
                {
                }
                field(Action;Rec.Action)
                {
                }
                field("Status Code";Rec."Status Code")
                {
                }
                field("Last Modified DateTime";Rec."Last Modified DateTime")
                {
                }
                field("API Response";Rec."API Response")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create User")
            {
                Enabled = ActionEnabled;
                Image = CreateSKU;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to create user %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN
                      MoodleIntegration.CreateUser(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Deactivate User")
            {
                Enabled = ActionEnabled;
                Image = DisableBreakpoint;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to deactivate user %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN
                      MoodleIntegration."Activate/DeactivateUser"(Rec,1)
                    ELSE
                      EXIT;
                end;
            }
            action("Activate User")
            {
                Enabled = ActionEnabled;
                Image = ActivateDiscounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to activate user %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN
                      MoodleIntegration."Activate/DeactivateUser"(Rec,0)
                    ELSE
                      EXIT;
                end;
            }
            action("Delete User")
            {
                Enabled = ActionEnabled;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to delete user %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN
                      MoodleIntegration.DeleteUser(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Assign Role")
            {
                Enabled = ActionEnabled;
                Image = Allocate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to assign a role to user %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN
                      MoodleIntegration.AssignRoletoUser(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Exempt Fee Check")
            {
                Enabled = ActionEnabled;
                Image = Apply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to exempt user %1 from fee check?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN BEGIN
                      MoodleIntegration.ExemptUserFromFeeCheck(Rec)
                    END ELSE
                      EXIT;
                end;
            }
            action("Remove Exemption Check")
            {
                Enabled = ActionEnabled;
                Image = UnApply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to remove fee exemption check for user %1?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."User ID"),TRUE) THEN BEGIN
                      MoodleIntegration.RemoveFeeExemptionCheck(Rec)
                    END ELSE
                      EXIT;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        IF Rec.COUNT = 0 THEN
          ActionEnabled := FALSE
        ELSE
          ActionEnabled := TRUE;
    end;

    var
        MoodleIntegration: Codeunit "51523063";
        ActionEnabled: Boolean;
}

