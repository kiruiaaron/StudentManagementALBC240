

report 51523230 "Student ID"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Student ID.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.";
            column(No_Customer; Customer."No.")
            {
            }
            column(Name_Customer; UPPERCASE(Customer.Name))
            {
            }
            column(CompanyInformationRec_Name; CompanyInformationRec.Name)
            {
            }
            column(CompanyInformationRec_PhoneNo; CompanyInformationRec."Phone No.")
            {
            }
            column(CompAddress; CompanyInformationRec.Address)
            {
            }
            column(CompanyInformationRec_PhoneNo2; CompanyInformationRec."Phone No. 2")
            {
            }
            column(CompanyInformationRec_HomePage; CompanyInformationRec."Home Page")
            {
            }
            column(DateRegistered_Customer; Customer."Date Registered")
            {
            }
            column(CompanyInformationRec_Picture; CompanyInformationRec.Picture)
            {
            }
            column(CompanyInformationRec_PostCode; CompanyInformationRec."Post Code")
            {
            }
            column(CompanyInformationRec_City; CompanyInformationRec.City)
            {
            }
            column(CompanyInformationRec_Country; CompanyInformationRec."Country/Region Code")
            {
            }
            column(CourseName_; CourseName)
            {
            }
            column(ExpiryDate_; ExpiryDate)
            {
            }
            column(Image_Customer; TenantMedia1.Content)
            {
            }
            // column(CompanyInformationRec_Background; CompanyInformationRec."Background Image")
            // {
            // }//TODO
            // column(CompanyInformationRec_Signature; CompanyInformationRec."Signature BMP")
            // {
            // }//TODO
            column(CustomerBar_Code; Customer."Bar Code")
            {
            }
            column(Prog_Dept; ProgrammeRec."Exam Department")
            {
            }

            trigger OnAfterGetRecord()
            begin

                //TODO Customer.CALCFIELDS(Picture);
                CourseRegistrationRec.RESET;
                CourseRegistrationRec.SETCURRENTKEY("Student No.");
                CourseRegistrationRec.SETRANGE("Student No.", Customer."No.");
                IF CourseRegistrationRec.FINDFIRST THEN BEGIN
                    CourseName := CourseRegistrationRec.Programme;
                    ProgrammeRec.GET(CourseRegistrationRec.Programme);
                    IF ExamCategory.GET(ProgrammeRec."Exam Category") THEN BEGIN
                        ExpiryDate := CALCDATE(ExamCategory."Programe Duration", Customer."Date Registered");
                    END;

                END;
                CourseName := Customer."Global Dimension 2 Code";

                // cduBarcodeMgt.EncodeCode128('12345545',1,FALSE,recTempBlob);
                //TODO cduBarcodeMgt.EncodeCode128(Customer."No.", 1, FALSE, recTempBlob);
                // cduBarcodeMgt.EncodeCode39(Customer."No.",1,FALSE,FALSE,recTempBlob);
                // cduBarcodeMgt.EncodeEAN13(Customer."No.",1,FALSE,recTempBlob);
                //cduBarcodeMgt.EncodeEAN8(Customer."No.",1,FALSE,recTempBlob);
                //TODO Customer."Bar Code" := recTempBlob.Blob;
                Customer.MODIFY;

                IF TenantMedia1.GET(Customer.Image.MEDIAID) THEN
                    TenantMedia1.CALCFIELDS(Content);
            end;

            trigger OnPostDataItem()
            begin
                //CalcQRCode;
                CALCFIELDS(Customer."Bar Code");
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInformationRec.GET;
        CompanyInformationRec.CALCFIELDS(Picture);
        //CompanyInformationRec.CALCFIELDS("Background Image");
        //TODO CompanyInformationRec.CALCFIELDS("Signature BMP");
    end;

    var
        CompanyInformationRec: Record 79;
        CourseRegistrationRec: Record "Course Registration";
        ProgrammeRec: Record Programme;
        CourseName: Text;
        ExamCategory: Record "Exam Category";
        ExpiryDate: Date;
        //TODO TempBlob: Record 99008535;
        FileManagement: Codeunit 419;
        TestTxt4: Text;
        QRCodeFileName: Text;
        TextToQR: Text;
        //TODO [RunOnClient]
        //TODO ImageFormat: DotNet ImageFormat;
        //TODO [RunOnClient]
        //TODO QrCodeBitmap: DotNet Bitmap;
        MyURL: Text;
        //TODO  [RunOnClient]
        //TODO  BarcodeFormat: DotNet BarcodeFormat;
        //TODO [RunOnClient]
        //TODO BarcodeWriter: DotNet BarcodeWriter;
        //TODO [RunOnClient]
        //TODO EncodingOption: DotNet EncodingOptions;
        //TODO[RunOnClient]
        //TODO BitMatrix: DotNet BitMatrix;
        //TODO[RunOnClient]
        //TODO EncodingOptionas: DotNet EncodingOptions;
        //TODO EncodingOptionweb: DotNet EncodingOptions;
        //TODO ImageFormatweb: DotNet ImageFormat;
        //TODO  QrCodeBitmapweb: DotNet Bitmap;
        //TODO BarcodeFormatweb: DotNet BarcodeFormat;
        //TODO BarcodeWriterweb: DotNet BarcodeWriter;
        //TODO BitMatrixweb: DotNet BitMatrix;
        FADepreciationBookRec: Record 5612;
        Separator: Label '#';
        TempLocation: Label 'C:\temp\';
        BmpFormat: Label '.jpg';
        CustomerRec: Record Customer;
        AttachmentRec: Record 5062;
        cduBarcodeMgt: Codeunit 51523057;
        //TODO recTempBlob: Record 99008535 temporary;
        TenantMedia1: Record 2000000184;

    procedure CalcQRCode()
    var
        SaveLocation: Text;
        FixedAssetRec: Record "Fixed Asset";
        ServerLocation: Text;
        InputFile: File;
        OutStream: OutStream;
        InStream: InStream;
    begin
        ConcatContent();
        /* IF FileManagement.IsWebClient = FALSE THEN BEGIN
            EncodingOption := EncodingOption.EncodingOptions();
            EncodingOption.Height := 100;
            EncodingOption.Width := 300;

            BarcodeWriter := BarcodeWriter.BarcodeWriter();
            BarcodeWriter.Format := BarcodeFormat.CODE_39;
            BarcodeWriter.Options := EncodingOption;
            BitMatrix := BarcodeWriter.Encode(TextToQR);
            QrCodeBitmap := BarcodeWriter.Write(BitMatrix);

            SaveLocation := TempLocation + AttachmentRec.ReplaceString(Customer."No.", '/', '_') + BmpFormat;
            ServerLocation := TempLocation + AttachmentRec.ReplaceString(Customer."No.", '/', '_') + BmpFormat;
            IF NOT ISSERVICETIER THEN
                IF EXISTS(SaveLocation) THEN
                    ERASE(SaveLocation);

            QrCodeBitmap.Save(SaveLocation, ImageFormat.Bmp);
            // FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation);
            //FileManagement.UploadFileSilentToServerPath(SaveLocation,ServerLocation);
            InputFile.OPEN(SaveLocation);
            InputFile.CREATEINSTREAM(InStream);
            TempBlob.Blob.CREATEOUTSTREAM(OutStream);
            COPYSTREAM(OutStream, InStream);
            InputFile.CLOSE;

            // FileManagement.BLOBImportFromServerFile(TempBlob, ServerLocation);
            /*IF  ISSERVICETIER THEN
              FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation)
            ELSE
              FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation);
            
            CustomerRec.GET(Customer."No.");
            CustomerRec."Bar Code" := TempBlob.Blob;
            CustomerRec.MODIFY;

            //END;
        END ELSE BEGIN

            EncodingOptionweb := EncodingOptionweb.EncodingOptions();
            EncodingOptionweb.Height := 100;
            EncodingOptionweb.Width := 300;

            BarcodeWriterweb := BarcodeWriterweb.BarcodeWriter();
            BarcodeWriterweb.Format := BarcodeFormatweb.CODE_93;
            BarcodeWriterweb.Options := EncodingOptionweb;
            BitMatrixweb := BarcodeWriterweb.Encode(TextToQR);
            QrCodeBitmapweb := BarcodeWriterweb.Write(BitMatrixweb);

            SaveLocation := TempLocation + AttachmentRec.ReplaceString(Customer."No.", '/', '_') + BmpFormat;
            ServerLocation := TempLocation + AttachmentRec.ReplaceString(Customer."No.", '/', '_') + BmpFormat;
            //  IF NOT ISSERVICETIER THEN
            IF EXISTS(SaveLocation) THEN
                ERASE(SaveLocation);
            /*QrCodeBitmapWeb.Save(SaveLocation, ImageFormat_Web.Bmp);
          FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation);
             
            //TODO QrCodeBitmapweb.Save(SaveLocation, ImageFormatweb.Bmp);
            // FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation);
            //FileManagement.UploadFileSilentToServerPath(SaveLocation,ServerLocation);
            InputFile.OPEN(SaveLocation);
            InputFile.CREATEINSTREAM(InStream);
          //TODO  TempBlob.Blob.CREATEOUTSTREAM(OutStream);
            COPYSTREAM(OutStream, InStream);
            InputFile.CLOSE;

            // FileManagement.BLOBImportFromServerFile(TempBlob, ServerLocation);
            /*IF  ISSERVICETIER THEN
              FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation)
            ELSE
              FileManagement.BLOBImportFromServerFile(TempBlob, SaveLocation);
            
            CustomerRec.GET(Customer."No.");
           //TODO CustomerRec."Bar Code" := TempBlob.Blob;
            CustomerRec.MODIFY;
        END *///TODO

    end;

    local procedure ConcatContent()
    var
        SalesLine: Record 37;
    begin

        TextToQR := '';
        TextToQR += FORMAT(Customer."No.");
        //  TextToQR +=AddToSeparator(FORMAT(Customer."Global Dimension 1 Code"));
    end;

    local procedure AddToSeparator(InText: Text): Text
    begin
        EXIT(InText + Separator);
    end;
}

