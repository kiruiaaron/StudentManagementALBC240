table 51523411 "Approval Entry-Archive"
{
    Caption = 'Approval Entry-Archive';
    // DrillDownPageID = 658;
    // LookupPageID = 658;

    fields
    {
        field(1;"Table ID";Integer)
        {
            Caption = 'Table ID';
        }
        field(2;"Document Type";Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,Training Application,Training Evaluation,Recruitment Need,Tender,Employee Requisition,Imprest,Payment,Imprest Surrender,Clearanace,Leave,SalaryAdvance,Memo,Fleet,LecturerPayroll,EmployeeAppraisal,MainPayroll,StaffAppraisal,JBatch,Space Booking';

            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition","Training Application","Training Evaluation","Recruitment Need",Tender,"Employee Requisition",Imprest,Payment,"Imprest Surrender",Clearanace,Leave,SalaryAdvance,Memo,Fleet,LecturerPayroll,EmployeeAppraisal,MainPayroll,StaffAppraisal,JBatch,"Space Booking";
        }
        field(3;"Document No.";Code[20])
        {
            Caption = 'Document No.';
        }
        field(4;"Sequence No.";Integer)
        {
            Caption = 'Sequence No.';
        }
        field(5;"Approval Code";Code[20])
        {
            Caption = 'Approval Code';
        }
        field(6;"Sender ID";Code[50])
        {
            Caption = 'Sender ID';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;

            trigger OnLookup()
            begin
              ///TODO  UserMgt.LookupUserID("Sender ID");
            end;
        }
        field(7;"Salespers./Purch. Code";Code[10])
        {
            Caption = 'Salespers./Purch. Code';
        }
        field(8;"Approver ID";Code[50])
        {
            Caption = 'Approver ID';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;

            trigger OnLookup()
            begin
              //TODO  UserMgt.LookupUserID("Approver ID");
            end;
        }
        field(9;Status;Option)
        {
            Caption = 'Status';
            OptionCaption = 'Created,Open,Canceled,Rejected,Approved';
            OptionMembers = Created,Open,Canceled,Rejected,Approved;

            trigger OnValidate()
            begin
                IF (xRec.Status = Status::Created) AND (Status = Status::Open) THEN
                  "Date-Time Sent for Approval" := CREATEDATETIME(TODAY,TIME);
            end;
        }
        field(10;"Date-Time Sent for Approval";DateTime)
        {
            Caption = 'Date-Time Sent for Approval';
        }
        field(11;"Last Date-Time Modified";DateTime)
        {
            Caption = 'Last Date-Time Modified';
        }
        field(12;"Last Modified By User ID";Code[50])
        {
            Caption = 'Last Modified By User ID';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;

            trigger OnLookup()
            begin
               //TODO UserMgt.LookupUserID("Last Modified By User ID");
            end;
        }
        field(13;Comment;Boolean)
        {
            CalcFormula = Exist("Approval Comment Line" WHERE ("Table ID"=FIELD("Table ID"),
                                                               "Record ID to Approve"=FIELD("Record ID to Approve"),
                                                               "Workflow Step Instance ID"=FIELD("Workflow Step Instance ID")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14;"Due Date";Date)
        {
            Caption = 'Due Date';
        }
        field(15;Amount;Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
        }
        field(16;"Amount (LCY)";Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
        }
        field(17;"Currency Code";Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(18;"Approval Type";Option)
        {
            Caption = 'Approval Type';
            OptionCaption = 'Workflow User Group,Sales Pers./Purchaser,Approver';
            OptionMembers = "Workflow User Group","Sales Pers./Purchaser",Approver;
        }
        field(19;"Limit Type";Option)
        {
            Caption = 'Limit Type';
            OptionCaption = 'Approval Limits,Credit Limits,Request Limits,No Limits';
            OptionMembers = "Approval Limits","Credit Limits","Request Limits","No Limits";
        }
        field(20;"Available Credit Limit (LCY)";Decimal)
        {
            Caption = 'Available Credit Limit (LCY)';
        }
        field(21;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Record ID to Approve"=FIELD("Record ID to Approve"),
                                                        Status=FILTER(Created|Open),
                                                        "Workflow Step Instance ID"=FIELD("Workflow Step Instance ID")));
            Caption = 'Pending Approvals';
            FieldClass = FlowField;
        }
        field(22;"Record ID to Approve";RecordID)
        {
            Caption = 'Record ID to Approve';
        }
        field(23;"Delegation Date Formula";DateFormula)
        {
            Caption = 'Delegation Date Formula';
        }
        field(26;"Number of Approved Requests";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Record ID to Approve"=FIELD("Record ID to Approve"),
                                                        Status=FILTER(Approved),
                                                        "Workflow Step Instance ID"=FIELD("Workflow Step Instance ID")));
            Caption = 'Number of Approved Requests';
            FieldClass = FlowField;
        }
        field(27;"Number of Rejected Requests";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Record ID to Approve"=FIELD("Record ID to Approve"),
                                                        Status=FILTER(Rejected),
                                                        "Workflow Step Instance ID"=FIELD("Workflow Step Instance ID")));
            Caption = 'Number of Rejected Requests';
            FieldClass = FlowField;
        }
        field(29;"Entry No.";Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(30;"Workflow Step Instance ID";Guid)
        {
            Caption = 'Workflow Step Instance ID';
        }
        field(31;"Related to Change";Boolean)
        {
            CalcFormula = Exist("Workflow - Record Change" WHERE ("Workflow Step Instance ID"=FIELD("Workflow Step Instance ID"),
                                                                  "Record ID"=FIELD("Record ID to Approve")));
            Caption = 'Related to Change';
            FieldClass = FlowField;
        }
        field(32;"Student No.";Code[20])
        {
        }
        field(33;"Student Name";Text[50])
        {
        }
        field(34;Semester;Code[20])
        {
        }
        field(35;Stage;Code[20])
        {
        }
        field(36;Programme;Code[20])
        {
        }
        field(37;"Academic Year";Code[20])
        {
        }
        field(38;"Delegate By";Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
    }

    keys
    {
        key(Key1;"Entry No.")
        {
        }
        key(Key2;"Record ID to Approve","Workflow Step Instance ID","Sequence No.")
        {
        }
        key(Key3;"Table ID","Document Type","Document No.","Sequence No.","Record ID to Approve")
        {
        }
        key(Key4;"Approver ID",Status)
        {
        }
        key(Key5;"Sender ID")
        {
        }
        key(Key6;"Due Date")
        {
        }
        key(Key7;"Table ID","Record ID to Approve",Status,"Workflow Step Instance ID","Sequence No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        "Last Date-Time Modified" := CREATEDATETIME(TODAY,TIME);
        "Last Modified By User ID" := USERID;
    end;

    var
        UserMgt: Codeunit "418";
        PageManagement: Codeunit "700";
        RecNotExistTxt: Label 'The record does not exist.';
        ChangeRecordDetailsTxt: Label '; %1 changed from %2 to %3', Comment='Prefix = Record information %1 = field caption %2 = old value %3 = new value. Example: Customer 123455; Credit Limit changed from 100.00 to 200.00';

    procedure ShowRecord()
    var
        RecRef: RecordRef;
    begin
        IF NOT RecRef.GET("Record ID to Approve") THEN
          EXIT;
        RecRef.SETRECFILTER;
        PageManagement.PageRun(RecRef);
    end;

    procedure RecordCaption(): Text
    var
        "Object": Record Object;
        RecRef: RecordRef;
        PageNo: Integer;
    begin
        IF NOT RecRef.GET("Record ID to Approve") THEN
          EXIT;
        PageNo := PageManagement.GetPageID(RecRef);
        IF PageNo = 0 THEN
          EXIT;
        Object.GET(Object.Type::Page,'',PageNo);
        Object.CALCFIELDS(Caption);
        EXIT(STRSUBSTNO('%1 %2',Object.Caption,"Document No."));
    end;

    procedure RecordDetails(): Text
    var
        SalesHeader: Record "36";
        PurchHeader: Record "Purchase Header";
        RecRef: RecordRef;
        ChangeRecordDetails: Text;
    begin
        IF NOT RecRef.GET("Record ID to Approve") THEN
          EXIT(RecNotExistTxt);

        ChangeRecordDetails := GetChangeRecordDetails;

        CASE RecRef.NUMBER OF
          DATABASE::"Sales Header":
            BEGIN
              RecRef.SETTABLE(SalesHeader);
              SalesHeader.CALCFIELDS(Amount);
              EXIT(STRSUBSTNO('%1 ; %2: %3',SalesHeader."Sell-to Customer Name",
                  SalesHeader.FIELDCAPTION(Amount),SalesHeader.Amount));
            END;
          DATABASE::"Purchase Header":
            BEGIN
              RecRef.SETTABLE(PurchHeader);
              PurchHeader.CALCFIELDS(Amount);
              EXIT(STRSUBSTNO('%1 ; %2: %3',PurchHeader."Buy-from Vendor Name",
                  PurchHeader.FIELDCAPTION(Amount),PurchHeader.Amount));
            END;
          ELSE
            EXIT(FORMAT("Record ID to Approve",0,1) + ChangeRecordDetails);
        END;
    end;

    procedure IsOverdue(): Boolean
    begin
        EXIT((Status IN [Status::Created,Status::Open]) AND ("Due Date" < TODAY));
    end;

    procedure GetCustVendorDetails(var CustVendorNo: Code[20];var CustVendorName: Text[50])
    var
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "36";
        Customer: Record Customer;
        RecRef: RecordRef;
    begin
        IF NOT RecRef.GET("Record ID to Approve") THEN
          EXIT;

        CASE "Table ID" OF
          DATABASE::"Purchase Header":
            BEGIN
              RecRef.SETTABLE(PurchaseHeader);
              CustVendorNo := PurchaseHeader."Pay-to Vendor No.";
              CustVendorName := PurchaseHeader."Pay-to Name";
            END;
          DATABASE::"Sales Header":
            BEGIN
              RecRef.SETTABLE(SalesHeader);
              CustVendorNo := SalesHeader."Bill-to Customer No.";
              CustVendorName := SalesHeader."Bill-to Name";
            END;
          DATABASE::Customer:
            BEGIN
              RecRef.SETTABLE(Customer);
              CustVendorNo := Customer."No.";
              CustVendorName := Customer.Name;
            END;
        END;
    end;

    procedure GetChangeRecordDetails() ChangeDetails: Text
    var
        WorkflowRecordChange: Record "1525";
        OldValue: Text;
        NewValue: Text;
    begin
        WorkflowRecordChange.SETRANGE("Record ID","Record ID to Approve");
        WorkflowRecordChange.SETRANGE("Workflow Step Instance ID","Workflow Step Instance ID");

        IF WorkflowRecordChange.FINDSET THEN
          REPEAT
            WorkflowRecordChange.CALCFIELDS("Field Caption");
            NewValue := WorkflowRecordChange.GetFormattedNewValue(TRUE);
            OldValue := WorkflowRecordChange.GetFormattedOldValue(TRUE);
            ChangeDetails += STRSUBSTNO(ChangeRecordDetailsTxt,WorkflowRecordChange."Field Caption",
                OldValue,NewValue);
          UNTIL WorkflowRecordChange.NEXT = 0;
    end;

    procedure CanCurrentUserEdit(): Boolean
    var
        UserSetup: Record "User Setup";
    begin
        IF NOT UserSetup.GET(USERID) THEN
          EXIT(FALSE);
        EXIT((UserSetup."User ID" IN ["Sender ID","Approver ID"]) OR UserSetup."Approval Administrator");
    end;

    procedure MarkAllWhereUserisApproverOrSender()
    var
        UserSetup: Record "User Setup";
    begin
        IF UserSetup.GET(USERID) AND UserSetup."Approval Administrator" THEN
          EXIT;
        FILTERGROUP(-1); // Used to support the cross-column search
        //SETRANGE("Approver ID",USERID);
        SETRANGE("Sender ID",USERID);
        IF FINDSET THEN
          REPEAT
            MARK(TRUE);
          UNTIL NEXT = 0;
        MARKEDONLY(TRUE);
    end;
}

