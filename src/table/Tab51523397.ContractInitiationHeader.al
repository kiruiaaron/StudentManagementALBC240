table 51523397 "Contract Initiation Header"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN
                  "No. Series" := '';
            end;
        }
        field(2;Description;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Department Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(5;"Created By";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6;"Created Date";Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(13;"No. Series";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(14;Status;Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(15;"Procurement Method";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Open Tender,Direct Procurement,Consultancy & Services,Works';
            OptionMembers = " ","Open Tender","Direct Procurement","Consultancy & Services",Works;

            trigger OnValidate()
            begin
                GetContractDocuments;
            end;
        }
        field(16;"Transaction No.";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17;"Bidder Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(19;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523397),
                                                        "Document No."=FIELD("No."),
                                                        Status=FILTER('Open|Created')));
            Caption = 'Pending Approvals';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TESTFIELD(Status,Status::New);
        DeleteRelatedLinks;
    end;

    trigger OnInsert()
    begin
        ContractSetup.GET;
        UserSetup.GET(USERID);

        IF "No." = '' THEN
            NoSeriesManagement.InitSeries(ContractSetup."Contract Initiation Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        "Created By" := USERID;
        "Created Date" := TODAY;
        "Department Code":=UserSetup."Shortcut Dimension 3 Code";
    end;

    var
        ContractSetup: Record "Contract Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        LineNo: Integer;

    local procedure DeleteRelatedLinks()
    var
       //todo ContractInitiationLine: Record "51523398";
    begin
        //TODO ContractInitiationLine.RESET;
        //TODO ContractInitiationLine.SETRANGE("Document No.","No.");
        //TODO ContractInitiationLine.DELETEALL;
    end;

    local procedure GetContractDocuments()
    var
      //TODO  ContractDocumentSetup: Record "51523402";
       //TODO ContractInitiationLine: Record "51523398";
    begin
        DeleteRelatedLinks;
        LineNo:=0;

        //TODO ContractDocumentSetup.RESET;
        //TODO ContractDocumentSetup.SETRANGE("Procurement Method","Procurement Method");
        //TODO IF ContractDocumentSetup.FINDSET THEN BEGIN
        // TODO  REPEAT
        // TODO    LineNo:=LineNo+1000;

        //TODO     ContractInitiationLine.INIT;
        //TODO     ContractInitiationLine."Document No.":="No.";
        //TODO     ContractInitiationLine."Line No.":=LineNo;
        // TODO    ContractInitiationLine."Document Code":=ContractDocumentSetup.Code;
        //TODO     ContractInitiationLine.Description:=ContractDocumentSetup.Description;
        // TODO    ContractInitiationLine.Mandatory:=ContractDocumentSetup.Mandatory;
        //     ContractInitiationLine.INSERT;
        //   UNTIL ContractDocumentSetup.NEXT=0;
        // END;
    end;

    procedure IsAttachmentsMissing(): Boolean
    var
      //TODO  ContractInitiationLine: Record "51523398";
    begin
      //TODO  ContractInitiationLine.RESET;
       //TODO ContractInitiationLine.SETRANGE("Document No.","No.");
       //TODO ContractInitiationLine.SETRANGE(Mandatory,TRUE);
      //TODO  ContractInitiationLine.SETRANGE(Attached,FALSE);
      //TODO  EXIT(ContractInitiationLine.FINDFIRST);
    end;
}

