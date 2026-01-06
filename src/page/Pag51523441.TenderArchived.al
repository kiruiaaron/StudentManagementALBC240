

page 51523441 "Tender-Archived"
{
    // s

    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Procurement Request";
    SourceTableView = WHERE("Process Type" = CONST(Tender),
                            Status = FILTER(Archived));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(No; Rec.No)
                {
                }
                field(Title; Rec.Title)
                {
                }
                field("Requisition No"; Rec."Requisition No")
                {
                }
                field("Procurement Plan No"; Rec."Procurement Plan No")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Supplier Category"; Rec."Supplier Category")
                {
                }
            }
            part("Procurement Request Lines"; "Procurement Request Lines")
            {
                SubPageLink = "Requisition No" = FIELD(No);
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
                Enabled = false;
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Process Type" := Rec."Process Type"::RFP;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Process Type" := Rec."Process Type"::RFP;
    end;

    var
        FileDirectory: Text[100];
        FileName: Text[500];
        ReportID: Integer;
        // "Object": Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer: Record Customer;
        Customer2: Record Customer;
        SupplierSelect: Record "Supplier Selection";
        SupplierSelect2: Record "Supplier Selection";
        Mail: Codeunit 397;
        MailSent: Boolean;
        Subject: Text[250];
        Body: Text[250];
        CCName: Text[30];
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CompInfo: Record 79;

    procedure RequestForProposal()
    var
        UserSetup: Record "User Setup";
        Emp: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: Text;
        //todo SMTPMail: Codeunit "400";
        ProcurementReqRef: RecordRef;
        SearchString: Text;
        RecLink: Record 2000000068;
        FileMangement: Codeunit 419;
        NoSuppliers: Integer;
    begin
        /*ReportID :=51511025;
        NoSuppliers:=0;
        
        Window.OPEN('processing Supplier ######################1##');
        Object.GET(Object.Type::Report,'',ReportID);
        
        CompInfo.GET;
        SenderAddress:=CompInfo."Administrator Email";
        SenderName:=CompInfo.Name;//Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";
        
        SupplierSelect.RESET;
        SupplierSelect.SETRANGE("Reference No.",No);
        SupplierSelect.SETRANGE(Invited,TRUE);
        IF SupplierSelect.FIND('-') THEN BEGIN
        REPEAT
        
        Subject:='REQUEST FOR QUOTATION '+SupplierSelect."Reference No.";
        Body:='Please find attached Quotation';
        
        IF UserSetup.GET(USERID) THEN
        BEGIN
        
        PrequalifiedSupRec.RESET;
        PrequalifiedSupRec.SETRANGE(PrequalifiedSupRec.Name,SupplierSelect."Supplier Name");
        IF  PrequalifiedSupRec.FIND('-') THEN
        Recipients:=PrequalifiedSupRec."E-mail";
        
        NoSuppliers:=NoSuppliers+1;
        SMTPMail.CreateMessage(SenderName,SenderAddress,Recipients,Subject,Body,TRUE);
        
        REPORT.SAVEASPDF(REPORT::"Request for Quotation",FileName,SupplierSelect);
        FileName:=FileMangement.ServerTempFileName('.pdf');
        SMTPMail.AddAttachment(FileName,'');
        
        SMTPMail.Send();
        END;
        
        UNTIL SupplierSelect.NEXT = 0;
        
        MESSAGE('RFP Successfully Sent to %1 Suppliers',NoSuppliers);
        END;
        Window.CLOSE;
        *///jk

    end;
}

