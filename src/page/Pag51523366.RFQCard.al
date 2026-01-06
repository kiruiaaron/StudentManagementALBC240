

page 51523366 "RFQ Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "RFQ Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {

                    trigger OnValidate()
                    begin
                        Rec.TESTFIELD("Posting Description");
                    end;
                }
                field(Date; Rec."Posting Date")
                {
                    Caption = 'Date';
                }
                field("<Quotation Closing Date>"; Rec."Expected Closing Date")
                {
                    Caption = 'Quotation Closing Date';
                }
                field("Posting Description"; Rec."Posting Description")
                {
                }
                field("App Status"; Rec."App Status")
                {
                }
                field("Date Received"; Rec."Date Received")
                {
                    Visible = false;
                }
            }
            part("RFQ Lines"; "RFQ Lines")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                Visible = true;
            }
            part(Attachments; "Attachment Factbox")
            {
                Caption = 'Attachments';
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Requisition Actions")
            {
                Caption = 'Requisition Actions';
                action(Attachment)
                {
                    Caption = 'Attachment';
                    Image = Attach;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Attachments;
                 //todo   RunPageLink = "Document No." = FIELD("No.");
                }
                action("Select Requisition Lines")
                {
                    Caption = 'Select Requisition Lines';
                    Image = SelectLineToApply;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PurchaseReqLines: Page PurchaseReqLines;
                        PurchaseReqLine: Record "Purchase Req Line";
                    begin
                        /*
                        CLEAR(PurchaseReqLines);
                        PurchaseReqLine.RESET;
                        PurchaseReqLine.SETRANGE(RFQcreated,FALSE);
                        PurchaseReqLines.GETRFQ("No.");
                        PurchaseReqLines.SETTABLEVIEW(PurchaseReqLine);
                        PurchaseReqLines.RUNMODAL;
                        CurrPage.UPDATE;
                        */
                        InsertRFQLines;

                    end;
                }
                action("Select Suppliers")
                {
                    Caption = 'Select Suppliers';
                    Image = SelectEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Vendor Selection";
                    RunPageLink = RFQ = FIELD("No.");
                }
                action("Request For Quotation")
                {
                    Caption = 'Request For Quotation';
                    Image = CreateBins;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF Rec.Quotation THEN ERROR('Requests for Quotation have already been Created for this Document');
                        IF NOT CONFIRM('Are you sure you want to create Requests for Quotations?') THEN
                            EXIT;

                        PurchasesPayablesSetup.GET;
                        VendorSelection.RESET;
                        VendorSelection.SETRANGE(RFQ, Rec."No.");
                        IF VendorSelection.FINDFIRST THEN BEGIN
                            REPEAT
                                PurchaseHeader.INIT;
                                PurchaseHeader."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Quote Nos.", TODAY, TRUE);
                                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Quote;
                                PurchaseHeader.VALIDATE("Buy-from Vendor No.", VendorSelection."Vendor No");
                                PurchaseHeader."Document Date" := TODAY;
                                PurchaseHeader."Posting Date" := TODAY;
                                //todo PurchaseHeader."Request for Quote No." := Rec."No.";
                                PurchaseHeader."Expected Receipt Date" := Rec."Expected Closing Date";
                                PurchaseHeader.INSERT(TRUE);
                                //move links to purchase quote
                                RecordLinkManagement.CopyLinks(Rec, PurchaseHeader);

                                Lineno := 0;
                                RFQLines.RESET;
                                RFQLines.SETRANGE("Document No.", Rec."No.");
                                IF RFQLines.FINDFIRST THEN
                                    REPEAT
                                        Lineno := Lineno + 1000;
                                        PurchaseLine.INIT;
                                        PurchaseLine."Document No." := PurchaseHeader."No.";
                                        PurchaseLine."Line No." := RFQLines."Line No.";
                                        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                                        /*IF RFQLines.Type=RFQLines.Type::Item THEN
                                          PurchaseLine.Type:=PurchaseLine.Type::Item
                                        ELSE  IF RFQLines.Type=RFQLines.Type::"Non-Stock Item" THEN
                                           PurchaseLine.Type:=PurchaseLine.Type::"Fixed Asset"
                                        ELSE IF RFQLines.Type=RFQLines.Type::Service THEN
                                         PurchaseLine.Type:=PurchaseLine.Type::Item;*/
                                        PurchaseLine.VALIDATE(Type, RFQLines.Type);
                                        //  PurchaseLine.Description:=RFQLines.Description;
                                        //  PurchaseLine."Description 2":=RFQLines."Description 2";
                                        PurchaseLine.VALIDATE("No.", RFQLines."No.");


                                        PurchaseLine.VALIDATE(Quantity, RFQLines.Quantity);
                                        PurchaseLine.VALIDATE("Direct Unit Cost", 0);
                                        PurchaseLine.Description := RFQLines.Description;
                                        PurchaseLine."Description 2" := RFQLines."Description 2";
                                        PurchaseLine.INSERT(TRUE);
                                        ;

                                    UNTIL RFQLines.NEXT = 0;
                                VendorSelection."Quote No" := PurchaseHeader."No.";
                                VendorSelection.MODIFY;
                            UNTIL VendorSelection.NEXT = 0;
                        END ELSE
                            ERROR('Kindly select at least one Vendor');
                        Rec.Quotation := TRUE;
                        Rec.MODIFY;
                        MESSAGE('Requests For Quotation have been successfully created');

                    end;
                }
                action("Print RFQs")
                {
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        CLEAR(PurchaseQuoterpt);
                        Rec.SETRANGE("No.", Rec."No.");
                        PurchaseQuoterpt.SETTABLEVIEW(Rec);
                        PurchaseQuoterpt.RUN;
                    end;
                }
                action("Quote Evaluation Report")
                {
                    Image = PrintChecklistReport;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        CLEAR(QuoteEvaluation);
                        RFQLines.RESET;
                        RFQLines.SETRANGE("Document No.", Rec."No.");
                        QuoteEvaluation.SETTABLEVIEW(RFQLines);
                        QuoteEvaluation.RUN;
                    end;
                }
                action("Create Order(s)")
                {
                    Caption = 'Create Order(s)';
                    Image = CreateBins;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF NOT Rec.Quotation THEN ERROR('Requests for Quotation have  not been Created for this Document');
                        IF NOT CONFIRM('Are you sure you want to create Purchase orders for this document?') THEN
                            EXIT;
                        RFQLines.RESET;
                        RFQLines.SETRANGE("Document No.", Rec."No.");
                        IF RFQLines.FINDFIRST THEN
                            REPEAT
                                RFQLines.TESTFIELD("Vendor Selected");
                            UNTIL RFQLines.NEXT = 0;
                        PurchasesPayablesSetup.GET;
                        PurchasesPayablesSetup.TESTFIELD("Order Nos.");
                        PurchasesPayablesSetup.TESTFIELD("Posted Receipt Nos.");
                        PurchasesPayablesSetup.TESTFIELD("Posted Invoice Nos.");
                        VendorSelection.RESET;
                        VendorSelection.SETRANGE(RFQ, Rec."No.");
                        IF VendorSelection.FINDFIRST THEN BEGIN
                            REPEAT


                                Lineno := 0;
                                RFQLines.RESET;
                                RFQLines.SETRANGE("Document No.", Rec."No.");
                                RFQLines.SETRANGE("Vendor Selected", VendorSelection."Vendor No");
                                IF RFQLines.FINDFIRST THEN BEGIN
                                    PurchaseHeader.INIT;
                                    PurchaseHeader."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Order Nos.", TODAY, TRUE);
                                    PurchaseHeader.VALIDATE("No.");
                                    PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                                    PurchaseHeader.VALIDATE("Buy-from Vendor No.", VendorSelection."Vendor No");
                                    PurchaseHeader.VALIDATE("Document Date", TODAY);
                                    PurchaseHeader.VALIDATE("Posting Date", TODAY);
                                    //todo  PurchaseHeader."Request for Quote No." := Rec."No.";
                                    //todo  PurchaseHeader."PRN No" := RFQLines."Requisition No";
                                    PurchaseHeader."Posting No. Series" := PurchasesPayablesSetup."Posted Invoice Nos.";
                                    PurchaseHeader."Receiving No. Series" := PurchasesPayablesSetup."Posted Receipt Nos.";
                                    PurchaseHeader.VALIDATE("Order Date", TODAY);
                                    PurchaseHeader.INSERT(TRUE);
                                    //move record links to order
                                    RecordLinkManagement.CopyLinks(Rec, PurchaseHeader);

                                    REPEAT
                                        PurchaseLine2.SETRANGE("Document Type", PurchaseLine."Document Type"::Quote);
                                        PurchaseLine2.SETRANGE("Document No.", VendorSelection."Quote No");
                                        PurchaseLine2.SETRANGE("No.", RFQLines."No.");
                                        IF PurchaseLine2.FINDFIRST THEN;

                                        Lineno := Lineno + 1000;
                                        PurchaseLine.INIT;
                                        PurchaseLine."Document No." := PurchaseHeader."No.";
                                        PurchaseLine."Line No." := Lineno;
                                        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                                        /*
                                        IF RFQLines.Type=RFQLines.Type::Item THEN
                                          PurchaseLine.Type:=PurchaseLine.Type::Item
                                        ELSE  IF RFQLines.Type=RFQLines.Type::"Non-Stock Item" THEN
                                           PurchaseLine.Type:=PurchaseLine.Type::"Fixed Asset"
                                        ELSE IF RFQLines.Type=RFQLines.Type::Service THEN
                                         PurchaseLine.Type:=PurchaseLine.Type::Item;*/
                                        //MESSAGE(RFQLines."Requisition No");
                                        PurchaseLine.Type := RFQLines.Type;

                                        PurchaseLine.VALIDATE("No.", RFQLines."No.");
                                        PurchaseLine.VALIDATE(Quantity, RFQLines.Quantity);
                                        PurchaseLine.VALIDATE("Direct Unit Cost", PurchaseLine2."Direct Unit Cost");
                                        //todo  PurchaseLine."PR NO" := RFQLines."Requisition No";
                                        //todo  PurchaseLine."PR NO Line" := RFQLines."Requisition LineNo";
                                        PurchaseLine.INSERT(TRUE);
                                        ;

                                    UNTIL RFQLines.NEXT = 0;
                                END;

                                VendorSelection."Order No" := PurchaseHeader."No.";
                                VendorSelection.MODIFY;
                            UNTIL VendorSelection.NEXT = 0;
                        END ELSE
                            ERROR('Kindly select at least one Vendor');
                        Rec.Status := Rec.Status::Processed;
                        Rec.MODIFY;
                        MESSAGE('Purchase Orders for this document have been successfully created');

                    end;
                }
                action(Release)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to release this RFQ?') THEN BEGIN
                            REC.Status := Rec.Status::Approved;
                            Rec.MODIFY;
                            MESSAGE('Successfully released');
                            CurrPage.CLOSE;
                        END;
                    end;
                }
                action(ReOpen)
                {
                    Caption = 'ReOpen';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to ReOpen this RFQ?') THEN BEGIN
                            Rec.Status := Rec.Status::New;
                            Rec.MODIFY;
                            MESSAGE('Successfully released');
                            CurrPage.CLOSE;
                        END;
                    end;
                }
                action("Send For Reveiw")
                {
                    Image = SendApprovalRequest;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to Send this RFQ for Review?') THEN BEGIN
                            Rec."App Status" := REC."App Status"::Pending;
                            Rec.MODIFY;
                            MESSAGE('Successfully sent for Review');
                            CurrPage.CLOSE;
                        END;
                    end;
                }
                action("Approved For Purchase Order")
                {
                    Image = Approve;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to Approve for Order Creation?') THEN BEGIN
                            Rec."App Status" := Rec."App Status"::Approved;
                            Rec.MODIFY;
                            MESSAGE('Successfully Approved For Order Creation');
                            CurrPage.CLOSE;
                        END;
                    end;
                }
                action("Reject ")
                {
                    Image = Reject;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to Reject this RFQ?') THEN BEGIN
                            Rec."App Status" := Rec."App Status"::Rejected;
                            REC.MODIFY;
                            MESSAGE('Successfully rejected');
                            CurrPage.CLOSE;
                        END;
                    end;
                }
            }
            group(" ")
            {
                action(Send)
                {
                    Caption = 'Send Email';
                    Image = SendEmailPDF;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Rec.RESET;
                        Rec.SETRANGE("No.", Rec."No.");
                        REPORT.RUNMODAL(REPORT::"E-Mail Sender-Report(RFQ)", TRUE, FALSE, Rec);
                    end;
                }
            }
        }
    }

    var
        "Dimension Value": Record "Dimension Value";
        User: Record "User Setup";
        "Department Name": Text[50];
        "User Name": Text[50];
        InternalRequisition: Record "Purchase Req Header";
        subject: Text[30];
        lastNo: Integer;
        hremp: Record "HR Employee";
        //  MailProcessor: Automation;
        Employees: Record "HR Employee";
        mSubject: Text[250];
        mContent: Text[250];
        mEmails: Text[250];
        //   Mail: Codeunit "400";
        //  SMTPSetup: Record 409;
        Names: Text[250];
        "HR Employee": Record "HR Employee";
        Approvers: Record "HR Employee";
        Company: Record "Control InformationL";
        purchsetup: Record "Purchases & Payables Setup";
        PurchaseHeader: Record 38;
        PurchaseLine: Record 39;
        VendorSelection: Record "Vendor Selection";
        Lineno: Integer;
        PurchaseReqLine: Record "Purchase Req Line";
        NoSeriesManagement: Codeunit "No. Series";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        PurchaseHeader2: Record 38;
        PurchaseQuoterpt: Report "RFQ Report";
        QuoteEvaluation: Report "Quote Evaluation";
        PurchaseReqLine2: Record "Purchase Req Line";
        PurchaseLine2: Record 39;
        RFQLines: Record "RFQ Lines";
        RecordLinkManagement: Codeunit 447;
        DocumentAttachmentManagement: Codeunit "Document Attachment Management";

    local procedure InsertRFQLines()
    var
        PurchaseReqLines: Page PurchaseReqLines;
        PurchaseReqLine: Record "Purchase Req Line";
        SelectedPurchaseRequisitionLine: Record "Purchase Req Line";
        Counter: Integer;
        RFQLines2: Record "RFQ Lines";
    begin

        RFQLines.RESET;
        RFQLines.SETRANGE("Document No.", Rec."No.");
        IF RFQLines.FINDLAST THEN
            Lineno := RFQLines."Line No."
        ELSE
            Lineno := 0;

        PurchaseReqLines.LOOKUPMODE(TRUE);
        IF PurchaseReqLines.RUNMODAL = ACTION::LookupOK THEN BEGIN
            PurchaseReqLines.SetSelection(SelectedPurchaseRequisitionLine);
            Counter := SelectedPurchaseRequisitionLine.COUNT;
            IF Counter > 0 THEN BEGIN
                IF SelectedPurchaseRequisitionLine.FINDSET THEN
                    REPEAT
                        Lineno := Lineno + 1000;
                        RFQLines2.INIT;
                        RFQLines2."Document Type" := RFQLines2."Document Type"::"Quotation Request";
                        ;
                        RFQLines2."Document No." := Rec."No.";
                        RFQLines2."Line No." := Lineno;
                        IF SelectedPurchaseRequisitionLine.Type = SelectedPurchaseRequisitionLine.Type::Item THEN
                            RFQLines2.Type := RFQLines2.Type::Item
                        ELSE IF SelectedPurchaseRequisitionLine.Type = SelectedPurchaseRequisitionLine.Type::"Non-Stock Item" THEN
                            RFQLines2.Type := RFQLines2.Type::"Fixed Asset"
                        ELSE IF SelectedPurchaseRequisitionLine.Type = SelectedPurchaseRequisitionLine.Type::Service THEN
                            RFQLines2.Type := RFQLines2.Type::"G/L Account";
                        RFQLines2."No." := SelectedPurchaseRequisitionLine."Type No.";
                        //  RFQLines2.VALIDATE("No.");
                        RFQLines2."Requisition No" := SelectedPurchaseRequisitionLine."No.";
                        RFQLines2."Requisition LineNo" := SelectedPurchaseRequisitionLine."Line No.";
                        RFQLines2.Description := SelectedPurchaseRequisitionLine.Description;
                        RFQLines2.Specifications := SelectedPurchaseRequisitionLine.Specification;
                        RFQLines2.VALIDATE(Quantity, SelectedPurchaseRequisitionLine.Qty);
                        RFQLines2.INSERT;

                        SelectedPurchaseRequisitionLine.RFQcreated := TRUE;
                        SelectedPurchaseRequisitionLine.MODIFY;
                    UNTIL SelectedPurchaseRequisitionLine.NEXT = 0;
                //Move links from purchase req to rfq
                InternalRequisition.RESET;
                InternalRequisition.SETRANGE("No.", SelectedPurchaseRequisitionLine."No.");
                IF InternalRequisition.FINDFIRST THEN BEGIN
                    RecordLinkManagement.CopyLinks(InternalRequisition, Rec);
                    //move attachments
                    DocumentAttachmentManagement.MoveAttachment(InternalRequisition."No.", Rec."No.");

                END;
            END ELSE
                MESSAGE('No Line Was Selected');
        END;
    end;
}

