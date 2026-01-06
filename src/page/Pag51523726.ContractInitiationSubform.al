page 51523726 "Contract Initiation Subform"
{
    AutoSplitKey = true;
    Editable = false;
    PageType = ListPart;
  //todo  SourceTable = 51523398;

    layout
    {
        area(content)
        {
            //todo repeater(Group)
            // {
            //     field("Document Code";Rec."Document Code")
            //     {
            //     }
            //     field(Description;Description)
            //     {
            //     }
            //     field(Mandatory;Mandatory)
            //     {
            //     }
            //     field(Attached;Attached)
            //     {
            //     }
            // }
        }
    }

    actions
    {
        area(processing)
        {
            action("Attach Document")
            {
                Image = Attach;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text000: Label 'Please select a File...';
                    Text001: Label 'Document attached successfully';
                    IStream: InStream;
                    FileName: Text;
                    OStream: OutStream;
                begin
                   //TODO ContractInitiationHeader.GET(Rec."Document No.");
                    ContractInitiationHeader.TESTFIELD(Status,ContractInitiationHeader.Status::New);

                // TODO    IF Attachment.HASVALUE THEN BEGIN
                //       IF CONFIRM('Attachment already exist. Do you want to replace?',TRUE) THEN BEGIN
                //         IF UPLOADINTOSTREAM(Text000,'','All Files (*.pdf*)|*.pdf*',FileName,IStream) THEN BEGIN
                //           Rec.Attachment.CREATEOUTSTREAM(OStream);
                //           COPYSTREAM(OStream,IStream);
                //         END;
                //       END ELSE
                //         EXIT;
                //     END ELSE BEGIN
                //       IF UPLOADINTOSTREAM(Text000,'',FileManagement.GetToFilterText('', '.pdf'),FileName,IStream) THEN BEGIN
                //         Rec.Attachment.CREATEOUTSTREAM(OStream);
                //         COPYSTREAM(OStream,IStream);
                //       END;
                //     END;
                //     Rec.Attached:=TRUE;
                //     IF Rec.MODIFY THEN
                //       MESSAGE(Text001);
                 end;
            }
            action("Download Document")
            {
                Image = ViewOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    FileName: Text[50];
                    Text000: Label 'Downloading File...';
                    IStream: InStream;
                begin
                    CLEAR(FileName);
                    //TODO FileName:="Document No."+FORMAT("Document Code")+FORMAT("Line No.")+'.pdf';

                    // CALCFIELDS(Attachment);
                    // IF NOT Attachment.HASVALUE THEN
                    //   EXIT;
                    // Attachment.CREATEINSTREAM(IStream);
                    DOWNLOADFROMSTREAM(IStream,Text000,'','',FileName);
                end;
            }
        }
    }

    var
        FileManagement: Codeunit "File Management";
        ContractInitiationHeader: Record "Contract Initiation Header";
}

