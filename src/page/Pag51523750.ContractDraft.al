page 51523750 "Contract Draft"
{
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Invoice,Request Approval';
    RefreshOnActivate = true;
    SourceTable = "Contract Draft";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No.";Rec."No.")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Contract Initiation No.";Rec."Contract Initiation No.")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field(Description2;Rec.Description2)
                {
                    Caption = 'Comments';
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
                        Error000: Label 'Procurement Plan %1 has no lines';
                        Error001: Label 'Procurement Plan %1 is not balanced';
                        Error002: Label '%1 cannot exceed %2';
                        Error003: Label 'Attachment does not exist';
                    begin
                        IF NOT Rec.Attached THEN
                          ERROR(Error003);

                        Rec.TESTFIELD("Campus Code");
                        Rec.TESTFIELD(Description2);
                        Rec.TESTFIELD("Contract Initiation No.");
                      //todo  IF ApprovalsMgmt.CheckContractDraftApprovalPossible(Rec) THEN
                       //todo   ApprovalsMgmt.OnSendContractDraftForApproval(Rec);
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
                     //todo   ApprovalsMgmt.OnCancelContractDraftApprovalRequest(Rec);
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
        }
    }

    var
        FileManagement: Codeunit "File Management";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
}

