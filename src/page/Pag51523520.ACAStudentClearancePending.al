page 51523520 "ACA-Student Clearance (Pending"
{
    Caption = 'Student Clearance (Pending)s';
    CardPageID = "ACA-Clearance View Card-Pendin";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    Permissions = TableData 454 = rimd;
    SourceTable = "ACA-Clearance";
    SourceTableView = WHERE("Approval Status" = CONST("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                // field(stud."Balance (LCY)";
                //     stud."Balance (LCY)")
                // {
                // }//todo
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Clearance Semester"; Rec."Clearance Semester")
                {
                }
                field("Clearance Academic Year"; Rec."Clearance Academic Year")
                {
                }
                field("Intake Code"; Rec."Intake Code")
                {
                }
                field("No of Approvals"; Rec."No of Approvals")
                {
                }
                field("Pending Approver"; Rec."Pending Approver")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action(initiateClearance)
                {
                    Caption = 'Initiate Clearance';
                    Image = "Action";
                    Promoted = true;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        ClearLevela: Record "ACA-Clearance Level Codes";
                        ClearTemplates: Record "ACA-Clearance templates";
                        ClearDepTemplates: Record "ACA-Clearance Dept. Approvers";
                        ClearStandardApp: Record "ACA-Clearance Std Approvers";
                        cust: Record Customer;
                        ClearEntries: Record "ACA-Clearance Approval Entries";
                    begin
                        sems.RESET;
                        sems.SETRANGE(sems."Current Semester", TRUE);
                        IF sems.FIND('-') THEN
                            IF NOT (sems.Code = '') THEN
                                Rec."Clearance Semester" := sems.Code;
                        acadYear.RESET;
                        acadYear.SETRANGE(acadYear.Current, TRUE);
                        IF acadYear.FIND('-') THEN
                            IF NOT (acadYear.Code = '') THEN
                                Rec."Clearance Academic Year" := acadYear.Code;
                        Rec."Clearance Reason" := Rec."Clearance Reason"::Graduation;
                        Rec.MODIFY;
                        Rec.CALCFIELDS("Balance (LCY)");
                        //  CALCFIELDS("Refund on PV");
                        IF (Rec."Balance (LCY)" > 0) THEN ERROR('The student''s balance must be zero (0).\The Balance is ' + FORMAT(Rec."Balance (LCY)"));
                        IF NOT (CONFIRM('Initiate student clearance for ' + Rec."No." + ': ' + Rec.Name, FALSE) = TRUE) THEN ERROR('Cancelled!');
                        //TESTFIELD("Clearance Reason");
                        // TESTFIELD("Global Dimension 2 Code");
                        //TESTFIELD("Clearance Semester");
                        //TESTFIELD("Clearance Academic Year");
                        //TESTFIELD("Student Programme");
                        //TESTFIELD("Programme End Date");
                        //TESTFIELD("Intake Code");

                        //ken nganga
                        deptemp.RESET;
                        deptemp.SETRANGE(deptemp."Clearance Level Code", 'HOD');//originalken
                                                                                //deptemp.SETRANGE(deptemp."Clearance Level Code");
                        deptemp.SETRANGE(deptemp.Department, Rec."Programme Department");//ken changed
                                                                                         //deptemp.SETRANGE(deptemp.Department,'Department');
                        IF NOT (deptemp.FIND('-')) THEN ERROR('Departmental approver for ''' + Rec."Programme Department" + ''' missing');
                        ClearLevela.RESET;
                        ClearLevela.SETRANGE(ClearLevela.Status, ClearLevela.Status::Active);
                        ClearLevela.SETFILTER(ClearLevela."Priority Level", '=%1', ClearLevela."Priority Level"::"1st Level");
                        IF NOT (ClearLevela.FIND('-')) THEN ERROR('1st Approval Level is missing!');

                        ClearLevela.RESET;
                        ClearLevela.SETRANGE(ClearLevela.Status, ClearLevela.Status::Active);
                        ClearLevela.SETFILTER(ClearLevela."Priority Level", '=%1', ClearLevela."Priority Level"::"Final level");
                        IF NOT (ClearLevela.FIND('-')) THEN ERROR('Final Approval Level is missing!');



                        ClearLevela.RESET;
                        ClearLevela.SETRANGE(ClearLevela.Status, ClearLevela.Status::Active);
                        IF ClearLevela.FIND('-') THEN BEGIN //5
                            REPEAT
                            BEGIN  //4
                                IF (ClearLevela.Standard) THEN BEGIN  //3
                                                                      // Pick from the standard Approvals and insert into the Entries table
                                    ClearStandardApp.RESET;
                                    ClearStandardApp.SETRANGE(ClearStandardApp."Clearance Level Code", ClearLevela."Clearance Level Code");
                                    ClearStandardApp.SETFILTER(ClearStandardApp.Active, '=%1', TRUE);
                                    IF ClearStandardApp.FIND('-') THEN BEGIN //2
                                        REPEAT  // Rep1
                                        BEGIN //1
                                            ClearEntries.INIT;
                                            ClearEntries."Clearance Level Code" := ClearStandardApp."Clearance Level Code";
                                            ClearEntries.Department := Rec."Programme Department";
                                            ClearEntries.Campus := Rec."Global Dimension 1 Code";
                                            ClearEntries.Programme := Rec.Programme;
                                            ClearEntries."Student ID" := Rec."No.";
                                            ClearEntries."Clear By ID" := ClearStandardApp."Clear By Id";
                                            ClearEntries."Initiated By" := USERID;
                                            ClearEntries."Initiated Date" := TODAY;
                                            ClearEntries."Initiated Time" := TIME;
                                            ClearEntries."Last Date Modified" := TODAY;
                                            ClearEntries."Last Time Modified" := TIME;
                                            ClearEntries.Cleared := FALSE;
                                            ClearEntries."Priority Level" := ClearLevela."Priority Level";
                                            ClearEntries."Academic Year" := Rec."Clearance Academic Year";
                                            ClearEntries.Semester := Rec."Clearance Semester";
                                            IF ClearLevela."Priority Level" = ClearLevela."Priority Level"::"1st Level" THEN
                                                ClearEntries.Status := ClearEntries.Status::Open
                                            ELSE
                                                ClearEntries.Status := ClearEntries.Status::Created;
                                            ClearEntries.INSERT;
                                        END; //1
                                        UNTIL ClearStandardApp.NEXT = 0; //  Rep1
                                    END ELSE
                                        ERROR('Setup for Clearance Templates not found;');  // 2
                                END ELSE BEGIN    //3
                                                  // Check templates for the related Clearance Approvals
                                    ClearTemplates.RESET;
                                    //ClearTemplates.SETRANGE(ClearTemplates."Clearance Level Code",ClearLevela."Clearance Level Code");
                                    ClearTemplates.SETRANGE(ClearTemplates.Department, Rec."Programme Department");
                                    ClearTemplates.SETRANGE(Campus, Rec."Global Dimension 1 Code");
                                    ClearTemplates.SETFILTER(ClearTemplates.Active, '=%1', TRUE);
                                    IF ClearTemplates.FIND('-') THEN BEGIN  //6
                                        ClearDepTemplates.RESET;
                                        //ClearDepTemplates.SETRANGE(ClearDepTemplates."Clearance Level Code",ClearLevela."Clearance Level Code");
                                        ClearDepTemplates.SETRANGE(ClearDepTemplates.Department, Rec."Programme Department");
                                        ClearTemplates.SETRANGE(Campus, Rec."Global Dimension 1 Code");
                                        ClearDepTemplates.SETFILTER(ClearDepTemplates.Active, '=%1', TRUE);
                                        IF ClearDepTemplates.FIND('-') THEN BEGIN//7
                                            REPEAT
                                            BEGIN
                                                ClearEntries.INIT;
                                                ClearEntries."Clearance Level Code" := ClearDepTemplates."Clearance Level Code";
                                                ClearEntries.Department := Rec."Programme Department";
                                                ClearEntries.Campus := Rec."Global Dimension 1 Code";
                                                ClearEntries.Programme := Rec.Programme;
                                                ClearEntries."Student ID" := Rec."No.";
                                                ClearEntries."Clear By ID" := ClearDepTemplates."Clear By Id";
                                                ClearEntries."Initiated By" := USERID;
                                                ClearEntries."Initiated Date" := TODAY;
                                                ClearEntries."Initiated Time" := TIME;
                                                ClearEntries."Last Date Modified" := TODAY;
                                                ClearEntries."Last Time Modified" := TIME;
                                                ClearEntries.Cleared := FALSE;
                                                ClearEntries."Priority Level" := ClearLevela."Priority Level";
                                                ClearEntries."Academic Year" := Rec."Clearance Academic Year";
                                                ClearEntries.Semester := Rec."Clearance Semester";
                                                IF ClearLevela."Priority Level" = ClearLevela."Priority Level"::"1st Level" THEN
                                                    ClearEntries.Status := ClearEntries.Status::Open
                                                ELSE
                                                    ClearEntries.Status := ClearEntries.Status::Created;
                                                IF NOT ClearEntries.GET(ClearDepTemplates."Clearance Level Code", Rec."Programme Department", Rec."No.", Rec."Global Dimension 1 Code") THEN
                                                    ClearEntries.INSERT;
                                            END;
                                            UNTIL ClearDepTemplates.NEXT = 0;
                                        END;//7
                                    END
                                    ELSE//6
                                        ERROR('%1 level %2 Departments'' Approvers not found', ClearLevela."Clearance Level Code", Rec."Global Dimension 2 Code")  //3
                                END;


                            END;  //4
                                  //END;
                            UNTIL ClearLevela.NEXT = 0;
                            //END ELSE ERROR('No Clearance levels specified.');  //5
                            MESSAGE('Clearance Initiated successfully.');
                            Rec."Clearance Status" := Rec."Clearance Status"::Active;
                            Rec.MODIFY;
                        END;
                    end;
                }
                action(printForm)
                {
                    Caption = 'Print Clearance Form';
                    Image = PrintVoucher;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF Rec."Clearance Status" = Rec."Clearance Status"::" " THEN ERROR('Initiate the clearance process before printing the clearance form');
                        stud.RESET;
                        stud.SETRANGE(stud."No.", Rec."No.");
                        IF stud.FIND('+') THEN
                            REPORT.RUN(39006140, TRUE, FALSE, stud);
                    end;
                }
                action("Library Cleared")
                {
                    Caption = 'Library Cleared';

                    trigger OnAction()
                    begin
                        /*IF CONFIRM('Are you sure you want to mark this students as cleared by library?',TRUE) = TRUE THEN BEGIN
                        Status:=Status::Alluminae;
                       Rec.MODIFY;
                        END;*/

                    end;
                }
                action(stdId)
                {
                    Caption = 'Student ID Card';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        stud.RESET;
                        stud.SETRANGE(stud."No.", Rec."No.");
                        IF stud.FIND('+') THEN;
                        //REPORT.RUN(39006250,TRUE,FALSE,stud);
                        // ERROR('Yap');
                    end;
                }
                action("Student Card")
                {
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        CustomerRec.RESET;
                        CustomerRec.SETRANGE("No.", Rec."No.");
                        IF CustomerRec.FINDFIRST THEN
                            StudentRegistrationPg.SETTABLEVIEW(CustomerRec);
                        StudentRegistrationPg.RUN;
                    end;
                }
            }
        }
        area(processing)
        {
            action(MarkAsAllumni)
            {
                Caption = 'Mark As Alluminae';
                Image = Status;

                trigger OnAction()
                begin
                    /*IF CONFIRM('Are you sure you want to mark this students as an alluminae?',TRUE) = TRUE THEN BEGIN
                    Status:=Status::Alluminae;
                   Rec.MODIFY;
                    END;*/

                end;
            }
            action("View Approval Entries")
            {
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    ApprovalEntryRec.RESET;
                    ApprovalEntryRec.SETRANGE("Record ID to Approve", Rec.RECORDID);
                    ApprovalEntries.SETTABLEVIEW(ApprovalEntryRec);
                    ApprovalEntries.RUN;
                end;
            }
            action("Cancel Approval")
            {
                AccessByPermission = TableData 454 = RIM;
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ApprovalEntryRec: Record "Approval Entry";
                    CountModified: Integer;
                    UserSetupRec: Record "User Setup";
                begin
                    IF CONFIRM('Are you sure you want to Cancel Approval Entries for this record?') = TRUE THEN BEGIN
                        UserSetupRec.GET(USERID);
                        //todo IF NOT UserSetupRec."Can Cancel Approval Entries" THEN
                        ERROR('You are not allowed to cancel student clearance approval entries, contact administrator');

                        ApprovalEntryRec.RESET;
                        ApprovalEntryRec.SETRANGE("Record ID to Approve", Rec.RECORDID);
                        IF ApprovalEntryRec.FINDSET THEN
                            REPEAT
                                ApprovalEntryRec.Status := ApprovalEntryRec.Status::Canceled;
                                ApprovalEntryRec.MODIFY;
                                CountModified += 1;
                            UNTIL ApprovalEntryRec.NEXT = 0;
                        IF CountModified > 1 THEN BEGIN
                            Rec."Approval Status" := "Approval Status"::Open;
                            IF Rec.MODIFY THEN
                                MESSAGE('Successfully Cancelled');
                        END;
                    END;
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Clearance Status" := Rec."Clearance Status"::None;
    end;

    trigger OnOpenPage()
    begin
        stud.SETFILTER("Global Dimension 1 Code", 'MAIN');
    end;

    var
        stud: Record "ACA-Clearance";
        sems: Record Semester;
        acadYear: Record "Academic Year";
        deptemp: Record "ACA-Clearance templates";
        ApprovalEntries: Page "Approval Entries";
        ApprovalEntryRec: Record "Approval Entry";
        CustomerRec: Record Customer;
        StudentRegistrationPg: Page "Student Card Exams";
}

