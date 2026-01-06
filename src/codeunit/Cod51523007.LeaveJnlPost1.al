

codeunit 51523007 "Leave Jnl.-Post1"
{
    /* TableNo = 39006118;

    trigger OnRun()
    begin
        InsuranceJnlLine.COPY(Rec);
        Code;
        Rec.COPY(InsuranceJnlLine);
    end;

    var
        Text000: Label 'Do you want to post the journal lines?';
        Text001: Label 'There is nothing to post.';
        Text002: Label 'The journal lines were successfully posted.';
        Text003: Label 'The journal lines were successfully posted. You are now in the %1 journal.';
        InsuranceJnlTempl: Record "39006103";
        InsuranceJnlLine: Record "39006118";
        InsuranceJnlPostBatch: Codeunit "39003909";
        TempJnlBatchName: Code[10];

    local procedure "Code"()
    begin
        WITH InsuranceJnlLine DO BEGIN
          InsuranceJnlTempl.GET("Journal Template Name");
          InsuranceJnlTempl.TESTFIELD("Force Posting Report",FALSE);

          IF NOT CONFIRM(Text000,FALSE) THEN
            EXIT;

          TempJnlBatchName := "Journal Batch Name";

          InsuranceJnlPostBatch.RUN(InsuranceJnlLine);

          IF "Line No." = 0 THEN
            MESSAGE(Text001)
          ELSE
            IF TempJnlBatchName = "Journal Batch Name" THEN
              MESSAGE(Text002)
            ELSE
              MESSAGE(
                Text003,
                "Journal Batch Name");

          IF NOT FIND('=><') OR (TempJnlBatchName <> "Journal Batch Name") THEN BEGIN
            RESET;
            FILTERGROUP := 2;
            SETRANGE("Journal Template Name","Journal Template Name");
            SETRANGE("Journal Batch Name","Journal Batch Name");
            FILTERGROUP := 0;
            "Line No." := 1;
          END;
        END;
    end; *///TODO
}

