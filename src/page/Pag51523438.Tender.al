page 51523438 Tender
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Procurement Request";
    SourceTableView = WHERE("Process Type"=CONST(Tender),
                            Status=FILTER(<>Archived));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(No;Rec.No)
                {
                }
                field(Title;Rec.Title)
                {
                }
                field("Requisition No";Rec."Requisition No")
                {
                }
                field("Creation Date";Rec."Creation Date")
                {
                }
                field("User ID";Rec."User ID")
                {
                }
                field("Supplier Category";Rec."Supplier Category")
                {
                }
                field("Tender Opening Date";Rec."Tender Opening Date")
                {
                }
                field("Tender Closing Date";Rec."Tender Closing Date")
                {
                }
                field("Tender Status";Rec."Tender Status")
                {
                }
            }
            part( "Procurement Request Lines"; "Procurement Request Lines")
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Request for Quotation")
            {
                Caption = 'Request for Quotation';
                action("Select Suppliers")
                {
                    Caption = 'Select Suppliers';
                    Image = SelectField;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523444;
                }
                action("Request for Proposal")
                {
                    Caption = 'Request for Proposal';
                    Image = Replan;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        Text0000: Label 'Are you sure you want to Request for Quoation for record No %1';
                    begin
                        IF CONFIRM(Text0000,TRUE,Rec.No) THEN BEGIN

                       //todo RequestForProposal;

                        END;
                    end;
                }
                action(Bidders)
                {
                    RunObject = Page 51523445;
                }
                action("<Send Approval Request>")
                {
                    Caption = 'Send Approval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = true;

                    trigger OnAction()
                    begin
                       //todo IF ApprovalMgt.CheckTenderRecApprovalsWorkflowEnabled(Rec) THEN
                       //todo ApprovalMgt.OnSendTenderRecForApproval(Rec);
                    end;
                }
                action("Cancel Approval Request")
                {
                    Caption = 'Cancel Approval Request';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = true;

                    trigger OnAction()
                    begin
                       //todo ApprovalMgt.OnCancelTenderRecApprovalRequest(Rec);
                    end;
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
            Rec."Process Type":=Rec."Process Type"::Tender;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
            Rec."Process Type":=Rec."Process Type"::Tender;
    end;

    var
        FileDirectory: Text[100];
        FileName: Text[500];
        ReportID: Integer;
        "Object": Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer: Record Customer;
        Customer2: Record Customer;
        SupplierSelect: Record "Supplier Selection";
        SupplierSelect2: Record "Supplier Selection";
        Mail: Codeunit Mail;
        MailSent: Boolean;
        Subject: Text[250];
        Body: Text[250];
        CCName: Text[30];
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CompInfo: Record "Company Information";

    // procedure RequestForProposal()
    // var
    //     UserSetup: Record "User Setup";
    //     Emp: Record Employee;
    //     SenderName: Text;
    //     SenderAddress: Text;
    //     Recipients: Text;
    //     SMTPMail: Codeunit "400";
    //     ProcurementReqRef: RecordRef;
    //     SearchString: Text;
    //     RecLink: Record "Record Link";
    //     FileMangement: Codeunit "File Management";
    //     NoSuppliers: Integer;
    // begin
    //     //ReportID :=51511025;
    //     NoSuppliers:=0;

    //     SupplierSelect.RESET;
    //     SupplierSelect.SETRANGE("Reference No.",No);
    //     SupplierSelect.SETRANGE(Invited,TRUE);
    //     IF SupplierSelect.FIND('-') THEN BEGIN

    //     Window.OPEN('processing Supplier ######################1##');
    //     Object.GET(Object.Type::Report,'',ReportID);

    //     CompInfo.GET;
    //     SenderAddress:=CompInfo."E-Mail";
    //     SenderName:=CompInfo.Name;//Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";

    //     REPEAT

    //     Subject:='REQUEST FOR QUOTATION '+SupplierSelect."Reference No.";
    //     Body:='Please find attached Quotation';

    //     IF UserSetup.GET(USERID) THEN
    //     BEGIN

    //     //PrequalifiedSupRec.RESET;
    //     //PrequalifiedSupRec.SETRANGE(PrequalifiedSupRec.Name,SupplierSelect."Supplier Name");
    //     //IF  PrequalifiedSupRec.FIND('-') THEN
    //     Recipients:=SupplierSelect."E-mail";

    //     NoSuppliers:=NoSuppliers+1;
    //     SMTPMail.CreateMessage(SenderName,SenderAddress,Recipients,Subject,Body,TRUE);

    //     //REPORT.SAVEASPDF(REPORT::"Request for Quotation",FileName,SupplierSelect); JK Create a report for this
    //     FileName:=FileMangement.ServerTempFileName('.pdf');
    //     SMTPMail.AddAttachment(FileName,'');

    //     SMTPMail.Send();
    //     END;

    //     UNTIL SupplierSelect.NEXT = 0;

    //     MESSAGE('Tender Invite Successfully Sent to %1 Suppliers',NoSuppliers);

    //     Window.CLOSE;
    //     END ELSE ERROR('There are no Suppliers Selected!');
    // end;
}

