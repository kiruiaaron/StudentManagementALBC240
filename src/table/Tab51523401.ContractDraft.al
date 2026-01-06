table 51523401 "Contract Draft"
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
        field(2;Description;Text[200])
        {
            DataClassification = ToBeClassified;
            Editable = false;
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
        field(7;"Contract Initiation No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Contract Initiation Header" WHERE (Status=FILTER(Approved));

            trigger OnValidate()
            begin
                ContractInitiationHeader.GET("Contract Initiation No.");
                Description:=ContractInitiationHeader.Description;
                "Bidder Name":=ContractInitiationHeader."Bidder Name";
            end;
        }
        field(8;Attachment;BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(9;Description2;Text[200])
        {
            DataClassification = ToBeClassified;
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
        field(15;Attached;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Bidder Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(19;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523401),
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

    trigger OnInsert()
    begin
        ContractSetup.GET;
        UserSetup.GET(USERID);

        IF "No." = '' THEN
            NoSeriesManagement.InitSeries(ContractSetup."Contract Draft Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        "Created By" := USERID;
        "Created Date" := TODAY;
        "Department Code":=UserSetup."Shortcut Dimension 3 Code";
    end;

    var
        ContractSetup: Record "Contract Setup";
        UserSetup: Record "User Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        ContractInitiationHeader: Record "Contract Initiation Header";
}

