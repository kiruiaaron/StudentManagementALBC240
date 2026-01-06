page 51523761 "Moodle Courses"
{
    Editable = false;
    PageType = List;
    SourceTable = "Moodle Course";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Programme Code";Rec."Programme Code")
                {
                }
                field("Stage Code";Rec."Stage Code")
                {
                }
                field("Unit Code";Rec."Unit Code")
                {
                }
                field("Unit Name";Rec."Unit Name")
                {
                }
                field("Base Unit Code";Rec."Base Unit Code")
                {
                }
                field("Base Unit Name";Rec."Base Unit Name")
                {
                }
                field("Alias Code";Rec."Alias Code")
                {
                }
                field("Alias Name";Rec."Alias Name")
                {
                }
                field("Mode of Study";Rec."Mode of Study")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Semester Code";Rec."Semester Code")
                {
                }
                field("Moodle ID";Rec."Moodle ID")
                {
                }
                field("Created DateTime";Rec."Created DateTime")
                {
                }
                field("Last Modified DateTime";Rec."Last Modified DateTime")
                {
                }
                field("API Response";Rec."API Response")
                {
                }
                field("Status Code";Rec."Status Code")
                {
                }
                field(Action;Rec.Action)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create Couse")
            {
                Enabled = ActionEnabled;
                Image = CreateSKU;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to create course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration.CreateCourse(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Deactivate Course")
            {
                Enabled = ActionEnabled;
                Image = DisableBreakpoint;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to deactivate course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration."Activate/DeactivateCourse"(Rec,0)
                    ELSE
                      EXIT;
                end;
            }
            action("Activate Course")
            {
                Enabled = ActionEnabled;
                Image = ActivateDiscounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to activate course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration."Activate/DeactivateCourse"(Rec,1)
                    ELSE
                      EXIT;
                end;
            }
            action("Delete Course")
            {
                Enabled = ActionEnabled;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to delete course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration.DeleteCourse(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Get Contents")
            {
                Enabled = ActionEnabled;
                Image = GetBinContent;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to get contents for course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration.GetTranferOldContents(Rec)
                    ELSE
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

