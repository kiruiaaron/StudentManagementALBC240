

page 51523078 Programmes
{
    PageType = Card;
    SourceTable = Programme;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Code; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Exam Category"; Rec."Exam Category")
                {
                }
                field("Minimum Capacity"; Rec."Minimum Capacity")
                {
                }
                field("Maximum Capacity"; Rec."Maximum Capacity")
                {
                }
                field("Billing By"; Rec."Billing By")
                {
                }
                field("Base Date"; Rec."Base Date")
                {
                }
                field(Faculty; Rec.Faculty)
                {
                }
                field(Department; Rec.Department)
                {
                }
                field("Semester Filter"; Rec."Semester Filter")
                {
                }
                field(Priority; Rec.Priority)
                {
                }
                field("Unit Filter"; Rec."Unit Filter")
                {
                    Caption = 'Last Admission No.';
                }
                field(LastPrefix; Rec.LastPrefix)
                {
                }
                field(Budget; Rec.Budget)
                {
                }
                field("Exam Department"; Rec."Exam Department")
                {
                }
                field("Old Exam Category"; Rec."Old Exam Category")
                {
                }
                field(Category; Rec.Category)
                {
                }
                field("Grace Period"; Rec."Grace Period")
                {
                }
                field("Programme Category"; Rec."Programme Category")
                {
                }
                field("Programme Level"; Rec."Programme Level")
                {
                }
                field("Max No. of Courses"; Rec."Max No. of Courses")
                {
                }
                field("Min No. of Courses"; Rec."Min No. of Courses")
                {
                }
                field("Min No. of Courses_ERP"; Rec."Min No. of Courses_ERP")
                {
                }
                field("Max No. of Courses_ERP"; Rec."Max No. of Courses_ERP")
                {
                }
                field("Min No. of Courses_GSS"; Rec."Min No. of Courses_GSS")
                {
                }
                field("Max No. of Courses_GSS"; Rec."Max No. of Courses_GSS")
                {
                }
                field("KCAU Programme"; Rec."KCAU Programme")
                {
                }
                field("Charge Penalty"; Rec."Charge Penalty")
                {
                }
                field("Exempt Application Fee"; Rec."Exempt Application Fee")
                {
                }
                field("Minimum Grade"; Rec."Minimum Grade")
                {
                }
                field("Minimum Points"; Rec."Minimum Points")
                {
                }
                field("Minimum Graduation Units"; Rec."Minimum Graduation Units")
                {
                }
                field(Progresive; Rec.Progresive)
                {
                }
                field("Min. Core Units"; Rec."Min. Core Units")
                {
                }
                field("Min. Elective Units"; Rec."Min. Elective Units")
                {
                }
                field("Credit Hrs"; Rec."Credit Hrs")
                {
                }
                field("Time Table"; Rec."Time Table")
                {
                }
                field("Student Registered"; Rec."Student Registered")
                {
                }
                field("Helb Codes"; Rec."Helb Codes")
                {
                }
                field("Contact Hours"; Rec."Contact Hours")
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
                   //TODO RunPageLink = "Programme Code" = FIELD(Code);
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
                    Enabled = GProgEditable;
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
                        TimeTable.SETRANGE(TimeTable.Programme, REC.Code);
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
                    //RunObject = Page 39006155;
                    //todo RunPageLink = Field2 = FIELD(Code);
                }
                // separator()
                // {
                // }//todo
                action("Admission Letter Narrations")
                {
                    Enabled = GProgEditable;
                    Image = ServiceSetup;
                    RunObject = Page "Training Course";
                    RunPageLink = "Courses which can improve work" = FIELD(Code);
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

    // trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    // begin

    //     // IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
    //     //     GProgEditable := TRUE;//todo

    //     IF NOT GProgEditable THEN
    //         ERROR('You are not allowed to Create this Record');
    // end;//TODO

    trigger OnModifyRecord(): Boolean
    begin
        IF NOT GProgEditable THEN
            ERROR('You are not allowed to Modify this Record');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        REC.Category := REC.Category::Certificate;
    end;

    trigger OnOpenPage()
    begin
        // IF (GUserRec.GET(USERID) AND (GUserRec."Can Edit Prog Setup")) THEN
        //     GProgEditable := TRUE;//todo
    end;

    var
        TimeTable: Record "Time Table";
        GProgEditable: Boolean;
        GUserRec: Record "User Setup";
}

