

page 51523637 "File Attachment"
{
    Caption = 'Attachments';
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "File Attachment";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                }
                field("Is Attached"; Rec."Is Attached")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Open File")
            {
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    /*
                     IF "File Path"<>'' THEN BEGIN
                        //tofile := 'ToFile.pdf';
                        HYPERLINK("File Path");
                     END;
                     */
                    ShowAttachement(Rec);

                end;
            }
            action("Attach File")
            {
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    tofile: Text;
                begin
                    /*
                    GeneralLedgerSetup.GET;
                    GeneralLedgerSetup.TESTFIELD("Document Link Setup");
                    {AttachedFile:=FileManagement.OpenFileDialog('Attach File','Select File','');}
                    tofile:=GeneralLedgerSetup."Document Link Setup"+"Document No."+'.pdf';
                    UPLOAD('Select File','','PDF files (*.pdf)|*.pdf','',tofile);
                    //UPLOAD(
                    //
                    "File Path":=tofile;
                   Rec.MODIFY;
                    */
                    IF (Rec.Description = '') THEN ERROR('Kindly add file description to proceed.');
                    AddAttachment(Rec);

                end;
            }
            action("Remove Attachment")
            {
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to delete this attachment?') THEN
                        RemoveAttachment(Rec);
                    CurrPage.CLOSE
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(7);
        Rec.FILTERGROUP(0);
    end;

    var
        GeneralLedgerSetup: Record "General Set-Up";
        Text030: Label 'File %1 Attachement';

    procedure AddAttachment(var FileAttachment: Record "File Attachment")
    var
        Attachment: Record 5062;
        Attached: Boolean;
        FileName: Text;
    begin
       //todo Create Attachment Entry
        Rec.TESTFIELD("Attachment No.", 0);
        //todo Attachment.SetDocumentNo(Rec."Document No.");
        Attached := Attachment.ImportAttachmentFromClientFile(FileName, FALSE, FALSE);
        IF Attached THEN BEGIN
            //todo Rec."Attachment No." := Attachment.GetAttachmentNo;
            Rec."Is Attached" := TRUE;
            Rec.MODIFY(TRUE);

            //todo MESSAGE('File %1 is attached', Attachment."File Name");
        END;
    end;

    procedure ShowAttachement(var FileAttachment: Record "File Attachment")
    var
        Attachment: Record 5062;
    begin
        WITH FileAttachment DO BEGIN
            TESTFIELD("Attachment No.");
            Attachment.GET("Attachment No.");
            IF CURRENTCLIENTTYPE IN [CLIENTTYPE::Web, CLIENTTYPE::Tablet, CLIENTTYPE::Phone] THEN
                Attachment.OpenAttachment(STRSUBSTNO(Text030, "Attachment No."), FALSE, '')
            ELSE
                Attachment.OpenAttachment(STRSUBSTNO(Text030, "Document No."), FALSE, '');
        END;
    end;

    local procedure RemoveAttachment(FileAttachmentRec: Record "File Attachment")
    var
        Attachment: Record 5062;
    begin
        WITH FileAttachmentRec DO BEGIN
            TESTFIELD("Attachment No.");
            IF Attachment.GET("Attachment No.") THEN;
            // IF Attachment.RemoveAttachment(FALSE) THEN BEGIN
            //     "Attachment No." := 0;
            //     "Is Attached" := FALSE;
            //     MODIFY(TRUE);
            // END;
        END;
    end;
}

