page 51523762 "Moodle User Courses"
{
    Editable = false;
    PageType = List;
    SourceTable = "Moodle User Course";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Semester Code";Rec."Semester Code")
                {
                }
                field("User Type";Rec."User Type")
                {
                }
                field("User ID";Rec."User ID")
                {
                }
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
            action("Enroll Course")
            {
                Enabled = ActionEnabled;
                Image = Apply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to enroll course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration.EnrollCourse(Rec)
                    ELSE
                      EXIT;
                end;
            }
            action("Un-Enroll Course")
            {
                Enabled = ActionEnabled;
                Image = UnApply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to enroll course %1 on moodle?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec."Unit Code"),TRUE) THEN
                      MoodleIntegration.UnEnrollCourse(Rec)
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

