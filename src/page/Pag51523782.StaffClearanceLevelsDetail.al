page 51523782 "Staff Clearance Levels-Detail"
{
    PageType = List;
    SourceTable = 51523438;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Clearance No.";Rec."Clearance No.")
                {
                }
                field(Department;Rec.Department)
                {
                }
                field(Activity;Rec.Activity)
                {
                }
                field(Comment;Rec.Comment)
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Clear)
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to approve %1?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec.Activity),TRUE) THEN BEGIN
                      Rec.Status:=Rec.Status::Cleared;
                      Rec.Comment:='Cleared';
                      Rec.MODIFY;
                    END ELSE
                      EXIT;
                end;
            }
            action(Undo)
            {
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Do you want to cancel %1?';
                begin
                    IF CONFIRM(STRSUBSTNO(Text000,Rec.Activity),TRUE) THEN BEGIN
                      IF Rec.Status=Rec.Status::Cleared THEN BEGIN
                        Rec.Status:=Rec.Status::Pending;
                        Rec.Comment:='';
                        Rec.MODIFY;
                      END ELSE
                        EXIT;
                    END ELSE
                      EXIT;
                end;
            }
        }
    }
}

