page 51523333 "Programmes Listx"
{
    Caption = 'Programmes List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Programme;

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
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Programme)
            {
                Caption = 'Programme';
                action(Semesters)
                {
                    Caption = 'Semesters';
                    Ellipsis = true;
                    Enabled = GProgEditable;
                    Image = Worksheet;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Programme Semesters";
                    RunPageLink = "Programme Code" = FIELD(Code);
                }
                action(Stages)
                {
                    Caption = 'Stages';
                    Ellipsis = false;
                    Enabled = GProgEditable;
                    Image = LedgerBook;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = false;
                    RunObject = Page "Programme Stages";
                    RunPageLink = "Programme Code" = FIELD(Code);
                }
                action("Programme Options")
                {
                    Caption = 'Programme Options';
                    Enabled = GProgEditable;
                    Image = Worksheet;
                    RunObject = Page "Programme Option";
                    RunPageLink = "Programme Code" = FIELD(Code);
                }
                action("Grading System")
                {
                    Caption = 'Grading System';
                    Enabled = GProgEditable;
                    Image = Grid;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Grading System Setup";
                    RunPageLink = Category = FIELD(Code);
                }
                action("New Student Charges")
                {
                    Caption = 'New Student Charges';
                    Enabled = GProgEditable;
                    Image = CheckJournal;
                    Promoted = true;
                    RunObject = Page "New StudentCharges1";
                    RunPageLink = "Programme Code" = FIELD(Code);
                }
                action("ShortListing Required Subjects")
                {
                    Caption = 'ShortListing Required Subjects';
                    Enabled = GProgEditable;
                    Image = Entries;
                    Promoted = true;
                    RunObject = Page "Programme Entry Subjects1";
                    RunPageLink = Programme = FIELD(Code);
                }
                action(Campuses)
                {
                    Caption = 'Campuses';
                }
                // separator()
                // {
                // }
                action("Release Allocation")
                {
                    Caption = 'Release Allocation';
                    Enabled = GProgEditable;
                    Image = Worksheet;

                    trigger OnAction()
                    begin
                        TimeTable.RESET;
                        TimeTable.SETRANGE(TimeTable.Programme, Rec.Code);
                        IF TimeTable.FIND('-') THEN BEGIN
                            REPEAT
                                TimeTable.Released := TRUE;
                                TimeTable.MODIFY;
                            UNTIL TimeTable.NEXT = 0;

                        END;

                        MESSAGE('Release completed successfully.');
                    end;
                }
                action("Undo Release Allocation")
                {
                    Caption = 'Undo Release Allocation';
                    Image = Worksheet;
                    Visible = false;

                    trigger OnAction()
                    begin
                        TimeTable.RESET;
                        TimeTable.SETRANGE(TimeTable.Programme, Rec.Code);
                        IF TimeTable.FIND('-') THEN BEGIN
                            REPEAT
                                TimeTable.Released := FALSE;
                                TimeTable.MODIFY;
                            UNTIL TimeTable.NEXT = 0;

                        END;

                        MESSAGE('Process completed successfully.');
                    end;
                }
                // separator()
                // {
                // }
                action("Admission Req. Narration")
                {
                    Enabled = GProgEditable;
                    Image = Worksheet;
                    //  RunObject = Page 39006155;
                    //todo  RunPageLink = Field2 = FIELD(Code);
                }
                // separator()
                // {
                // }
                action("Admission Letter Narrations")
                {
                    Enabled = GProgEditable;
                    Image = ServiceSetup;
                    //  RunObject = Page 39006222;
                    //todo  RunPageLink = Field6 = FIELD(Code);
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GProgEditable := FALSE;

        // IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
        //     GProgEditable := TRUE;//todo
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Delete this Record');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Modify this Record');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Create this Record');
    end;

    var
        TimeTable: Record "Time Table";
        prog: Record Programme;
        GProgEditable: Boolean;
        GUserRec: Record "User Setup";
}

