
table 51523180 "Purchase Req Header"
{
    DrillDownPageID = 51523548;
    LookupPageID = 51523548;

    fields
    {
        field(1; "No."; Code[20])
        {
            Description = 'Stores the unique identifier of the requisition in the database';
            Editable = false;
            NotBlank = false;
        }
        field(2; "Document Date"; Date)
        {
            Description = 'Stores the date when teh requisition was stored in the database';
            NotBlank = false;
        }
        field(3; "Date Requisitioned"; Date)
        {
            Description = 'Stores the date when the requisition was made';
            NotBlank = false;
        }
        field(4; "Date Required"; Date)
        {
            Description = 'Stores the date when the Requisition should have been met by';

            trigger OnValidate()
            begin
                PurchSetup.GET;

                IF "Date Required" < CALCDATE('2W', WORKDATE) THEN;
                //todo ERROR(PurchSetup."Purchase Requisition Message");
            end;
        }
        field(5; "Requisitioned By"; Text[50])
        {
            Description = 'Stores the name of the person who requisitioned for the items';
            NotBlank = false;

            trigger OnValidate()
            begin
                Populateuserdetails("Requisitioned By");
            end;
        }
        field(6; Campus; Code[20])
        {
            Description = 'Stores the reference of the department that the requisition was raised for';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(7; Remarks; Text[100])
        {
            Description = 'Stores the remarks that the user might make in relation to the requisition in the database';
        }
        field(8; "Entered By"; Code[30])
        {
            Description = 'Stores the code reference of the user who inserted the requisition into the database';
            NotBlank = false;
        }
        field(9; "Units Due"; Decimal)
        {
            CalcFormula = Sum("Store Requisition Lines"."Total Units Due" WHERE("No." = FIELD("No.")));
            Description = 'Stores the total number of units requisitioned in the database';
            FieldClass = FlowField;
        }
        field(10; "Units Issued"; Decimal)
        {
            CalcFormula = Sum("Store Requisition Lines"."Total Units Issued" WHERE("No." = FIELD("No.")));
            Description = 'Stores the total number of units that have been issued in the database';
            FieldClass = FlowField;
        }
        field(11; Status; Option)
        {
            Description = 'Stores the status of the requisition in the database. This can be New,Pending,Approved,Rejected,Completed';
            OptionCaption = 'New,Pending,Approved,Rejected,Processed';
            OptionMembers = New,Pending,Approved,Rejected,Processed;
        }
        field(12; "No. Series"; Code[10])
        {
            Description = 'Stores the reference to the number series in the database';
            TableRelation = "No. Series".Code;
        }
        field(13; Remaining; Decimal)
        {
            Description = 'Stores the remaining quantity in the database';
        }
        field(14; Select; Boolean)
        {
        }
        field(15; "Prepared By"; Code[30])
        {
        }
        field(16; "Date Prepared"; Date)
        {
        }
        field(17; "Time Prepared"; Time)
        {
        }
        field(18; "HOD Approved By"; Code[30])
        {
        }
        field(19; "HOD Approved Date"; Date)
        {
        }
        field(20; "HOD Approved Time"; Time)
        {
        }
        field(21; "MD Approved By"; Code[30])
        {
        }
        field(22; "MD Approved Date"; Date)
        {
        }
        field(23; "MD Approved Time"; Time)
        {
        }
        field(24; "Approval Remarks"; Text[100])
        {
        }
        field(25; "MD Remarks"; Text[100])
        {
            Caption = 'HoF Remarks';
        }
        field(26; "Store Remarks"; Text[100])
        {
        }
        field(27; "Capex Code"; Code[10])
        {
            Description = 'Stores the reference to the approved capex requisition that is tied to the purchase requisition';
        }
        field(28; "Procurement Approved By"; Code[10])
        {
        }
        field(29; "Procurement Approved Date"; Date)
        {
        }
        field(30; "Procurement Approved Time"; Time)
        {
        }
        field(31; "Budget Remarks"; Text[100])
        {
        }
        field(32; "Order Created"; Boolean)
        {
        }
        field(33; Quotation; Boolean)
        {
        }
        field(34; "Restricted Tender"; Boolean)
        {
        }
        field(35; "National Open Tender"; Boolean)
        {
        }
        field(36; "International Tender"; Boolean)
        {
        }
        field(37; "HOD Action"; Code[30])
        {
            Description = 'Track The action Done By HOD';
        }
        field(40; "Direct Tender"; Boolean)
        {
        }
        field(41; "Request Proposal"; Boolean)
        {
        }
        field(42; "Item Dept"; Code[10])
        {
            Description = 'Item Approval Departments';
        }
        field(43; "Items HOD Approved By"; Code[10])
        {
        }
        field(44; "Items HOD Approved Date"; Date)
        {
        }
        field(45; "Items HOD Approved Time"; Time)
        {
        }
        field(46; "Items HOD Action"; Code[30])
        {
        }
        field(47; "Finance Action"; Code[30])
        {
        }
        field(48; "Principal Action"; Code[30])
        {
        }
        field(49; "Gen Approval"; Code[20])
        {
            InitValue = 'PENDING';
        }
        field(50; "User Approval ID"; Text[50])
        {
        }
        field(51; "HOD Approval ID"; Text[50])
        {
        }
        field(52; "Finance Approval ID"; Text[50])
        {
        }
        field(53; "Budget Holder ID"; Text[50])
        {
        }
        field(54; "Budget Holder Approval Date"; Date)
        {
        }
        field(55; "Budget Holder Approval Time"; Time)
        {
        }
        field(56; AppStatus; Option)
        {
            OptionMembers = User,"Pending HOD","Pending Officer",Complete,Rejected;
        }
        field(57; "Procurement Remarks"; Text[100])
        {
        }
        field(58; "Sent Back by"; Code[30])
        {
        }
        field(59; "Sent Back On"; Date)
        {
        }
        field(60; "Sent Back At"; Time)
        {
        }
        field(61; "is HOD?"; Boolean)
        {
        }
        field(62; Department; Code[20])
        {
            NotBlank = true;
            //todo  TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(DEPARTMENT));
        }
        field(63; "Dept. Name"; Text[50])
        {
        }
        field(64; "HOD ID"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(65; "Proc Officer ID"; Code[30])
        {
            TableRelation = "User Setup"."User ID";

            trigger OnValidate()
            begin
                IF "Proc Officer ID" <> '' THEN
                    "Date Allocated" := WORKDATE;
            end;
        }
        field(66; "No of Approvals"; Integer)
        {
            /*  CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST("Purchase Requisition"),
                                                         "Document No." = FIELD("No."),
                                                         Status = FILTER(Open | Created | Approved))); *///todo
            Editable = false;
            FieldClass = FlowField;
        }
        field(67; "Pending  Approvals"; Integer)
        {
            /*  CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST("Purchase Requisition"),
                                                         "Document No." = FIELD("No."),
                                                         Status = FILTER(Open | Created))); *///todo
            Editable = false;
            FieldClass = FlowField;
        }
        field(68; "Document Type"; Option)
        {
            OptionCaption = 'Purchase Requisition,RFQ';
            OptionMembers = "Purchase Requisition",RFQ;
        }
        field(69; "Approval Status"; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(70; "CEO Comments"; Text[120])
        {
        }
        field(71; "LPO Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(72; "Estimated Cost"; Decimal)
        {
            CalcFormula = Sum("Purchase Req Line"."Estimated Cost" WHERE("No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(73; "Requires Committee Approval"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(74; "Commitee Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(75; "Committee Approval Date"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(76; "Committee Approval Comment"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(77; "Memo No."; Code[20])
        {
            DataClassification = ToBeClassified;
            InitValue = '<UNDEFINED>';
            TableRelation = "Memo Header"."No." WHERE("Approval Status" = FILTER(Approved),
                                                     "Department Code" = FIELD(Department),
                                                     "User ID" = FIELD("Requisitioned By"));

            trigger OnValidate()
            begin
                MemoHeaderRec.RESET;
                MemoHeaderRec.SETRANGE("No.", "Memo No.");
                IF MemoHeaderRec.FINDFIRST THEN BEGIN
                    RecordLinkManagementCu.CopyLinks(MemoHeaderRec, Rec);
                    //move attachments
                    DocumentAttachmentManagement.MoveAttachment("Memo No.", "No.");
                END;
            end;
        }
        field(78; "RFQ Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(79; Rejected; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(80; "Sourcing Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Multiple Sourcing,Single Sourcing';
            OptionMembers = "Multiple Sourcing","Single Sourcing";
        }
        field(81; "Date Allocated"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(115; "Graduation Memo No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Memo Header"."No." WHERE("Approval Status" = FILTER(Approved),
                                                     "Department Code" = FIELD(Department));

            trigger OnValidate()
            var
                FileAttachmentRec: Record "File Attachment";
                FileAttachmentCopy: Record "File Attachment";
            begin
                MemoHeader.RESET;
                MemoHeader.SETRANGE("No.", "Graduation Memo No.");
                IF MemoHeader.FINDFIRST THEN BEGIN
                    RecordLinkManagement.CopyLinks(MemoHeader, Rec);
                    //move attachments
                    DocumentAttachmentManagement.MoveAttachment("Graduation Memo No.", "No.");
                    "Sourcing Type" := MemoHeader."Sourcing Type";//sourcing type
                                                                  //"Memo Category":=MemoHeader.Category;
                END;
            end;
        }
    }

    keys
    {
        key(Key1; "No.", "Document Type")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        //insert a new number from the number series table
        IF "No." = '' THEN BEGIN
            PurchSetup.GET;
            //todo PurchSetup.TESTFIELD("Purchase Req No");
            //todo  NoSeriesMgt.InitSeries(PurchSetup."Purchase Req No", xRec."No. Series", 0D, "No.", "No. Series");
        END;
        "Date Requisitioned" := WORKDATE;
        "Date Required" := CALCDATE('2W', WORKDATE);
        VALIDATE("Requisitioned By", USERID);
        //todo MESSAGE(PurchSetup."Purchase Requisition Message");
    end;

    var
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        MemoHeaderRec: Record "Memo Header";
        RecordLinkManagementCu: Codeunit 447;
        DocumentAttachmentManagement: Codeunit "Document Attachment Management";
        RecordLinkManagement: Codeunit 447;
        MemoHeader: Record "Memo Header";

    local procedure Populateuserdetails(ReqUserID: Code[50])
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", ReqUserID);
        IF UserSetup.FINDFIRST THEN BEGIN
            //todo UserSetup.TESTFIELD("Approver ID");
            //todo UserSetup.TESTFIELD("Employee ID");
            VALIDATE("HOD ID", UserSetup."Approver ID");
            //todo VALIDATE(Campus, UserSetup."Global Dimension 1 Code");
            //todo VALIDATE(Department, UserSetup."Shortcut Dimension 3 Code");

        END ELSE
            ERROR('User must be setup in user Setup');
    end;
}

