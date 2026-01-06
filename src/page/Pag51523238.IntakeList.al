page 51523238 "Intake List"
{
    CardPageID = "Intake Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Intake;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Current; Rec.Current)
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
                field("Use New Grading System"; Rec."Use New Grading System")
                {
                }
                field(From; Rec.From)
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

       /*  IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
            GProgEditable := TRUE; *///todo
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Delete this Record')
    end;

    trigger OnInit()
    begin
        CurrPage.LOOKUPMODE := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        /* IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
            GProgEditable := TRUE; *///todo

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
       /*  IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
            GProgEditable := TRUE; *///todo
    end;

    var
        GProgEditable: Boolean;
        GUserRec: Record "User Setup";
}

