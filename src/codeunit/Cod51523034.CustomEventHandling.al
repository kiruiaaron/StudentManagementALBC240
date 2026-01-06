

codeunit 51523034 "Custom Event Handling"
{

    trigger OnRun()
    begin
    end;

    var
        WorkflowEventHandling: Codeunit 1520;
        TrainingEvDocSendForApprovalEventDescTxt: Label 'Approval of a Training Evaluation document is requested.';
        TrainingEvDocApprReqCancelledEventDescTxt: Label 'An approval request for a Training Evaluation  is canceled.';
        WorkflowManagement: Codeunit 1501;

    procedure CreateEventLibrary()
    begin
        //Training
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendTrainingEvDocForApprovalCode, DATABASE::"Training Evaluation",
          TrainingEvDocSendForApprovalEventDescTxt, 0, FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelTrainingEvApprovalRequestCode, DATABASE::"Training Evaluation",
         TrainingEvDocApprReqCancelledEventDescTxt, 0, FALSE);
        //Training
    end;

    procedure AddEventPredecessors(EventFunctionName: Code[128])
    begin
        CASE EventFunctionName OF
            RunWorkflowOnApproveApprovalRequestCode:
                BEGIN
                    WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendTrainingEvDocForApprovalCode);

                END;

            RunWorkflowOnRejectApprovalRequestCode:
                BEGIN
                    WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendTrainingEvDocForApprovalCode);
                END;

            RunWorkflowOnDelegateApprovalRequestCode:
                BEGIN
                    WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendTrainingEvDocForApprovalCode);

                END;
        END;
    end;

    /* [EventSubscriber(ObjectType::Codeunit, 1535, 'OnSendTrainingEvForApproval', '', false, false)]
    procedure RunWorkflowOnSendTrainingEvDocForApproval(var TrainingEvaluation: Record "51523219")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendTrainingEvDocForApprovalCode,TrainingEvaluation);
    end; *///TODO

    /* [EventSubscriber(ObjectType::Codeunit, 1535, 'OnCancelTrainingEvApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelTrainingEvApprovalRequest(var TrainingEvaluation: Record "51523219")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelTrainingEvApprovalRequestCode,TrainingEvaluation);
    end; *///TODO

    procedure RunWorkflowOnSendTrainingEvDocForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendTrainingEvDocForApproval'));
    end;

    procedure RunWorkflowOnCancelTrainingEvApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelTrainingEvApprovalRequest'));
    end;

    procedure RunWorkflowOnApproveApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnApproveApprovalRequest'));
    end;

    procedure RunWorkflowOnDelegateApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnDelegateApprovalRequest'));
    end;

    procedure RunWorkflowOnRejectApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnRejectApprovalRequest'));
    end;
}

