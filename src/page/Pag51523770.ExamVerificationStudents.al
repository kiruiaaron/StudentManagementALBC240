page 51523770 "Exam Verification Students"
{
    Editable = false;
    PageType = List;
    SourceTable =  "Exam Verification Student";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Student No.";Rec."Student No.")
                {
                }
                field("Student Name";Rec."Student Name")
                {
                }
                field("Semester Code";Rec."Semester Code")
                {
                }
                field("Reference No.";Rec."Reference No.")
                {
                }
                field("Created DateTime";Rec."Created DateTime")
                {
                }
                field("Last Modified DateTime";Rec."Last Modified DateTime")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        /*IF "QR Code Data".HASVALUE THEN BEGIN
          CALCFIELDS("QR Code Data");
          "QR Code Data".CREATEINSTREAM(IStream);
            IStream.READTEXT(QrCodeDataText);
          MESSAGE('BLOB Contents:\%1 \%2', QrCodeDataText,"Reference No.");
        END ELSE BEGIN
          MESSAGE('No data in QR Code Data BLOB.');
        END;*/

    end;

    var
        IStream: InStream;
        QrCodeDataText: Text;
}

