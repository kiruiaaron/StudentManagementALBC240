page 51523005 "Application Form Qualification"
{
    PageType = ListPart;
    SourceTable = "Application Form Qualification"
;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Course;Rec.Course)
                {
                }
                field("Where Obtained";Rec."Where Obtained")
                {
                    Caption = 'Examining Body';
                }
                field(Qualification;Rec.Qualification)
                {
                }
                field(Award; Rec.Award)
                {
                    Caption = 'Award';
                }
                field("From Date";Rec."From Date")
                {
                    Caption = 'Year of Graduation';
                }
                field("Is Attached";Rec."Is Attached")
                {
                }
                field("File Path";Rec."File Path")
                {
                    ExtendedDatatype = URL;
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
                    MODIFY;
                    */
                    IF Rec."Is Attached"=TRUE THEN
                    ERROR('Document already attached to this line');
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
                    //CurrPage.CLOSE
                end;
            }
        }
    }

    var
        Text030: Label 'File %1 Attachement';

    procedure AddAttachment(var FileAttachment: Record  "Application Form Qualification"
)
    var
        Attachment: Record 5062;
        Attached: Boolean;
        FileName: Text;
    begin
        //Create Attachment Entry
          Rec.TESTFIELD("Attachment No.",0);
       //TODO   Attachment.SetDocumentNo(Rec."Application No.");
          Attached := Attachment.ImportAttachmentFromClientFile(FileName,FALSE,FALSE);
          IF Attached THEN BEGIN
         //TODO   Rec."Attachment No." := Attachment.GetAttachmentNo;
            Rec."Is Attached":=TRUE;
            Rec.MODIFY(TRUE);

         //TODO   MESSAGE('File %1 is attached',Attachment."File Name");
          END;
    end;

    procedure ShowAttachement(var FileAttachment: Record  "Application Form Qualification"
)
    var
        FileMgmt: Codeunit "File Management";
        Attachment: Record Attachment;
        ExportToFile: Text;
    begin
        WITH FileAttachment DO BEGIN
          IF "Attachment No."=0 THEN
            ERROR('Attachment missing!');
          Attachment.GET("Attachment No.");
          //Attachment.OpenAttachment(STRSUBSTNO(Text030,"Document No."),FALSE,'');
          IF Attachment.ExportAttachmentToServerFile(ExportToFile) THEN BEGIN
            FileMgmt.DownloadHandler(ExportToFile, '', '', '', STRSUBSTNO(Text030, "Attachment No.") + '.' + Attachment."File Extension");
            FileMgmt.DeleteServerFile(ExportToFile);
          END;
        END;
    end;

    local procedure RemoveAttachment(FileAttachmentRec: Record  "Application Form Qualification"
)
    var
        Attachment: Record Attachment;
    begin
        WITH FileAttachmentRec DO BEGIN
          IF "Attachment No."=0 THEN
            ERROR('Attachment missing!');
           IF Attachment.GET("Attachment No.") THEN
              IF Attachment.RemoveAttachment(FALSE) THEN BEGIN
                // "Attachment No." := 0;
               // "Is Attached":=FALSE;
               DELETE;
               //  MODIFY(TRUE);
                 MESSAGE('Attachment Removed');
              END;
        END;
    end;
}

