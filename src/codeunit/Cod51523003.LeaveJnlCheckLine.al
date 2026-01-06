

codeunit 51523003 "Leave Jnl.-Check Line"
{
    //TableNo = 39006118;///TODO

    /* trigger OnRun()
    var
        TempJnlLineDim: Record "Dim. Value per Account" temporary;
    begin
        GLSetup.GET;
        IF "Shortcut Dimension 1 Code" <> '' THEN BEGIN
            TempJnlLineDim."Table ID" := DATABASE::"HR Journal Line";
            TempJnlLineDim."Journal Template Name" := "Journal Template Name";
            TempJnlLineDim."Journal Batch Name" := "Journal Batch Name";
            TempJnlLineDim."Journal Line No." := "Line No.";
            TempJnlLineDim."Dimension Code" := GLSetup."Global Dimension 1 Code";
            TempJnlLineDim."Dimension Value Code" := "Shortcut Dimension 1 Code";
            TempJnlLineDim.INSERT;
        END;
        IF "Shortcut Dimension 2 Code" <> '' THEN BEGIN
            TempJnlLineDim."Table ID" := DATABASE::"HR Journal Line";
            TempJnlLineDim."Journal Template Name" := "Journal Template Name";
            TempJnlLineDim."Journal Batch Name" := "Journal Batch Name";
            TempJnlLineDim."Journal Line No." := "Line No.";
            TempJnlLineDim."Dimension Code" := GLSetup."Global Dimension 2 Code";
            TempJnlLineDim."Dimension Value Code" := "Shortcut Dimension 2 Code";
            TempJnlLineDim.INSERT;
        END;
        RunCheck(Rec, TempJnlLineDim);
    end; *///TODO

    var
        Text000: Label 'The combination of dimensions used in %1 %2, %3, %4 is blocked. %5';
        Text001: Label 'A dimension used in %1 %2, %3, %4 has caused an error. %5';
        GLSetup: Record 98;
        //FASetup: Record 39006146;TODO
        DimMgt: Codeunit 408;
        CallNo: Integer;
        Text002: Label 'The Posting Date Must be within the Leave open periods';
        Text003: Label 'The Posting Date Must be within the allowed Setup date';
        //LeaveEntries: Record 39006105;//TODO
        Text004: Label 'The Allocation of Leave days has been done for the period';

    /* procedure RunCheck(var InsuranceJnlLine: Record 39006118; var JnlLineDim: Record 356)
    var
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        WITH InsuranceJnlLine DO BEGIN
            IF "Leave Entry Type" = "Leave Entry Type"::Negative THEN BEGIN
                TESTFIELD("Leave Application No.");
            END;
            TESTFIELD("Document No.");
            TESTFIELD("Posting Date");
            TESTFIELD("Staff No.");
            CallNo := 1;

            IF NOT DimMgt.CheckJnlLineDimComb(JnlLineDim) THEN
                ERROR(
                  Text000,
                  TABLECAPTION, "Journal Template Name", "Journal Batch Name", "Line No.",
                  DimMgt.GetDimCombErr);

            TableID[1] := DATABASE::Table39006175;
            No[1] := "Leave Application No.";
            IF NOT DimMgt.CheckJnlLineDimValuePosting(JnlLineDim, TableID, No) THEN
                IF "Line No." <> 0 THEN
                    ERROR(
                      Text001,
                      TABLECAPTION, "Journal Template Name", "Journal Batch Name", "Line No.",
                      DimMgt.GetDimValuePostingErr)
                ELSE
                    ERROR(DimMgt.GetDimValuePostingErr);
        END;
        ValidatePostingDate(InsuranceJnlLine);
    end;
 *///TODO
    /* procedure ValidatePostingDate(var InsuranceJnlLine: Record 39006118)
    begin
        WITH InsuranceJnlLine DO BEGIN
            IF "Leave Entry Type" = "Leave Entry Type"::Negative THEN BEGIN
                TESTFIELD("Leave Application No.");
            END;
            TESTFIELD("Document No.");
            TESTFIELD("Posting Date");
            TESTFIELD("Staff No.");
            IF ("Posting Date" < "Leave Period Start Date") OR
               ("Posting Date" > "Leave Period End Date") THEN
                ERROR(FORMAT(Text002));

            FASetup.GET();
            IF (FASetup."Leave Posting Period[FROM]" <> 0D) AND (FASetup."Leave Posting Period[TO]" <> 0D) THEN BEGIN
                IF ("Posting Date" < FASetup."Leave Posting Period[FROM]") OR
                   ("Posting Date" > FASetup."Leave Posting Period[TO]") THEN
                    ERROR(FORMAT(Text003));
            END;
            LeaveEntries.RESET;
            LeaveEntries.SETRANGE(LeaveEntries."Leave Type", "Leave Type Code");
            IF LeaveEntries.FIND('-') THEN BEGIN
                IF LeaveEntries."Leave Transaction Type" = LeaveEntries."Leave Transaction Type"::"Leave Allocation" THEN BEGIN
                    IF (LeaveEntries."Posting Date" < "Leave Period Start Date") OR
                       (LeaveEntries."Posting Date" > "Leave Period End Date") THEN
                        ERROR(FORMAT(Text004));
                END;
            END;
        END;
    end; *///TODO
}

