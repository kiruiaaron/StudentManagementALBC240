

page 51523073 "Intake Card"
{
    PageType = Card;
    SourceTable = Intake;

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
                field(Current; Rec.Current)
                {

                    trigger OnValidate()
                    begin
                        CurrentOnPush;
                    end;
                }
                field(From; Rec.From)
                {
                }
                field("To"; Rec."To")
                {
                }
                field(Registered; Rec.Registered)
                {
                }
                field("Programme Filter"; Rec."Programme Filter")
                {
                }
                field("Semester Filter"; Rec."Semester Filter")
                {
                }
                field("PartTime Registered"; Rec."PartTime Registered")
                {
                }
                field("FullTime Registered"; Rec."FullTime Registered")
                {
                }
                field("FullTime Paid"; Rec."FullTime Paid")
                {
                }
                field("PartTime Paid"; Rec."PartTime Paid")
                {
                }
                field(Paid; Rec.Paid)
                {
                }
                field("Stage Filter"; Rec."Stage Filter")
                {
                }
                field("Campus Filter"; Rec."Campus Filter")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
                field("Use New Grading System"; Rec."Use New Grading System")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        GProgEditable := FALSE;

        // IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
        //     GProgEditable := TRUE;//TODO
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Delete this Record');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
        //     GProgEditable := TRUE;//TODO

        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Create this Record');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Modify this Record');
    end;

    trigger OnOpenPage()
    begin
        // IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
        //     GProgEditable := TRUE;//TODO
    end;

    var
        IntakeRec: Record Intake;
        GProgEditable: Boolean;
        GUserRec: Record "User Setup";

    local procedure CurrentOnPush()
    begin
        IF Rec.Current = TRUE THEN BEGIN
            IF CONFIRM('Do you really want to make ' + Rec.Code + ' as the current Intake?') THEN BEGIN
                IntakeRec.RESET;
                IF IntakeRec.FIND('-') THEN BEGIN
                    REPEAT
                        IF IntakeRec.Code <> Rec.Code THEN BEGIN
                            IntakeRec.Current := FALSE;
                            IntakeRec.MODIFY;
                        END;
                    UNTIL IntakeRec.NEXT = 0;
                END;
            END;
        END;
    end;
}

