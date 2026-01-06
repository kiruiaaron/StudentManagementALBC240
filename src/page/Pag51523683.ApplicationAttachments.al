
page 51523683 "Application Attachments"
{
    AutoSplitKey = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Application File Attachment";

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
                field("File Path"; Rec."File Path")
                {
                    ExtendedDatatype = URL;
                }
                field(Section; Rec.Section)
                {
                }
                field(Mandatory; Rec.Mandatory)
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

                    IF Rec."File Path" <> '' THEN BEGIN
                        //tofile := 'ToFile.pdf';
                        HYPERLINK(Rec."File Path");
                    END ELSE
                        ERROR('Attachment does exist');

                    //ShowAttachement(Rec);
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
                    IF Rec."Is Attached" = TRUE THEN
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
                    IF CONFIRM('Are you sure you want to delete this attachment?') THEN BEGIN
                        AppFormHead.RESET;
                        AppFormHead.SETRANGE("Application No.", Rec."Document No.");
                        AppFormHead.SETRANGE("Online Application", FALSE);
                        IF AppFormHead.FIND('-') THEN
                            RemoveAttachment(Rec)
                        ELSE
                            ERROR('You cannot delete attachments for online application');
                        //CurrPage.CLOSE
                    END;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        Rec.SETFILTER("Document No.", Rec."Document No.");

        Rec.FILTERGROUP(7);
    end;

    var
        Text030: Label 'File %1 Attachement';
        AppFormHead: Record "Application Form Header";

    procedure AddAttachment(var FileAttachment: Record "Application File Attachment")
    var
        Attachment: Record 5062;
        Attached: Boolean;
        FileName: Text;
    begin
        //Create Attachment Entry
        Rec.TESTFIELD("Attachment No.", 0);
        /* Attachment.SetDocumentNo("Document No.");
        Attached := Attachment.ImportAttachmentFromClientFileApp(FileName, FALSE, FALSE);
        IF Attached THEN BEGIN
            Rec."Attachment No." := Attachment.GetAttachmentNo;
            Rec."Is Attached" := TRUE;
            Rec."File Path" := Attachment.ConstDiskFileNameApp;//"Storage Pointer"+'\'+Attachment."Document No."+Attachment."File Name";
            Rec.MODIFY(TRUE);

            MESSAGE('File %1 is attached', Attachment."File Name");
        END; *///todo
    end;

    procedure ShowAttachement(var FileAttachment: Record "Application File Attachment")
    var
        FileMgmt: Codeunit 419;
        Attachment: Record 5062;
        ExportToFile: Text;
    begin
        WITH FileAttachment DO BEGIN
            IF "Attachment No." = 0 THEN
                ERROR('Attachment missing!');
            Attachment.GET("Attachment No.");
            //Attachment.OpenAttachment(STRSUBSTNO(Text030,"Document No."),FALSE,'');
            /* IF Attachment.ExportAttachmentToServerFileApp(ExportToFile) THEN BEGIN
                FileMgmt.DownloadHandler(ExportToFile, '', '', '', STRSUBSTNO(Text030, "Attachment No.") + '.' + Attachment."File Extension");
                FileMgmt.DeleteServerFile(ExportToFile);
            END; *///todo
        END;
    end;

    local procedure RemoveAttachment(FileAttachmentRec: Record "Application File Attachment")
    var
        Attachment: Record 5062;
    begin
        WITH FileAttachmentRec DO BEGIN
            IF "Attachment No." = 0 THEN
                ERROR('Attachment missing!');
            IF Attachment.GET("Attachment No.") THEN;
            // IF Attachment.RemoveAttachmentApp(FALSE) THEN BEGIN
            //     "Attachment No." := 0;
            //     "Is Attached" := FALSE;
            //     "File Path" := '';
            //     //DELETE;
            //     MODIFY(TRUE);
            //     MESSAGE('Attachment Removed');
            // END;//todo
        END;
    end;
}

