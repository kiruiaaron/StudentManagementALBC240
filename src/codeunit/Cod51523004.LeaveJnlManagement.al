
    
codeunit 51523004 LeaveJnlManagement
{
    Permissions = TableData 5633=imd,
                  TableData 5634=imd;

    trigger OnRun()
    begin
    end;

    var
        Text000: Label 'Leave';
        Text001: Label 'Leave Journal';
        Text002: Label 'DEFAULT';
        Text003: Label 'Default Journal';
        OldInsuranceNo: Code[20];
        OldFANo: Code[20];
        OpenFromBatch: Boolean;

    /* procedure TemplateSelection(var FormID: Integer;var InsuranceJnlLine: Record 39006118 ;var JnlSelected: Boolean)
    var
        InsuranceJnlTempl: Record "39006103";
    begin
        JnlSelected := TRUE;

        InsuranceJnlTempl.RESET;
        InsuranceJnlTempl.SETRANGE("Form ID",FormID);

        CASE InsuranceJnlTempl.COUNT OF
          0:
          BEGIN
              InsuranceJnlTempl.INIT;
              InsuranceJnlTempl.Name := Text000;
              InsuranceJnlTempl.Description := Text001;
              InsuranceJnlTempl.VALIDATE("Form ID");
              InsuranceJnlTempl.INSERT;
              COMMIT;
            END;
          1:
            InsuranceJnlTempl.FIND('-');
          ELSE
            JnlSelected := FORM.RUNMODAL(0,InsuranceJnlTempl) = ACTION::LookupOK;
        END;
        IF JnlSelected THEN BEGIN
          InsuranceJnlLine.FILTERGROUP := 2;
          InsuranceJnlLine.SETRANGE("Journal Template Name",InsuranceJnlTempl.Name);
          InsuranceJnlLine.FILTERGROUP := 0;
          IF OpenFromBatch THEN BEGIN
            InsuranceJnlLine."Journal Template Name" := '';
            FORM.RUN(InsuranceJnlTempl."Form ID",InsuranceJnlLine);
          END;
        END;
    end;

    procedure TemplateSelectionFromBatch(var InsuranceJnlBatch: Record "39006104")
    var
        InsuranceJnlLine: Record "39006118";
        InsuranceJnlTempl: Record "39006103";
        JnlSelected: Boolean;
    begin
        OpenFromBatch := TRUE;
        InsuranceJnlTempl.GET(InsuranceJnlBatch."Journal Template Name");
        InsuranceJnlTempl.TESTFIELD("Form ID");
        InsuranceJnlBatch.TESTFIELD(Name);

        InsuranceJnlLine.FILTERGROUP := 2;
        InsuranceJnlLine.SETRANGE("Journal Template Name",InsuranceJnlTempl.Name);
        InsuranceJnlLine.FILTERGROUP := 0;

        InsuranceJnlLine."Journal Template Name" := '';
        InsuranceJnlLine."Journal Batch Name" := InsuranceJnlBatch.Name;
        FORM.RUN(InsuranceJnlTempl."Form ID",InsuranceJnlLine);
    end;

    procedure OpenJournal(var CurrentJnlBatchName: Code[10];var InsuranceJnlLine: Record "39006118")
    begin
        CheckTemplateName(InsuranceJnlLine.GETRANGEMAX("Journal Template Name"),CurrentJnlBatchName);
        InsuranceJnlLine.FILTERGROUP := 2;
        InsuranceJnlLine.SETRANGE("Journal Batch Name",CurrentJnlBatchName);
        InsuranceJnlLine.FILTERGROUP := 0;
    end;

    procedure OpenJnlBatch(var InsuranceJnlBatch: Record "39006104")
    var
        InsuranceJnlTemplate: Record "39006103";
        InsuranceJnlLine: Record "39006118";
        JnlSelected: Boolean;
    begin
        IF InsuranceJnlBatch.GETFILTER("Journal Template Name") <> '' THEN
          EXIT;
        InsuranceJnlBatch.FILTERGROUP(2);
        IF InsuranceJnlBatch.GETFILTER("Journal Template Name") <> '' THEN BEGIN
          InsuranceJnlBatch.FILTERGROUP(0);
          EXIT;
        END;
        InsuranceJnlBatch.FILTERGROUP(0);

        IF NOT InsuranceJnlBatch.FIND('-') THEN BEGIN
          IF NOT InsuranceJnlTemplate.FIND('-') THEN
            TemplateSelection(0,InsuranceJnlLine,JnlSelected);
          IF InsuranceJnlTemplate.FIND('-') THEN
            CheckTemplateName(InsuranceJnlTemplate.Name,InsuranceJnlBatch.Name);
        END;
        InsuranceJnlBatch.FIND('-');
        JnlSelected := TRUE;
        IF InsuranceJnlBatch.GETFILTER("Journal Template Name") <> '' THEN
           InsuranceJnlTemplate.SETRANGE(Name,InsuranceJnlBatch.GETFILTER("Journal Template Name"));
        CASE InsuranceJnlTemplate.COUNT OF
          1:
            InsuranceJnlTemplate.FIND('-');
          ELSE
            JnlSelected := FORM.RUNMODAL(0,InsuranceJnlTemplate) = ACTION::LookupOK;
        END;
        IF NOT JnlSelected THEN
          ERROR('');

        InsuranceJnlBatch.FILTERGROUP(2);
        InsuranceJnlBatch.SETRANGE("Journal Template Name",InsuranceJnlTemplate.Name);
        InsuranceJnlBatch.FILTERGROUP(0);
    end;

    procedure CheckName(CurrentJnlBatchName: Code[10];var InsuranceJnlLine: Record "39006118")
    var
        InsuranceJnlBatch: Record "39006104";
    begin
        InsuranceJnlBatch.GET(InsuranceJnlLine.GETRANGEMAX("Journal Template Name"),CurrentJnlBatchName);
    end;

    procedure SetName(CurrentJnlBatchName: Code[10];var InsuranceJnlLine: Record "39006118")
    begin
        InsuranceJnlLine.FILTERGROUP := 2;
        InsuranceJnlLine.SETRANGE("Journal Batch Name",CurrentJnlBatchName);
        InsuranceJnlLine.FILTERGROUP := 0;
        IF InsuranceJnlLine.FIND('-') THEN;
    end;

    procedure LookupName(var CurrentJnlBatchName: Code[10];var InsuranceJnlLine: Record "39006118"): Boolean
    var
        InsuranceJnlBatch: Record "39006104";
    begin
        COMMIT;
        InsuranceJnlBatch."Journal Template Name" := InsuranceJnlLine.GETRANGEMAX("Journal Template Name");
        InsuranceJnlBatch.Name := InsuranceJnlLine.GETRANGEMAX("Journal Batch Name");
        InsuranceJnlBatch.FILTERGROUP(2);
        InsuranceJnlBatch.SETRANGE("Journal Template Name",InsuranceJnlBatch."Journal Template Name");
        InsuranceJnlBatch.FILTERGROUP(0);
        IF FORM.RUNMODAL(0,InsuranceJnlBatch) = ACTION::LookupOK THEN BEGIN
          CurrentJnlBatchName := InsuranceJnlBatch.Name;
          SetName(CurrentJnlBatchName,InsuranceJnlLine);
        END;
    end;

    procedure CheckTemplateName(CurrentJnlTemplateName: Code[10];var CurrentJnlBatchName: Code[10])
    var
        InsuranceJnlBatch: Record "39006104";
    begin
        IF NOT InsuranceJnlBatch.GET(CurrentJnlTemplateName,CurrentJnlBatchName) THEN BEGIN
          InsuranceJnlBatch.SETRANGE("Journal Template Name",CurrentJnlTemplateName);
          IF NOT InsuranceJnlBatch.FIND('-') THEN BEGIN
            InsuranceJnlBatch.INIT;
            InsuranceJnlBatch."Journal Template Name" := CurrentJnlTemplateName;
            InsuranceJnlBatch.SetupNewBatch;
            InsuranceJnlBatch.Name := Text002;
            InsuranceJnlBatch.Description := Text003;
            InsuranceJnlBatch.INSERT(TRUE);
            COMMIT;
          END;
          CurrentJnlBatchName := InsuranceJnlBatch.Name;
        END;
    end;

    procedure GetDescriptions(InsuranceJnlLine: Record "39006118";var InsuranceDescription: Text[30];var FADescription: Text[30])
    var
        Insurance: Record "39006175";
        FA: Record "39006140";
    begin
        IF InsuranceJnlLine."Leave Application No." <> OldInsuranceNo THEN BEGIN
          InsuranceDescription := '';
          IF InsuranceJnlLine."Leave Application No." <> '' THEN
            IF Insurance.GET(InsuranceJnlLine."Leave Application No.") THEN
              InsuranceDescription := Insurance.Description;
          OldInsuranceNo := InsuranceJnlLine."Leave Application No.";
        END;
        IF InsuranceJnlLine."Staff No." <> OldFANo THEN BEGIN
          FADescription := '';
          IF InsuranceJnlLine."Staff No." <> '' THEN
            IF FA.GET(InsuranceJnlLine."Staff No.") THEN
              FADescription := FA."First Name";
          OldFANo := FA."No.";
        END;
    end; *///TODO
}

