
table 51523352 "Application File Attachment"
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
            Editable = true;
        }
        field(8; Section; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Bio,Academic,Qualifications';
            OptionMembers = Bio,Academic,Qualifications;
        }
        field(9; Mandatory; Boolean)
        {
            DataClassification = ToBeClassified;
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
        PurchaseHeader: Record "Purchase Header";
        StoreRequistionHeader: Record "Store Requistion Header";
        RFQHeader: Record "RFQ Header";
        AppFormHead: Record "Application Form Header";

    local procedure TestStatusOpen()
    begin
        IF USERID <> 'KCAU\PORTAL' THEN BEGIN
            AppFormHead.RESET;
            AppFormHead.SETRANGE("Application No.", "Document No.");
            AppFormHead.SETRANGE("Online Application", TRUE);
            IF AppFormHead.FIND('-') THEN
                ERROR('You cannot delete attachments for online application');
        END;

        AppFormHead.RESET;
        AppFormHead.SETRANGE("Application No.", "Document No.");
        AppFormHead.SETFILTER(Status, '<>%1', AppFormHead.Status::New);
        IF AppFormHead.FIND('-') THEN
            ERROR('You cannot delete attachments when status is not new');
    end;

    procedure GetAttachmentNo(): Integer
    begin
        //ADV EKZ - Return Attachment No.
        //EXIT(MyAttachementNo);

        //ADV EKZ - End
    end;
}

