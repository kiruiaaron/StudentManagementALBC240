
page 51523403 "HR Training Application Card"
{
    DeleteAllowed = true;
    PageType = Card;
    ApplicationArea = All;
    PromotedActionCategories = 'New,Process,Reports,Functions,Show';
    SourceTable = "HR Training Applications";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Application No"; Rec."Application No")
                {
                    Editable = FALSE;
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("Training Category"; Rec."Training Category")
                {
                }
                field("Employee No."; Rec."Employee No.")
                {
                    //todo Editable = "Employee No.Editable";
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field(Campus; Rec.Campus)
                {
                    //todo  Editable = "Employee DepartmentEditable";
                }
                field(Department; Rec.Department)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Purpose of Training"; Rec."Purpose of Training")
                {
                    MultiLine = false;
                }
                field("From Date"; Rec."From Date")
                {
                }
                field(Duration; Rec.Duration)
                {
                }
                field("Duration Units"; Rec."Duration Units")
                {
                }
                field("To Date"; Rec."To Date")
                {
                    Editable = false;
                }
                field(Location; Rec.Location)
                {
                }
                field(Country; Rec.Country)
                {
                }
                field(County; Rec.County)
                {
                }
                field("No of Participants"; Rec."No of Participants")
                {
                }
                field("Cost Of Training"; Rec."Cost Of Training")
                {
                }
                field(Trainer; Rec.Trainer)
                {
                }
                field("Training Institution"; Rec."Training Institution")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Training Status"; Rec."Training Status")
                {
                }
                field("Training Evaluation Results"; Rec."Training Evaluation Results")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Show")
            {
                Caption = '&Show';
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = Comment;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition";
                    begin
                        DocumentType := DocumentType::"Training Application";
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Training Participants")
                {
                    Caption = 'Training Participants';
                    Image = PersonInCharge;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "HR Training Participants";
                    RunPageLink = "Training Code" = FIELD("Application No");
                }
                action("Training Cost Elements")
                {
                    Caption = 'Training Cost Elements';
                    Image = CalculateCost;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "HR Training Cost";
                    RunPageLink = "Training Id"=FIELD("Application No");
                }
            }
            /* group(Approvals)
            {
                Caption = 'Approvals';
                action("&Approvals")
                {
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Approval Entries";
                                    RunPageLink = "Document No."=FIELD("Application No");

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval";
                        ApprovalEntries: Page "Approval Entries";
                    begin
                    end;
                } 
                action("&Print")
                {
                    Caption = '&Print';
                    Image = PrintForm;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::Approved);

                        HRTrainingApplications.SETRANGE(HRTrainingApplications."Application No","Application No");
                        IF HRTrainingApplications.FIND('-') THEN
                        REPORT.RUN(50200,TRUE,TRUE,HRTrainingApplications);
                    end;
                }
                action("<A ction1102755042>")
                {
                    Caption = 'Re-Open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    begin
                        Rec.Status:=Rec.Status::New;
                       Rec.MODIFY;
                    end;
                }
            } *///todo
            group(Approvals)
            {
                Caption = 'Approvals';
                action("&Approvals")
                {
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Training Application","Training Evaluation","Recruitment Need";
                   //todo ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := DocumentType::"Training Requisition";
                        // ApprovalEntries.Setfilters(DATABASE::"HR Training Applications",DocumentType,Rec."Application No");//todo
                      //todo  ApprovalEntries.RUN;
                    end;
                }
                action("&Send Approval &Request")
                {
                    Caption = '&Send Approval &Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //TESTFIELDS;
                        //CALCFIELDS("No of Participants");
                        IF CONFIRM('Send this Application for Approval?', TRUE) = FALSE THEN EXIT;
                        // IF ApprovalMgt.CheckTrainingAppApprovalsWorkflowEnabled(Rec) THEN
                        //   ApprovalMgt.OnSendTrainingAppForApproval(Rec);//todo
                        CurrPage.CLOSE;
                    end;
                }
                action("&Cancel Approval request")
                {
                    Caption = '&Cancel Approval request';
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to cancel the approval request', TRUE) = FALSE THEN EXIT;
                        //todo  ApprovalMgt.OnCancelTrainingAppApprovalRequest(Rec);
                    end;
                }
                action("&Print")
                {
                    Caption = '&Print';
                    Image = PrintForm;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Rec.TESTFIELD(Status, Rec.Status::Approved);

                        HRTrainingApplications.SETRANGE(HRTrainingApplications."Application No", Rec."Application No");
                        IF HRTrainingApplications.FIND('-') THEN
                            REPORT.RUN(50200, TRUE, TRUE, HRTrainingApplications);
                    end;
                }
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
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin

        /* IF Rec.Status = Rec.StatusNew THEN BEGIN
            "Responsibility CenterEditable" := TRUE;
            "Application NoEditable" := TRUE;
            "Employee No.Editable" := TRUE;
            "Employee NameEditable" := TRUE;
            "Employee DepartmentEditable" := TRUE;
            "Purpose of TrainingEditable" := TRUE;
            "Course TitleEditable" := TRUE;
        END ELSE BEGIN
            "Responsibility CenterEditable" := FALSE;
            "Application NoEditable" := FALSE;
            "Employee No.Editable" := FALSE;
            "Employee NameEditable" := FALSE;
            "Employee DepartmentEditable" := FALSE;
            "Purpose of TrainingEditable" := FALSE;
            "Course TitleEditable" := FALSE;
        END; *///todo

        IF Rec."Training Category" = Rec."Training Category"::Group THEN BEGIN
            "Course TitleEditable" := TRUE;
        END ELSE BEGIN
            "Course TitleEditable" := FALSE;
        END;
    end;

    trigger OnInit()
    begin
        "Course TitleEditable" := TRUE;
        "Purpose of TrainingEditable" := TRUE;
        "Employee DepartmentEditable" := TRUE;
        "Employee NameEditable" := TRUE;
        "Employee No.Editable" := TRUE;
        "Application NoEditable" := TRUE;
        "Responsibility CenterEditable" := TRUE;
        "Course DescriptionEditable" := TRUE;
        "Course TitleEditable" := TRUE;
    end;

    var
        HREmp: Record "HR Employee";
        EmpNames: Text[40];
        sDate: Date;
        HRTrainingApplications: Record "HR Training Applications";
        ApprovalComments: Page 660;
        

        "Responsibility CenterEditable": Boolean;
        
        "Application NoEditable": Boolean;
        
        "Employee No.Editable": Boolean;
        
        "Employee NameEditable": Boolean;
        
        "Employee DepartmentEditable": Boolean;
        
        "Purpose of TrainingEditable": Boolean;
        
        "Course TitleEditable": Boolean;
        "Course DescriptionEditable": Boolean;
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;

    procedure TESTFIELDS()
    begin
        Rec.TESTFIELD("Course Title");
        Rec.TESTFIELD("From Date");
        Rec.TESTFIELD("To Date");
        Rec.TESTFIELD(Duration);
        Rec.TESTFIELD("Cost Of Training");
        Rec.TESTFIELD(Location);
        Rec.TESTFIELD(Trainer);
        Rec.TESTFIELD("Purpose of Training");
        Rec.TESTFIELD(Description)
    end;

    procedure UpdateControls()
    begin
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        gement: Codeunit 1299;
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
        IF (Rec.Status = Rec.Status::New) THEN
            CanRequestApprovalForFlow := TRUE;
    end;
}

