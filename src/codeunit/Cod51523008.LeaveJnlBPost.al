

codeunit 51523008 "Leave Jnl.-B.Post"
{
    /* TableNo = 39006104;

    trigger OnRun()
    begin
        InsuranceJnlBatch.COPY(Rec);
        Code;
        Rec.COPY(InsuranceJnlBatch);
    end;

    var
        Text000: Label 'Do you want to post the journals?';
        Text001: Label 'The journals were successfully posted.';
        Text002: Label 'It was not possible to post all of the journals. ';
        Text003: Label 'The journals that were not successfully posted are now marked.';
        InsuranceJnlTempl: Record "39006103";
        InsuranceJnlBatch: Record "39006104";
        InsuranceJnlLine: Record "39006118";
        InsuranceJnlPostBatch: Codeunit "39003909";
        JournalWithErrors: Boolean;

    local procedure "Code"()
    begin
        WITH InsuranceJnlBatch DO BEGIN
          InsuranceJnlTempl.GET("Journal Template Name");
          InsuranceJnlTempl.TESTFIELD("Force Posting Report",FALSE);

          IF NOT CONFIRM(Text000,FALSE) THEN
            EXIT;

          FIND('-');
          REPEAT
            InsuranceJnlLine."Journal Template Name" := "Journal Template Name";
            InsuranceJnlLine."Journal Batch Name" := Name;
            InsuranceJnlLine."Line No." := 1;

            CLEAR(InsuranceJnlPostBatch);
            IF InsuranceJnlPostBatch.RUN(InsuranceJnlLine) THEN
              MARK(FALSE)
            ELSE BEGIN
              MARK(TRUE);
              JournalWithErrors := TRUE;
            END;
          UNTIL NEXT = 0;

          IF NOT JournalWithErrors THEN
            MESSAGE(Text001)
          ELSE
            MESSAGE(
              Text002 +
              Text003);

          IF NOT FIND('=><') THEN BEGIN
            RESET;
            FILTERGROUP := 2;
            SETRANGE("Journal Template Name","Journal Template Name");
            FILTERGROUP := 0;
            Name := '';
          END;
        END;
    end; *///TODO
}

