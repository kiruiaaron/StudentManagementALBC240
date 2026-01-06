
table 51523178 "Store Requisition"
{
    DrillDownPageID = 51523167;
    LookupPageID = 51523167;

    fields
    {
        field(1; "No."; Code[20])
        {
            Description = 'Stores the unique identifier of the requisition in the database';
            NotBlank = false;
        }
        field(2; "Document Date"; Date)
        {
            Description = 'Stores the date when teh requisition was stored in the database';
            NotBlank = true;
        }
        field(3; "Date Requisitioned"; Date)
        {
            Description = 'Stores the date when the requisition was made';
            NotBlank = true;
        }
        field(4; "Date Required"; Date)
        {
            Description = 'Stores the date when the Requisition should have been met by';
        }
        field(5; "Requisitioned By"; Text[50])
        {
            Description = 'Stores the name of the person who requisitioned for the items';
            NotBlank = true;

            trigger OnValidate()
            begin
                Populateuserdetails("Requisitioned By");
            end;
        }
        field(6; Department; Code[20])
        {
            Description = 'Stores the reference of the department that the requisition was raised for';
            NotBlank = true;
            //todo TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(DEPARTMENT));
        }
        field(7; Remarks; Text[100])
        {
            Description = 'Stores the remarks that the user might make in relation to the requisition in the database';
        }
        field(8; "Entered By"; Code[30])
        {
            Description = 'Stores the code reference of the user who inserted the requisition into the database';
            NotBlank = true;
        }
        field(9; "Units Due"; Decimal)
        {
            Description = 'Stores the total number of units requisitioned in the database';
            FieldClass = Normal;
        }
        field(10; "Units Issued"; Decimal)
        {
            Description = 'Stores the total number of units that have been issued in the database';
            FieldClass = Normal;
        }
        field(11; st; Code[10])
        {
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
        field(16; "Prepared Date"; Date)
        {
        }
        field(17; "Prepared Time"; Time)
        {
        }
        field(18; "HOD Approved By"; Code[10])
        {
        }
        field(19; "HOD Approved Date"; Date)
        {
        }
        field(20; "HOD Approved Time"; Time)
        {
        }
        field(21; "Store Approved By"; Code[10])
        {
        }
        field(22; "Store Approved Date"; Date)
        {
        }
        field(23; "Store Approved Time"; Time)
        {
        }
        field(24; "Principal Approved By"; Code[20])
        {
        }
        field(25; "Principal Approved By Date"; Date)
        {
        }
        field(26; "Principal Approved By Time"; Time)
        {
        }
        field(27; HODAction; Code[10])
        {
        }
        field(28; Campus; Code[10])
        {
            NotBlank = true;
            //todo  TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST(CAMPUS));
        }
        field(29; "Campus Name"; Text[50])
        {
        }
        field(30; Status; Option)
        {
            OptionCaption = 'New,Pending Approval,Approved,Rejected,Posted,Cancelled';
            OptionMembers = New,"Pending Approval",Approved,Rejected,Posted,Cancelled;
        }
        field(31; "Issue Note No."; Integer)
        {
        }
        field(32; "HOD ID"; Text[50])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(33; "Proc Mngr"; Text[50])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(34; "Proc Off"; Text[50])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(35; "No of Approvals"; Integer)
        {
            /* CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST("Store Requisition"),
                                                        "Document No." = FIELD("No."),
                                                        Status = FILTER("Open|Created|Approved"))); *///todo
            Editable = false;
            FieldClass = FlowField;
        }
        field(36; "Pending  Approvals"; Integer)
        {
            /* CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST("Store Requisition"),
                                                        "Document No." = FIELD("No."),
                                                        Status = FILTER(Open | Created))); *///todo
            Editable = false;
            FieldClass = FlowField;
        }
        field(37; "Is Clinic Item Request"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.")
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
            //todo PurchSetup.TESTFIELD("Stores Requisition No");
            //todo PurchSetup.TESTFIELD("Store Requisition Message");
            //todo NoSeriesMgt.InitSeries(PurchSetup."Stores Requisition No", xRec."No. Series", 0D, "No.", "No. Series");
            //todo MESSAGE(PurchSetup."Store Requisition Message");
        END;
        VALIDATE("Requisitioned By", USERID);
    end;

    var
        NoSeriesMgt: Codeunit "No. Series";
        PurchSetup: Record "Purchases & Payables Setup";
        StoreRequisitionLines: Record "Store Requisition Lines";

    local procedure Populateuserdetails(ReqUserID: Code[50])
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", ReqUserID);
        IF UserSetup.FINDFIRST THEN BEGIN
            UserSetup.TESTFIELD("Approver ID");
            //todo UserSetup.TESTFIELD("Employee ID");
            VALIDATE("HOD ID", UserSetup."Approver ID");
            //todo  VALIDATE(Campus, UserSetup."Global Dimension 1 Code");
            //todo  VALIDATE(Department, UserSetup."Shortcut Dimension 3 Code");

        END ELSE
            ERROR('User must be setup in user Setup');
    end;

    procedure TestLocation()
    begin
        StoreRequisitionLines.RESET;
        StoreRequisitionLines.SETRANGE("No.", "No.");
        IF StoreRequisitionLines.FINDFIRST THEN
            REPEAT
                StoreRequisitionLines.TESTFIELD("Location Code");
            UNTIL StoreRequisitionLines.NEXT = 0;
    end;
}

