page 51523733 "Contract Approval"
{
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Invoice,Request Approval';
    RefreshOnActivate = true;
    SourceTable = "Contract Approval";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No.";Rec."No.")
                {
                }
                field("Contract Draft No.";Rec."Contract Draft No.")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Party A";Rec."Party A")
                {
                }
                field("Party B";Rec."Party B")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Duration (Years)";Rec."Duration (Years)")
                {
                }
                field("Expected Completion Date";Rec."Expected Completion Date")
                {
                }
                field("Within Budget?";Rec."Within Budget?")
                {
                }
                field("Date of Approval";Rec."Date of Approval")
                {
                }
                field("Pending Approvals";Rec."Pending Approvals")
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field("Created Date";Rec."Created Date")
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Attachments)
            {
                Caption = 'Attachments';
            }
            action("Attach Document")
            {
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Please select a File...';
                    Text001: Label 'Document attached successfully';
                    IStream: InStream;
                    FileName: Text;
                    OStream: OutStream;
                begin
                    Rec.TESTFIELD(Status,Rec.Status::New);

                    IF Rec.Attachment.HASVALUE THEN BEGIN
                      IF CONFIRM('Attachment already exist. Do you want to replace?',TRUE) THEN BEGIN
                        IF UPLOADINTOSTREAM(Text000,'','All Files (*.pdf*)|*.pdf*',FileName,IStream) THEN BEGIN
                          Rec.Attachment.CREATEOUTSTREAM(OStream);
                          COPYSTREAM(OStream,IStream);
                        END;
                      END ELSE
                        EXIT;
                    END ELSE BEGIN
                      IF UPLOADINTOSTREAM(Text000,'',FileManagement.GetToFilterText('', '.pdf'),FileName,IStream) THEN BEGIN
                        Rec.Attachment.CREATEOUTSTREAM(OStream);
                        COPYSTREAM(OStream,IStream);
                      END;
                    END;
                    Rec.Attached:=TRUE;
                    IF Rec.MODIFY THEN
                      MESSAGE(Text001);
                end;
            }
            action("Download Document")
            {
                Image = ViewOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    FileName: Text[50];
                    Text000: Label 'Downloading File...';
                    IStream: InStream;
                begin
                    CLEAR(FileName);
                    FileName:='CONTRACT-'+Rec."No."+'.pdf';

                    Rec.CALCFIELDS(Attachment);
                    IF NOT Rec.Attachment.HASVALUE THEN
                      EXIT;
                    Rec.Attachment.CREATEINSTREAM(IStream);
                    DOWNLOADFROMSTREAM(IStream,Text000,'','',FileName);
                end;
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedOnly = true;
                    ToolTip = 'Send an approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        Error001: Label 'Attachment is missing';
                    begin
                        Rec.TESTFIELD("Campus Code");
                        Rec.TESTFIELD("Party B");
                        Rec.TESTFIELD(Description);
                        Rec.TESTFIELD("Duration (Years)");
                        Rec.TESTFIELD("Contract Draft No.");
                        //TESTFIELD("Date of Approval");

                        IF NOT Rec.Attached THEN
                          ERROR(Error001);

                     //todo   IF ApprovalsMgmt.CheckContractApprovalApprovalPossible(Rec) THEN
                     //todo     ApprovalsMgmt.OnSendContractApprovalForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    PromotedOnly = true;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                       //todo ApprovalsMgmt.OnCancelContractApprovalApprovalRequest(Rec);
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
                    end;
                }
            }
            group(Prints)
            {
                Caption = 'Print';
                Image = Print;
                action(Print)
                {
                    ApplicationArea = Basic,Suite;
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';

                    trigger OnAction()
                    begin
                        Rec.TESTFIELD(Status,Rec.Status::Approved);
                        //todo REPORT.RUN(REPORT::"Contract Approval Form",TRUE,FALSE,Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        IF Rec.Status=Rec.Status::New THEN
          CurrPage.EDITABLE(TRUE)
        ELSE
          CurrPage.EDITABLE(FALSE)
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        FileManagement: Codeunit "File Management";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RECORDID);
        IF Rec.Status=Rec.Status::Approved THEN
          OpenApprovalEntriesExist:=TRUE;
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RECORDID);
    end;
}

