page 51523405 "HR Training App List-Approved"
{
    Caption = 'HR Training Application List-Approved';
    CardPageID = "HR Training Application Card";
    Editable = false;
    PageType = List;
    SourceTable = "HR Training Applications";
    SourceTableView = WHERE(Status=CONST(Approved));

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
                //TODO field("Training Duration";Rec."Training Duration")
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
                    RunPageLink = "Training Id"=FIELD("Application No");
                }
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
                        Rec.TESTFIELD(Status,Rec.Status::Approved);

                        HRTrainingApplications.SETRANGE(HRTrainingApplications."Application No",Rec."Application No");
                        IF HRTrainingApplications.FIND('-') THEN
                        REPORT.RUN(51523012,TRUE,TRUE,HRTrainingApplications);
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
        Rec.TESTFIELD(Description)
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

