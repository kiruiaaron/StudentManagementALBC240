
page 51523425 "ACA-Clearance View Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "ACA-Clearance";

    layout
    {
        area(content)
        {
            group("Student Clearance Details")
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Programme Name"; Rec."Programme Name")
                {
                    Editable = false;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Editable = false;
                }
                field("Clearance Semester"; Rec."Clearance Semester")
                {
                }
                field("Clearance Academic Year"; Rec."Clearance Academic Year")
                {
                }
                field("Clearance Date"; Rec."Clearance Date")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Programme Department"; Rec."Programme Department")
                {
                }
                field("Intake Code"; Rec."Intake Code")
                {
                }
                field("Clearance Status"; Rec."Clearance Status")
                {
                    Editable = false;
                }
                field("Pending Approver"; Rec."Pending Approver")
                {
                    Editable = false;
                }
                field("Clearance Initiated By"; Rec."Clearance Initiated By")
                {
                    Editable = false;
                }
                field("Clearance Initiated Date"; Rec."Clearance Initiated Date")
                {
                    Editable = false;
                }
                field("Clearance Initiated Time"; Rec."Clearance Initiated Time")
                {
                    Editable = false;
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
                action("Student Card")
                {
                    Caption = 'Student Card';
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration";
                    RunPageLink = "No." = FIELD("No.");

                    trigger OnAction()
                    var
                        ClearLevela: Record "ACA-Clearance Level Codes";
                        ClearTemplates: Record "ACA-Clearance templates";
                        ClearDepTemplates: Record "ACA-Clearance Dept. Approvers";
                        ClearStandardApp: Record "ACA-Clearance Std Approvers";
                        cust: Record Customer;
                        ClearEntries: Record "ACA-Clearance Approval Entries";
                    begin
                    end;
                }
                action(initiateClearance)
                {
                    Caption = 'Initiate Clearance';
                    Image = "Action";
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ClearLevela: Record "ACA-Clearance Level Codes";
                        ClearTemplates: Record "ACA-Clearance templates";
                        ClearDepTemplates: Record "ACA-Clearance Dept. Approvers";
                        ClearStandardApp: Record "ACA-Clearance Std Approvers";
                        cust: Record Customer;
                        ClearEntries: Record "ACA-Clearance Approval Entries";
                    begin
                        //sems.RESET;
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
                        //JKN
                        IF (Rec."Balance (LCY)" > 0) THEN ERROR('The student''s balance must be zero (0).\The Balance is ' + FORMAT(Rec."Balance (LCY)"));
                        IF NOT (CONFIRM('Initiate student clearance for ' + Rec."No." + ': ' + Rec.Name, FALSE) = TRUE) THEN ERROR('Cancelled!');
                        Rec.TESTFIELD("Clearance Reason");
                        Rec.TESTFIELD("Global Dimension 2 Code");
                        Rec.TESTFIELD("Clearance Semester");
                        REC.TESTFIELD("Clearance Academic Year");
                        // REC.TESTFIELD("Student Programme");
                        //REC.TESTFIELD("Programme End Date");
                        REC.TESTFIELD("Intake Code");

                        //ken nganga
                        deptemp.RESET;
                        deptemp.SETRANGE(deptemp."Clearance Level Code", 'HOD');//originalken
                                                                                //deptemp.SETRANGE(deptemp."Clearance Level Code");
                        deptemp.SETRANGE(deptemp.Department, rEC."Programme Department");//ken changed
                                                                                         //deptemp.SETRANGE(deptemp.Department,'Department');
                        IF NOT (deptemp.FIND('-')) THEN ERROR('Departmental approver for ''' + rEC."Programme Department" + ''' missing');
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
                                            ClearEntries.Department := rEC."Programme Department";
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
                                            ClearEntries."Academic Year" := REC."Clearance Academic Year";
                                            ClearEntries.Semester := rEC."Clearance Semester";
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
                                        ClearDepTemplates.SETRANGE(Campus, Rec."Global Dimension 1 Code");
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

                                                IF NOT ClearEntries.GET(ClearDepTemplates."Clearance Level Code", Rec."Programme Department", Rec."No.", Rec."Global Dimension 1 Code") THEN BEGIN

                                                    //MESSAGE('Here...! %1',ClearDepTemplates."Clearance Level Code");
                                                    ClearEntries.INSERT;

                                                END;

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
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = Suite;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = Suite;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = Suite;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RECORDID);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = Suite;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                // separator()
                // {
                // }
                /* action(Release)
                {
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit 415;
                    begin
                        //WorkflowResponseHandling.ReleaseDocumentCode
                    end;
                } *///todo
                action(Reopen)
                {
                    ApplicationArea = Suite;
                    Caption = 'Re&open';
                    Enabled = Rec."Approval Status" <> "Approval Status"::Open;
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category5;
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit 415;
                    begin
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                // separator()
                // {
                // }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        //NOT OpenApprovalEntriesExist
                        // IF ApprovalsMgmt.CheckClearanceApprovalsWorkflowEnabled(Rec) THEN//
                        //   ApprovalsMgmt.OnSendClearanceForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //CanCancelApprovalForRecord
                        //todo  ApprovalsMgmt.OnCancelClearanceApprovalRequest(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Clearance Status" := Rec."Clearance Status"::Open;
    end;

    var
        stud: Record "ACA-Clearance";
        sems: Record Semester;
        acadYear: Record "Academic Year";
        deptemp: Record "ACA-Clearance templates";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanCancelApprovalForFlow: Boolean;
        WorkflowResponseHandling: Codeunit 1521;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

