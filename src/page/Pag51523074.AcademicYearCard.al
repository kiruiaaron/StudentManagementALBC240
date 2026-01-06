

page 51523074 "Academic Year Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Academic Year";

    layout
    {
        area(content)
        {
            group("")
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(From; Rec.From)
                {
                }
                field("To"; Rec."To")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Application_deadlines)
            {
                Image = Info;
                Promoted = true;
                Visible = false;
            }
            action("Academic Year Schedule")
            {
                Image = CalendarMachine;
                Promoted = true;
                PromotedIsBig = true;
                Visible = false;
            }
        }
    }

    var
        AcademicY: Record "Academic Year";

    local procedure CurrentOnPush()
    begin
        //IF Current=TRUE THEN BEGIN
        IF CONFIRM('Are you sure you want to make ' + Rec.Code + ' as the current academic year?') THEN BEGIN
            AcademicY.RESET;
            IF AcademicY.FIND('-') THEN BEGIN
                REPEAT
                    IF AcademicY.Code <> Rec.Code THEN BEGIN
                        //AcademicY.Current:=FALSE;
                        AcademicY.MODIFY;
                    END;
                UNTIL AcademicY.NEXT = 0;
            END;
        END;
        //END;
    end;
}

