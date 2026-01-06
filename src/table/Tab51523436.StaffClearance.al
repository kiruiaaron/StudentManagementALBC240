table 51523436 "Staff Clearance"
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
            Editable = false;
        }
        field(4;"Department Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(5;"Staff No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                HREmployee.GET("Staff No.");
                "Staff Name":=HREmployee.FullName;

                UserSetup.RESET;
                UserSetup.SETRANGE("Employee ID","Staff No.");
                IF UserSetup.FINDFIRST THEN
                  "Department Code":=UserSetup."Shortcut Dimension 3 Code";
            end;
        }
        field(6;"Clearing Date";Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7;"Campus Code";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(8;"Mode of Exit";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Retirement,Resignation,End of Contract,Termination,Death';
            OptionMembers = " ",Retirement,Resignation,"End of Contract",Termination,Death;
        }
        field(9;"Last Employment Date";Date)
        {
            DataClassification = ToBeClassified;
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
        field(19;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523390),
                                                        "Document No."=FIELD("No."),
                                                        Status=FILTER(Open|Created)));
            Caption = 'Pending Approvals';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20;"Staff Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(21;Confirmed;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(22;"Immediate Supervisor";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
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
        DeleteRelatedLinks;
    end;

    trigger OnInsert()
    begin
        HumanResourcesSetup.GET;
        IF "No." = '' THEN
          NoSeriesManagement.InitSeries(HumanResourcesSetup."Staff Clearance Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        "Clearing Date" := TODAY;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        HREmployee: Record "HR Employee";

    local procedure DeleteRelatedLinks()
    var
        StaffClearanceLevelDetail: Record "51523438";
    begin
        StaffClearanceLevelDetail.RESET;
        StaffClearanceLevelDetail.SETRANGE("Clearance No.","No.");
        StaffClearanceLevelDetail.DELETEALL;
    end;
}

