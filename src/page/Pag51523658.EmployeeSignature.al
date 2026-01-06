

page 51523658 "Employee Signature"
{
    Caption = 'Employee Signature';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            field(Signature; Rec.Signature)
            {
                Caption = 'Signature';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(TakePicture)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Take';
                Image = Camera;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Activate the camera on the device.';
                Visible = CameraAvailable;

                trigger OnAction()
                var
                //todo CameraOptions: DotNet CameraOptions;
                begin
                    IF NOT CameraAvailable THEN
                        EXIT;
                    /*  CameraOptions := CameraOptions.CameraOptions;
                     CameraOptions.Quality := 100;
                     CameraProvider.RequestPictureAsync(CameraOptions); *///todo
                end;
            }
            action(ImportPicture)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Import';
                Image = Import;
                ToolTip = 'Import a picture file.';

                trigger OnAction()
                var
                    FileManagement: Codeunit 419;
                    FileName: Text;
                    ClientFileName: Text;
                begin
                    IF Rec.Signature.HASVALUE THEN
                        IF NOT CONFIRM(OverrideImageQst) THEN
                            EXIT;

                    // FileName := FileManagement.UploadFile(SelectPictureTxt, ClientFileName);
                    // IF FileName = '' THEN
                    //     EXIT;

                    // CLEAR(Rec.Signature);
                    // Rec.Signature.IMPORTFILE(FileName, ClientFileName);
                    // Rec.MODIFY(TRUE);
                    // IF FileManagement.DeleteServerFile(FileName) THEN;
                end;
            }
            action(ExportFile)
            {
                ApplicationArea = Basic, Suite;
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
                    // NameValueBuffer.DELETEALL;
                    // ExportPath := TEMPORARYPATH + Rec."No." + FORMAT(Rec.Signature.MEDIAID);
                    // Rec.Signature.EXPORTFILE(ExportPath);
                    // FileManagement.GetServerDirectoryFilesList(TempNameValueBuffer, TEMPORARYPATH);
                    // TempNameValueBuffer.SETFILTER(Name, STRSUBSTNO('%1*', ExportPath));
                    // TempNameValueBuffer.FINDFIRST;
                    // ToFile := STRSUBSTNO('%1 %2 %3.jpg', Rec."No.", Rec."First Name", Rec."Last Name");
                    // DOWNLOAD(TempNameValueBuffer.Name, DownloadImageTxt, '', '', ToFile);
                    // IF FileManagement.DeleteServerFile(TempNameValueBuffer.Name) THEN;
                end;
            }
            action(DeletePicture)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Delete';
                Enabled = DeleteExportEnabled;
                Image = Delete;
                ToolTip = 'Delete the record.';

                trigger OnAction()
                begin
                    IF NOT CONFIRM(DeleteImageQst) THEN
                        EXIT;

                    CLEAR(Rec.Signature);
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
        /*   CameraAvailable := CameraProvider.IsAvailable;
          IF CameraAvailable THEN
              CameraProvider := CameraProvider.Create; *///todo
    end;

    var
        //todo[RunOnClient]
        //todo   [WithEvents]
        //todo  CameraProvider: DotNet CameraProvider;
        CameraAvailable: Boolean;
        DeleteExportEnabled: Boolean;
        OverrideImageQst: Label 'The existing picture will be replaced. Do you want to continue?';
        DeleteImageQst: Label 'Are you sure you want to delete the picture?';
        SelectPictureTxt: Label 'Select a picture to upload';
        DownloadImageTxt: Label 'Download image';

    local procedure SetEditableOnPictureActions()
    begin
        DeleteExportEnabled := Rec.Signature.HASVALUE;
    end;

    /*  trigger CameraProvider::PictureAvailable(PictureName: Text; PictureFilePath: Text)
     begin
     end; *///todo
}

