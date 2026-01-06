
codeunit 51523035 "Custom Workflow Resp Handling"
{

    trigger OnRun()
    begin
    end;

    procedure AddResponsePredecessors(ResponseFunctionName: Code[128])
    var
        WorkflowEventHandling: Codeunit 51523034;
    begin
        CASE ResponseFunctionName OF
            SetStatusToPendingApprovalCode:
                BEGIN
                    AddResponsePredecessor(SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendTrainingEvDocForApprovalCode);
                END;
            CreateApprovalRequestsCode:
                BEGIN

                    //Custom>>

                    AddResponsePredecessor(CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendTrainingEvDocForApprovalCode);

                END;
            SendApprovalRequestForApprovalCode:
                BEGIN
                    AddResponsePredecessor(CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendTrainingEvDocForApprovalCode);

                END;

            OpenDocumentCode:
                BEGIN
                    AddResponsePredecessor(CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelTrainingEvApprovalRequestCode);

                END;
            CancelAllApprovalRequestsCode:
                BEGIN
                    AddResponsePredecessor(CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelTrainingEvApprovalRequestCode);

                END;
        END;
    end;

    procedure ReleaseDocument(var Variant: Variant)
    var
        ApprovalEntry: Record "Approval Entry";
        ReleasePurchaseDocument: Codeunit 415;
        ReleaseSalesDocument: Codeunit 414;
        ReleaseIncomingDocument: Codeunit 132;
        RecRef: RecordRef;
        TargetRecRef: RecordRef;
        HRTrainingApplications: Record "HR Training Applications";
        TrainingEvaluation: Record "Training Evaluation";
    begin
        RecRef.GETTABLE(Variant);

        CASE RecRef.NUMBER OF
            DATABASE::"Approval Entry":
                BEGIN
                    ApprovalEntry := Variant;
                    TargetRecRef.GET(ApprovalEntry."Record ID to Approve");
                    Variant := TargetRecRef;
                    ReleaseDocument(Variant);
                END;

            //Custom>>
            /*
             DATABASE::"Store Requisition":
              BEGIN
                StoreRequisition:=Variant;
                WITH StoreRequisition DO BEGIN
                   IF Status = StatusApproved THEN BEGIN
                      EXIT;
                   END;
                   IF Status<>Status::Approved THEN BEGIN
                      Status:=Status::Approved;
                      MODIFY(TRUE);
                   END;
                END;
                Variant:=StoreRequisition;
              END;
             DATABASE::"Purchase Req Header":
              BEGIN
                PurchaseReqHeader:=Variant;
                WITH PurchaseReqHeader DO BEGIN
                   IF Status = StatusApproved THEN BEGIN
                      EXIT;
                   END;
                   IF Status<>Status::Approved THEN BEGIN
                      Status:=Status::Approved;
                      MODIFY(TRUE);
                   END;
                END;
                Variant:=PurchaseReqHeader;
              END;
            //Training
              DATABASE::"HR Training Applications":
              BEGIN
                HRTrainingApplications:=Variant;
                WITH HRTrainingApplications DO BEGIN
                   IF Status = StatusApproved THEN BEGIN
                      EXIT;
                   END;
                   IF Status<>Status::Approved THEN BEGIN
                      Status:=Status::Approved;
                      MODIFY(TRUE);
                   END;
                END;
                Variant:=HRTrainingApplications;
              END;
              */
            DATABASE::"Training Evaluation":
                BEGIN

                    TrainingEvaluation := Variant;
                    WITH TrainingEvaluation DO BEGIN
                        IF Status = Status::Released THEN BEGIN
                            EXIT;
                        END;
                        IF Status <> Status::Released THEN BEGIN
                            Status := Status::Released;
                            MODIFY(TRUE);
                        END;
                    END;
                    Variant := TrainingEvaluation;
                END;

        END;

    end;

    procedure OpenDocument(var Variant: Variant)
    var
        ApprovalEntry: Record "Approval Entry";
        ReleasePurchaseDocument: Codeunit 415;
        ReleaseSalesDocument: Codeunit 414;
        ReleaseIncomingDocument: Codeunit 132;
        RecRef: RecordRef;
        TargetRecRef: RecordRef;
        HRTrainingApplications: Record "HR Training Applications";
        TrainingEvaluation: Record "Training Evaluation";
    begin
        RecRef.GETTABLE(Variant);

        CASE RecRef.NUMBER OF
            DATABASE::"Approval Entry":
                BEGIN
                    ApprovalEntry := Variant;
                    TargetRecRef.GET(ApprovalEntry."Record ID to Approve");
                    Variant := TargetRecRef;
                    OpenDocument(Variant);
                END;
            DATABASE::"Purchase Header":
                ReleasePurchaseDocument.Reopen(Variant);
            DATABASE::"Sales Header":
                ReleaseSalesDocument.Reopen(Variant);
            DATABASE::"Incoming Document":
                ReleaseIncomingDocument.Reopen(Variant);
            //Custom
            /*
             DATABASE::"Store Requisition":
              BEGIN
                StoreRequisition:=Variant;
                WITH StoreRequisition DO BEGIN
                   IF Status = StatusNew THEN BEGIN
                      EXIT;
                   END;
                   IF Status<>Status::New THEN BEGIN
                      Status:=Status::New;
                      MODIFY(TRUE);
                   END;
                END;
              END;
             DATABASE::"Purchase Req Header":
              BEGIN
                PurchaseReqHeader:=Variant;
                WITH PurchaseReqHeader DO BEGIN
                   IF Status = StatusNew THEN BEGIN
                      EXIT;
                   END;
                   IF Status<>Status::New THEN BEGIN
                      Status:=Status::New;
                      MODIFY(TRUE);
                   END;
                END;
              END;
            //Training
               DATABASE::"HR Training Applications":
              BEGIN
                HRTrainingApplications:=Variant;
                WITH HRTrainingApplications DO BEGIN
                   IF Status = StatusNew THEN BEGIN
                      EXIT;
                   END;
                   IF Status<>Status::New THEN BEGIN
                      Status:=Status::New;
                      MODIFY(TRUE);
                   END;
                END;
              END;
              */
            DATABASE::"Training Evaluation":
                BEGIN
                    TrainingEvaluation := Variant;
                    WITH TrainingEvaluation DO BEGIN
                        IF Status = Status::Open THEN BEGIN
                            EXIT;
                        END;
                        IF Status <> Status::Open THEN BEGIN
                            Status := Status::Open;
                            MODIFY(TRUE);
                        END;
                    END;
                END;

        END;

    end;

    procedure SetStatusToPendingApproval(var Variant: Variant)
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        ApprovalsMgmt.SetStatusToPendingApproval(Variant);
    end;

    procedure ReleaseDocumentCode(): Code[128]
    begin
        EXIT(UPPERCASE('ReleaseDocument'));
    end;

    procedure OpenDocumentCode(): Code[128]
    begin
        EXIT(UPPERCASE('OpenDocument'));
    end;

    procedure SetStatusToPendingApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('SetStatusToPendingApproval'));
    end;

    procedure CreateApprovalRequestsCode(): Code[128]
    begin
        EXIT(UPPERCASE('CreateApprovalRequests'));
    end;

    procedure AddResponsePredecessor(FunctionName: Code[128]; PredecessorFunctionName: Code[128])
    var
        WFEventResponseCombination: Record 1509;
    begin
        WFEventResponseCombination.INIT;
        WFEventResponseCombination.Type := WFEventResponseCombination.Type::Response;
        WFEventResponseCombination."Function Name" := FunctionName;
        WFEventResponseCombination."Predecessor Type" := WFEventResponseCombination."Predecessor Type"::"Event";
        WFEventResponseCombination."Predecessor Function Name" := PredecessorFunctionName;
        IF WFEventResponseCombination.INSERT THEN;
    end;

    procedure SendApprovalRequestForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('SendApprovalRequestForApproval'));
    end;

    procedure ApproveAllApprovalRequestsCode(): Code[128]
    begin
        EXIT(UPPERCASE('ApproveAllApprovalRequests'));
    end;

    procedure RejectAllApprovalRequestsCode(): Code[128]
    begin
        EXIT(UPPERCASE('RejectAllApprovalRequests'));
    end;

    procedure CancelAllApprovalRequestsCode(): Code[128]
    begin
        EXIT(UPPERCASE('CancelAllApprovalRequests'));
    end;
}

