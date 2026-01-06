table 51523032 "Procurement Plan Header"
{
    // DrillDownPageID = 39005564;
    // LookupPageID = 39005564;

    fields
    {
        field(1;"No.";Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN
                  "No. Series" := '';
            end;
        }
        field(2;"Department Code";Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(3;"Campus Code";Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(5;"Budget Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6;Description;Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7;"Plan Period";Code[20])
        {
            Editable = false;
            TableRelation = "Procurement Plan Period";
        }
        field(8;"Created By";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9;"Created Date";Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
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
        field(15;"Total Budgeted Amount";Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16;"Total Planned Amount";Decimal)
        {
            CalcFormula = Sum("Procurement Plan Line"."Total Cost" WHERE ("Document No."=FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(17;"Document Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Departmental Plan,Consolidated Plan';
            OptionMembers = "Departmental Plan","Consolidated Plan";
        }
        field(19;"Pending Approvals";Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE ("Table ID"=CONST(51523032),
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
    var
        PlanPeriod: Code[20];
        CurrentSemester: Integer;
        BudgetedAmount: Decimal;
    begin


        PurchasesPayablesSetup.GET;
        UserSetup.GET(USERID);

       //todo ProcurementManagement.GetActiveProcurementPlanPeriod(PlanPeriod,CurrentSemester);
        IF ProcurementPlanAlreadyExist(UserSetup."Shortcut Dimension 3 Code") THEN
          ERROR(STRSUBSTNO(Error000,UserSetup."Shortcut Dimension 3 Code",PlanPeriod));

        IF "No." = '' THEN
          //todo  NoSeriesManagement.InitSeries(PurchasesPayablesSetup."Procurement Plan Nos.", xRec."No. Series", TODAY, "No.", "No. Series");

        GetBudgetAmount(UserSetup."Shortcut Dimension 3 Code",PlanPeriod,BudgetedAmount);
        IF BudgetedAmount=0 THEN
          ERROR(STRSUBSTNO(Error001,UserSetup."Shortcut Dimension 3 Code"))
        ELSE
            "Total Budgeted Amount":=BudgetedAmount;

        "Created By" := USERID;
        "Created Date" := TODAY;
        "Department Code":=UserSetup."Shortcut Dimension 3 Code";
        "Plan Period":=PlanPeriod;
        ValidateDesc;
    end;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        UserSetup: Record "User Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        Text000: Label 'Annual Procurement Plan for %1 Department';
        Error000: Label 'Procurement Plan for %1 Department, Period %2 already exist';
        Error001: Label 'No Budgeted Amount exist for %1 department';
      //todo  ProcurementManagement: Codeunit Semester;

    local procedure ValidateDesc()
    begin
        TESTFIELD("Department Code");
        Description:=STRSUBSTNO(Text000,"Department Code");
    end;

    local procedure DeleteRelatedLinks()
    var
        ProcurementPlanLine: Record "Procurement Plan Line";
    begin
        ProcurementPlanLine.RESET;
        ProcurementPlanLine.SETRANGE("Document No.","No.");
        ProcurementPlanLine.DELETEALL;
    end;

    procedure ProcurementPlanLinesExist(): Boolean
    var
        ProcurementPlanLine: Record "Procurement Plan Line";
    begin
        ProcurementPlanLine.SETRANGE("Document No.","No.");
        ProcurementPlanLine.SETFILTER(Quantity,'<>%1',0);
        EXIT(NOT ProcurementPlanLine.ISEMPTY);
    end;

    procedure IsProcurementPlanNotBalanced(): Boolean
    var
        ProcurementPlanLine: Record "Procurement Plan Line";
    begin
        ProcurementPlanLine.SETRANGE("Document No.","No.");
        ProcurementPlanLine.SETRANGE(Balanced,FALSE);
        EXIT(ProcurementPlanLine.FINDFIRST);
    end;

    local procedure ProcurementPlanAlreadyExist(DepartmentCode: Code[20]): Boolean
    var
        ProcurementPlanHeader: Record "Procurement Plan Header";
        PlanPeriod: Code[20];
        CurrentSemester: Integer;
    begin
     //todo   ProcurementManagement.GetActiveProcurementPlanPeriod(PlanPeriod,CurrentSemester);

        ProcurementPlanHeader.RESET;
        ProcurementPlanHeader.SETRANGE("Department Code",DepartmentCode);
        ProcurementPlanHeader.SETRANGE("Plan Period",PlanPeriod);
        EXIT(ProcurementPlanHeader.FINDFIRST);
    end;

    local procedure GetBudgetAmount(DepartmentCode: Code[20];PlanPeriod: Code[20];var BudgetedAmount: Decimal)
    var
        ProcurementPlanBudget: Record "51523396";
    begin
        IF ProcurementPlanBudget.GET(DepartmentCode,PlanPeriod) THEN
          BudgetedAmount:=ProcurementPlanBudget."Budgeted Amount";
    end;
}

