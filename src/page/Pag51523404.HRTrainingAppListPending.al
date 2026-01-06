page 51523404 "HR Training App List-Pending"
{
    Caption = 'HR Training Application List Pending';
    CardPageID = "HR Training Application Card";
    Editable = false;
    PageType = List;
    SourceTable = "HR Training Applications";
    SourceTableView = WHERE(Status=CONST("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(" ")
            {
                field("Application No";Rec."Application No")
                {
                }
                field("Training Category";Rec."Training Category")
                {
                }
                //TODO field("Training Need No.";Rec."Training Need No.")
                // {
                // }
                //TODO field("Training Need Description";Rec."Training Need Description")
                // {
                // }
                field("Purpose of Training";Rec."Purpose of Training")
                {
                }
                field("From Date";Rec."From Date")
                {
                }
                //todo field("Training Duration";Rec."Training Duration")
                // {
                // }
                field("To Date";Rec."To Date")
                {
                }
                field("Cost Of Training";Rec."Cost Of Training")
                {
                }
                field(Provider;Rec."Training Institution")
                {
                }
                field(Status;Rec.Status)
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("User ID";Rec."User ID")
                {
                }
                field("Employee No.";Rec."Employee No.")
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
                        DocumentType:=DocumentType::"Training Application";

                        //ApprovalComments.Setfilters(DATABASE::"HR Training Applications",DocumentType,"Application No");
                        //ApprovalComments.SetUpLine(DATABASE::"HR Training Applications",DocumentType,"Application No");
                        //ApprovalComments.RUN;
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
                    RunObject = Page 51523408;
                    RunPageLink = "Training Code"=FIELD("Application No");
                }
                action("Training Cost Elements")
                {
                    Caption = 'Training Cost Elements';
                    Image = CalculateCost;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page 51523409;
                  //todo  RunPageLink = "Training Id"=FIELD("Application No");
                }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                action("&Approvals")
                {
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;
                  //todo  RunObject = Page "Approval Entries";
                  //todo  RunPageLink = "Document No."=FIELD("Application No");

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval";
                        ApprovalEntries: Page "Approval Entries";
                    begin
                    end;
                }
                action("&Send Approval &Request")
                {
                    Caption = '&Send Approval &Request';
                    Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //TESTFIELDS;
                        //CALCFIELDS("No of Participants");
                        IF CONFIRM('Send this Application for Approval?',TRUE)=FALSE THEN EXIT;
                     //todo   IF ApprovalMgt.CheckTrainingAppApprovalsWorkflowEnabled(Rec) THEN
                       //todo   ApprovalMgt.OnSendTrainingAppForApproval(Rec);
                    end;
                }
                action("&Cancel Approval request")
                {
                    Caption = '&Cancel Approval request';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to cancel the approval request',TRUE)=FALSE THEN EXIT;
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
                        Rec.TESTFIELD(Status,Rec.Status::Approved);

                        HRTrainingApplications.SETRANGE(HRTrainingApplications."Application No",Rec."Application No");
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

    var
        HREmp: Record "HR Employee";
        EmpNames: Text[40];
        sDate: Date;
        HRTrainingApplications: Record "HR Training Applications";
        ApprovalComments: Page "Approval Comments";
        
        "Responsibility CenterEditable": Boolean;
        
        "Application NoEditable": Boolean;
        
        "Employee No.Editable": Boolean;
        
        "Employee NameEditable": Boolean;
        
        "Employee DepartmentEditable": Boolean;
        
        "Purpose of TrainingEditable": Boolean;
        
        "Course TitleEditable": Boolean;
        "Course DescriptionEditable": Boolean;
        "`": Integer;
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;

    procedure TESTFIELDS()
    begin
        Rec.TESTFIELD("Course Title");
        Rec.TESTFIELD("From Date");
        Rec.TESTFIELD("To Date");
        Rec.TESTFIELD("Duration Units");
        //todo Rec.TESTFIELD("Training Duration");
        Rec.TESTFIELD("Cost Of Training");
        Rec.TESTFIELD(Location);
        Rec.TESTFIELD(Trainer);
        Rec.TESTFIELD("Purpose of Training");
       Rec. TESTFIELD(Description)
    end;

    procedure UpdateControls()
    begin
        
             /*IF "Training category"="Training category"::Group THEN BEGIN
             CurrPage.Description.EDITABLE:=TRUE;
             END ELSE BEGIN
             CurrPage.Description.EDITABLE:=FALSE;
             END;
        */

    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        gement: Codeunit "Web Request Helper";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
        IF (Rec.Status=Rec.Status::New) THEN
        CanRequestApprovalForFlow:=TRUE;
    end;
}

