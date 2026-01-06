

table 51523331 "File Attachment"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Entry No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
            Description = '`';
        }
        field(4; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "File Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Attachment No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Is Attached"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Entry No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestStatusOpen;
    end;

    trigger OnInsert()
    begin
        TestStatusOpen;
    end;

    trigger OnModify()
    begin
        TestStatusOpen;
    end;

    var
        MemoHeader: Record "Memo Header";
        ImprestHeader: Record "Imprest Header";
        PurchaseReqHeader: Record "Purchase Req Header";
        PurchaseHeader: Record 38;
        StoreRequistionHeader: Record "Store Requistion Header";
        RFQHeader: Record "RFQ Header";

    local procedure TestStatusOpen()
    begin
        MemoHeader.RESET;
        MemoHeader.SETRANGE("No.", "Document No.");
        MemoHeader.SETFILTER("Approval Status", '%1|%2', MemoHeader."Approval Status"::"Pending Approval", MemoHeader."Approval Status"::Approved);
        IF MemoHeader.FINDFIRST THEN
            ERROR('Approval Status must be Open');

        ImprestHeader.RESET;
        ImprestHeader.SETRANGE("No.", "Document No.");
        ImprestHeader.SETFILTER(Status, '%1|%2', ImprestHeader.Status::"Pending Approval", ImprestHeader.Status::Released);
        IF ImprestHeader.FINDFIRST THEN
            ERROR('Approval Status must be Open');

        PurchaseReqHeader.RESET;
        PurchaseReqHeader.SETRANGE("No.", "Document No.");
        PurchaseReqHeader.SETFILTER(Status, '%1|%2', PurchaseReqHeader.Status::Pending, PurchaseReqHeader.Status::Approved);
        IF PurchaseReqHeader.FINDFIRST THEN
            ERROR('Approval Status must be Open');

        StoreRequistionHeader.RESET;
        StoreRequistionHeader.SETRANGE("No.", "Document No.");
        StoreRequistionHeader.SETFILTER(Status, '%1|%2', StoreRequistionHeader.Status::"Pending Approval", StoreRequistionHeader.Status::Released);
        IF StoreRequistionHeader.FINDFIRST THEN
            ERROR('Approval Status must be Open');

        RFQHeader.RESET;
        RFQHeader.SETRANGE("No.", "Document No.");
        RFQHeader.SETFILTER(Status, '%1|%2', RFQHeader.Status::Pending, RFQHeader.Status::Approved);
        IF RFQHeader.FINDFIRST THEN
            ERROR('Approval Status must be Open');
    end;
}

