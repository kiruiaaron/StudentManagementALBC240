

codeunit 51523006 "Leave Jnl.-Post Batch"
{
    // //Permissions = TableData 39006104 = imd;
    // //TableNo = 39006118;

    // trigger OnRun()
    // begin
    //     InsuranceJnlLine.COPY(Rec);
    //     Code;
    //     Rec := InsuranceJnlLine;
    // end;

    // var
    //     Text000: Label 'cannot exceed %1 characters';
    //     Text001: Label 'Journal Batch Name    #1##########\\';
    //     Text002: Label 'Checking lines        #2######\';
    //     Text003: Label 'Posting lines         #3###### @4@@@@@@@@@@@@@';
    //     Text004: Label 'A maximum of %1 posting number series can be used in each journal.';
    //     InsuranceJnlLine: Record "39006118";
    //     InsuranceJnlTempl: Record "39006103";
    //     InsuranceJnlBatch: Record "39006104";
    //     InsuranceReg: Record "39006102";
    //     LedgEntryDim: Record "355";
    //     InsCoverageLedgEntry: Record "39006105";
    //     InsuranceJnlLine2: Record "39006118";
    //     InsuranceJnlLine3: Record "39006118";
    //     NoSeries: Record "308" temporary;
    //     FAJnlSetup: Record "39006146";
    //     InsuranceJnlPostLine: Codeunit "39003908";
    //     InsuranceJnlCheckLine: Codeunit "39003906";
    //     NoSeriesMgt: Codeunit "No. Series";
    //     NoSeriesMgt2: array[10] of Codeunit "No. Series";
    //     DimMgt: Codeunit 408;
    //     Window: Dialog;
    //     LineCount: Integer;
    //     StartLineNo: Integer;
    //     NoOfRecords: Integer;
    //     InsuranceRegNo: Integer;
    //     LastDocNo: Code[20];
    //     LastDocNo2: Code[20];
    //     LastPostedDocNo: Code[20];
    //     NoOfPostingNoSeries: Integer;
    //     PostingNoSeriesNo: Integer;

    // procedure "Code"()
    // var
    //     JnlLineDim: Record 356;
    //     TempJnlLineDim: Record 356 temporary;
    //     UpdateAnalysisView: Codeunit 410;
    // begin
    //     WITH InsuranceJnlLine DO BEGIN
    //         SETRANGE("Journal Template Name", "Journal Template Name");
    //         SETRANGE("Journal Batch Name", "Journal Batch Name");
    //         IF RECORDLEVELLOCKING THEN
    //             LOCKTABLE;

    //         InsuranceJnlTempl.GET("Journal Template Name");
    //         InsuranceJnlBatch.GET("Journal Template Name", "Journal Batch Name");
    //         IF STRLEN(INCSTR(InsuranceJnlBatch.Name)) > MAXSTRLEN(InsuranceJnlBatch.Name) THEN
    //             InsuranceJnlBatch.FIELDERROR(
    //               Name,
    //               STRSUBSTNO(
    //                 Text000,
    //                 MAXSTRLEN(InsuranceJnlBatch.Name)));

    //         IF NOT FIND('=><') THEN BEGIN
    //             COMMIT;
    //             "Line No." := 0;
    //             EXIT;
    //         END;

    //         Window.OPEN(
    //           Text001 +
    //           Text002 +
    //           Text003);
    //         Window.UPDATE(1, "Journal Batch Name");

    //         // Check lines
    //         LineCount := 0;
    //         StartLineNo := "Line No.";
    //         REPEAT
    //             LineCount := LineCount + 1;
    //             Window.UPDATE(2, LineCount);
    //             JnlLineDim.SETRANGE("Table ID", DATABASE::"Insurance Journal Line");
    //             JnlLineDim.SETRANGE("Journal Template Name", "Journal Template Name");
    //             JnlLineDim.SETRANGE("Journal Batch Name", "Journal Batch Name");
    //             JnlLineDim.SETRANGE("Journal Line No.", "Line No.");
    //             JnlLineDim.SETRANGE("Allocation Line No.", 0);
    //             TempJnlLineDim.DELETEALL;
    //             DimMgt.CopyJnlLineDimToJnlLineDim(JnlLineDim, TempJnlLineDim);
    //             InsuranceJnlCheckLine.RunCheck(InsuranceJnlLine, TempJnlLineDim);
    //             IF NEXT = 0 THEN
    //                 FIND('-');
    //         UNTIL "Line No." = StartLineNo;
    //         NoOfRecords := LineCount;

    //         LedgEntryDim.LOCKTABLE;
    //         InsCoverageLedgEntry.LOCKTABLE;
    //         IF RECORDLEVELLOCKING THEN
    //             IF InsCoverageLedgEntry.FIND('+') THEN;
    //         InsuranceReg.LOCKTABLE;
    //         IF InsuranceReg.FIND('+') THEN
    //             InsuranceRegNo := InsuranceReg."No." + 1
    //         ELSE
    //             InsuranceRegNo := 1;

    //         // Post lines
    //         LineCount := 0;
    //         LastDocNo := '';
    //         LastDocNo2 := '';
    //         LastPostedDocNo := '';
    //         FIND('-');
    //         REPEAT
    //             LineCount := LineCount + 1;
    //             Window.UPDATE(3, LineCount);
    //             Window.UPDATE(4, ROUND(LineCount / NoOfRecords * 10000, 1));
    //             IF NOT ("Leave Application No." = '') AND
    //                (InsuranceJnlBatch."No. Series" <> '') AND
    //                ("Document No." <> LastDocNo2)
    //             THEN
    //                 TESTFIELD("Document No.", NoSeriesMgt.GetNextNo(InsuranceJnlBatch."No. Series", "Posting Date", FALSE));
    //             LastDocNo2 := "Document No.";
    //             IF "Posting No. Series" = '' THEN
    //                 "Posting No. Series" := InsuranceJnlBatch."No. Series"
    //             ELSE
    //                 IF NOT ("Leave Application No." = '') THEN
    //                     IF "Document No." = LastDocNo THEN
    //                         "Document No." := LastPostedDocNo
    //                     ELSE BEGIN
    //                         IF NOT NoSeries.GET("Posting No. Series") THEN BEGIN
    //                             NoOfPostingNoSeries := NoOfPostingNoSeries + 1;
    //                             IF NoOfPostingNoSeries > ARRAYLEN(NoSeriesMgt2) THEN
    //                                 ERROR(
    //                                   Text004,
    //                                   ARRAYLEN(NoSeriesMgt2));
    //                             NoSeries.Code := "Posting No. Series";
    //                             NoSeries.Description := FORMAT(NoOfPostingNoSeries);
    //                             NoSeries.INSERT;
    //                         END;
    //                         LastDocNo := "Document No.";
    //                         EVALUATE(PostingNoSeriesNo, NoSeries.Description);
    //                         "Document No." := NoSeriesMgt2[PostingNoSeriesNo].GetNextNo("Posting No. Series", "Posting Date", FALSE);
    //                         LastPostedDocNo := "Document No.";
    //                     END;
    //             JnlLineDim.SETRANGE("Table ID", DATABASE::"Insurance Journal Line");
    //             JnlLineDim.SETRANGE("Journal Template Name", "Journal Template Name");
    //             JnlLineDim.SETRANGE("Journal Batch Name", "Journal Batch Name");
    //             JnlLineDim.SETRANGE("Journal Line No.", "Line No.");
    //             JnlLineDim.SETRANGE("Allocation Line No.", 0);
    //             TempJnlLineDim.DELETEALL;
    //             DimMgt.CopyJnlLineDimToJnlLineDim(JnlLineDim, TempJnlLineDim);
    //             InsuranceJnlPostLine.RunWithOutCheck(InsuranceJnlLine, TempJnlLineDim);
    //         UNTIL NEXT = 0;

    //         IF InsuranceReg.FIND('+') THEN;
    //         IF InsuranceReg."No." <> InsuranceRegNo THEN
    //             InsuranceRegNo := 0;

    //         INIT;
    //         "Line No." := InsuranceRegNo;

    //         // Update/delete lines
    //         IF InsuranceRegNo <> 0 THEN BEGIN
    //             IF NOT RECORDLEVELLOCKING THEN BEGIN
    //                 JnlLineDim.LOCKTABLE(TRUE, TRUE);
    //                 LOCKTABLE(TRUE, TRUE);
    //             END;
    //             InsuranceJnlLine2.COPYFILTERS(InsuranceJnlLine);
    //             InsuranceJnlLine2.SETFILTER("Leave Application No.", '<>%1', '');
    //             IF InsuranceJnlLine2.FIND('+') THEN; // Remember the last line
    //             JnlLineDim.SETRANGE("Table ID", DATABASE::"Insurance Journal Line");
    //             JnlLineDim.COPYFILTER("Journal Template Name", "Journal Template Name");
    //             JnlLineDim.COPYFILTER("Journal Batch Name", "Journal Batch Name");
    //             JnlLineDim.SETRANGE("Allocation Line No.", 0);
    //             InsuranceJnlLine3.COPY(InsuranceJnlLine);
    //             IF InsuranceJnlLine3.FIND('-') THEN
    //                 REPEAT
    //                     JnlLineDim.SETRANGE("Journal Line No.", InsuranceJnlLine3."Line No.");
    //                     JnlLineDim.DELETEALL;
    //                     InsuranceJnlLine3.DELETE;
    //                 UNTIL InsuranceJnlLine3.NEXT = 0;
    //             InsuranceJnlLine3.RESET;
    //             InsuranceJnlLine3.SETRANGE("Journal Template Name", "Journal Template Name");
    //             InsuranceJnlLine3.SETRANGE("Journal Batch Name", "Journal Batch Name");
    //             IF NOT InsuranceJnlLine3.FIND('+') THEN
    //                 IF INCSTR("Journal Batch Name") <> '' THEN BEGIN
    //                     InsuranceJnlBatch.GET("Journal Template Name", "Journal Batch Name");
    //                     InsuranceJnlBatch.DELETE;
    //                     //FAJnlSetup.IncInsuranceJnlBatchName(InsuranceJnlBatch);
    //                     InsuranceJnlBatch.Name := INCSTR("Journal Batch Name");
    //                     IF InsuranceJnlBatch.INSERT THEN;
    //                     "Journal Batch Name" := InsuranceJnlBatch.Name;
    //                 END;

    //             InsuranceJnlLine3.SETRANGE("Journal Batch Name", "Journal Batch Name");
    //             IF (InsuranceJnlBatch."No. Series" = '') AND NOT InsuranceJnlLine3.FIND('+') THEN BEGIN
    //                 InsuranceJnlLine3.INIT;
    //                 InsuranceJnlLine3."Journal Template Name" := "Journal Template Name";
    //                 InsuranceJnlLine3."Journal Batch Name" := "Journal Batch Name";
    //                 InsuranceJnlLine3."Line No." := 10000;
    //                 InsuranceJnlLine3.INSERT;
    //                 InsuranceJnlLine3.SetUpNewLine(InsuranceJnlLine2);
    //                 InsuranceJnlLine3.MODIFY;
    //             END;
    //         END;
    //         IF InsuranceJnlBatch."No. Series" <> '' THEN
    //             NoSeriesMgt.SaveNoSeries;
    //         IF NoSeries.FIND('-') THEN
    //             REPEAT
    //                 EVALUATE(PostingNoSeriesNo, NoSeries.Description);
    //                 NoSeriesMgt2[PostingNoSeriesNo].SaveNoSeries;
    //             UNTIL NoSeries.NEXT = 0;

    //         COMMIT;
    //         CLEAR(InsuranceJnlCheckLine);
    //         CLEAR(InsuranceJnlPostLine);
    //     END;
    //     UpdateAnalysisView.UpdateAll(0, TRUE);
    //     COMMIT;
    // end;
}

