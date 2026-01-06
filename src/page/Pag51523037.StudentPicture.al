page 51523037 "Student Picture"
{
    Caption = 'Customer Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = 18;

    layout
    {
        area(content)
        {
            field(Image; Rec.Image)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(TakePicture)
            {
                ApplicationArea = All;
                Caption = 'Take';
                Image = Camera;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Activate the camera on the device.';
                Visible = CameraAvailable;

                trigger OnAction()
                var
                // CameraOptions: DotNet CameraOptions;
                begin
                    /*   IF NOT CameraAvailable THEN
                          EXIT;
                      CameraOptions := CameraOptions.CameraOptions;
                      CameraOptions.Quality := 100;
                      CameraProvider.RequestPictureAsync(CameraOptions); *///TODO
                end;
            }
            action(ImportPicture)
            {
                ApplicationArea = All;
                Caption = 'Import';
                Image = Import;
                ToolTip = 'Import a picture file.';

                trigger OnAction()
                var
                    FileManagement: Codeunit 419;
                    FileName: Text;
                    ClientFileName: Text;
                begin
                    /*  IF Image.HASVALUE THEN
                         IF NOT CONFIRM(OverrideImageQst) THEN
                             EXIT;
  *///TODO
                    // FileName := FileManagement.UploadFile(SelectPictureTxt, ClientFileName);
                    // IF FileName = '' THEN
                    //     EXIT;

                    // //TODO  CLEAR(Image);
                    // //TODO Image.IMPORTFILE(FileName, ClientFileName);
                    // Rec.MODIFY(TRUE);
                    // IF FileManagement.DeleteServerFile(FileName) THEN;
                end;
            }
            action(ExportFile)
            {
                ApplicationArea = All;
                Caption = 'Export';
                Enabled = DeleteExportEnabled;
                Image = Export;
                ToolTip = 'Export the picture to a file.';

                trigger OnAction()
                var
                    NameValueBuffer: Record 823;
                    TempNameValueBuffer: Record 823 temporary;
                    FileManagement: Codeunit 419;
                    ToFile: Text;
                    ExportPath: Text;
                begin
                    NameValueBuffer.DELETEALL;
                    //TODO   ExportPath := TEMPORARYPATH + "No." + FORMAT(Image.MEDIAID);
                    //TODO   Image.EXPORTFILE(ExportPath);
                    // FileManagement.GetServerDirectoryFilesList(TempNameValueBuffer, TEMPORARYPATH);
                    // TempNameValueBuffer.SETFILTER(Name, STRSUBSTNO('%1*', ExportPath));
                    // TempNameValueBuffer.FINDFIRST;
                    // ToFile := STRSUBSTNO('%1 %2.jpg', Rec."No.", Rec.Name);
                    // DOWNLOAD(TempNameValueBuffer.Name, DownloadImageTxt, '', '', ToFile);
                    // IF FileManagement.DeleteServerFile(TempNameValueBuffer.Name) THEN;
                end;
            }
            action(DeletePicture)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Enabled = DeleteExportEnabled;
                Image = Delete;
                ToolTip = 'Delete the record.';

                trigger OnAction()
                begin
                    IF NOT CONFIRM(DeleteImageQst) THEN
                        EXIT;

                    CLEAR(Rec.Image);
                    Rec.MODIFY(TRUE);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetEditableOnPictureActions;
    end;

    trigger OnOpenPage()
    begin
        /*  CameraAvailable := CameraProvider.IsAvailable;
         IF CameraAvailable THEN
             CameraProvider := CameraProvider.Create; *///TODO
    end;

    var
        // [RunOnClient]
        // [WithEvents]
        //TODO CameraProvider: DotNet CameraProvider;
        CameraAvailable: Boolean;
        OverrideImageQst: Label 'The existing picture will be replaced. Do you want to continue?';
        DeleteImageQst: Label 'Are you sure you want to delete the picture?';
        SelectPictureTxt: Label 'Select a picture to upload';
        DeleteExportEnabled: Boolean;
        DownloadImageTxt: Label 'Download image';

    local procedure SetEditableOnPictureActions()
    begin
        //TODO DeleteExportEnabled := Image.HASVALUE;
    end;

    /* trigger CameraProvider::PictureAvailable(PictureName: Text; PictureFilePath: Text)
    var
        File: File;
        Instream: InStream;
    begin
        IF (PictureName = '') OR (PictureFilePath = '') THEN
            EXIT;

        IF Rec.Image.HASVALUE THEN
            IF NOT CONFIRM(OverrideImageQst) THEN BEGIN
                IF ERASE(PictureFilePath) THEN;
                EXIT;
            END;

        File.OPEN(PictureFilePath);
        File.CREATEINSTREAM(Instream);

        CLEAR(Image);
        Image.IMPORTSTREAM(Instream, PictureName);
        Rec.MODIFY(TRUE);

        File.CLOSE;
        IF ERASE(PictureFilePath) THEN;
    end; *///TODO
}

