

codeunit 51523054 "Document Attachment Management"
{

    trigger OnRun()
    begin
    end;

    var
        FileAttachmentRec: Record "File Attachment";
        FileAttachmentCopy: Record "File Attachment";

    procedure MoveAttachment(FromDucumentNo: Code[20]; ToDocumentNo: Code[20]) Ok: Boolean
    begin
        //move attachments
        Ok := FALSE;
        IF FromDucumentNo = '' THEN
            ERROR('From Document No cannot be empty!');

        IF ToDocumentNo = '' THEN
            ERROR('To Document No cannot be empty!');


        FileAttachmentCopy.RESET;
        FileAttachmentCopy.SETRANGE("Document No.", ToDocumentNo);
        IF FileAttachmentCopy.FINDSET THEN
            FileAttachmentCopy.DELETEALL;

        FileAttachmentRec.RESET;
        FileAttachmentRec.SETRANGE("Document No.", FromDucumentNo);
        FileAttachmentRec.SETFILTER("Attachment No.", '<>%1', 0);
        IF FileAttachmentRec.FINDFIRST THEN
            REPEAT
                FileAttachmentCopy.INIT;
                FileAttachmentCopy."Document No." := ToDocumentNo;
                FileAttachmentCopy.Description := FileAttachmentRec.Description;
                FileAttachmentCopy."Attachment No." := FileAttachmentRec."Attachment No.";
                FileAttachmentCopy."Entry No." := FileAttachmentRec."Entry No.";
                FileAttachmentCopy."Is Attached" := TRUE;
                FileAttachmentCopy.INSERT;
                Ok := TRUE;
            UNTIL FileAttachmentRec.NEXT = 0;
    end;
}

