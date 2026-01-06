table 51523400 "Contract Approval"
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
        field(7;"Contract Draft No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Contract Draft" WHERE (Status=FILTER(Approved));

            trigger OnValidate()
            begin
                ContractDraft.GET("Contract Draft No.");
                Description:=ContractDraft.Description;
                "Party B":=ContractDraft."Bidder Name";
            end;
        }
        field(8;Attachment;BLOB)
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
        field(16;"Party A";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(17;"Party B";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(19;"Duration (Years)";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Expected Completion Date":=CALCDATE('<+'+FORMAT("Duration (Years)")+'Y>',"Created Date");
            end;
        }
        field(20;"Within Budget?";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Date of Approval";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22;"Expected Completion Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523400),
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
    end;

    trigger OnInsert()
    begin
        ContractSetup.GET;
        UserSetup.GET(USERID);

        IF "No." = '' THEN
            NoSeriesManagement.InitSeries(ContractSetup."Contract Approval Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        "Created By" := USERID;
        "Created Date" := TODAY;
        "Department Code":=UserSetup."Shortcut Dimension 3 Code";
        "Party A":=Text000;
    end;

    var
        ContractSetup: Record "Contract Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        LineNo: Integer;
        Text000: Label 'KCA UNIVERSITY';
        ContractDraft: Record "51523401";
}

