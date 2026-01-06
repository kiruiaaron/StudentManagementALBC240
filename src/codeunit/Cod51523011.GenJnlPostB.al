

codeunit 51523011 "Gen. Jnl.-Post B"
{
    TableNo = 81;

    trigger OnRun()
    begin
        GenJnlLine.COPY(Rec);
        Code;
        Rec.COPY(GenJnlLine);
    end;

    var
        Text000: Label 'cannot be filtered when posting recurring journals';
        Text001: Label 'Do you want to post the journal lines?';
        Text002: Label 'There is nothing to post.';
        Text003: Label 'The journal lines were successfully posted.';
        Text004: Label 'The journal lines were successfully posted. You are now in the %1 journal.';
        GenJnlTemplate: Record 80;
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit 13;
        TempJnlBatchName: Code[10];

    local procedure "Code"()
    begin
        WITH GenJnlLine DO BEGIN
            GenJnlTemplate.GET("Journal Template Name");
            GenJnlTemplate.TESTFIELD("Force Posting Report", FALSE);
            IF GenJnlTemplate.Recurring AND (GETFILTER("Posting Date") <> '') THEN
                FIELDERROR("Posting Date", Text000);

            //IF NOT CONFIRM(Text001,FALSE) THEN
            //EXIT;

            TempJnlBatchName := "Journal Batch Name";

            GenJnlPostBatch.RUN(GenJnlLine);

            IF "Line No." = 0 THEN
                MESSAGE(Text002)
            ELSE
                /*
                  IF TempJnlBatchName = "Journal Batch Name" THEN
                    MESSAGE(Text003)
                  ELSE
                    MESSAGE(
                      Text004,
                      "Journal Batch Name");//TODO
                */
                IF NOT FIND('=><') OR (TempJnlBatchName <> "Journal Batch Name") THEN BEGIN
                    RESET;
                    FILTERGROUP(2);
                    SETRANGE("Journal Template Name", "Journal Template Name");
                    SETRANGE("Journal Batch Name", "Journal Batch Name");
                    FILTERGROUP(0);
                    "Line No." := 1;
                END;
        END;

    end;
}

