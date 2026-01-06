

codeunit 51523005 "Leave Jnl.-Post Line"
{
    Permissions = TableData 5629 = rimd,
                  TableData 5636 = rimd;
    //TableNo = 39006118;//TODO

    /* trigger OnRun()
    var
        TempJnlLineDim2: Record 356 temporary;
    begin
        GLSetup.GET;
        TempJnlLineDim2.RESET;
        TempJnlLineDim2.DELETEALL;
        IF "Shortcut Dimension 1 Code" <> '' THEN BEGIN
            TempJnlLineDim2."Table ID" := DATABASE::"Insurance Journal Line";
            TempJnlLineDim2."Journal Template Name" := "Journal Template Name";
            TempJnlLineDim2."Journal Batch Name" := "Journal Batch Name";
            TempJnlLineDim2."Journal Line No." := "Line No.";
            TempJnlLineDim2."Dimension Code" := GLSetup."Global Dimension 1 Code";
            TempJnlLineDim2."Dimension Value Code" := "Shortcut Dimension 1 Code";
            TempJnlLineDim2.INSERT;
        END;
        IF "Shortcut Dimension 2 Code" <> '' THEN BEGIN
            TempJnlLineDim2."Table ID" := DATABASE::"HR Journal Line";
            TempJnlLineDim2."Journal Template Name" := "Journal Template Name";
            TempJnlLineDim2."Journal Batch Name" := "Journal Batch Name";
            TempJnlLineDim2."Journal Line No." := "Line No.";
            TempJnlLineDim2."Dimension Code" := GLSetup."Global Dimension 2 Code";
            TempJnlLineDim2."Dimension Value Code" := "Shortcut Dimension 2 Code";
            TempJnlLineDim2.INSERT;
        END;
        RunWithCheck(Rec, TempJnlLineDim2);
    end;//TODO
 */
    var
        GLSetup: Record 98;
        //FA: Record "39006140";//TODO
        //Insurance: Record "39006175";//TODO
        //InsuranceJnlLine: Record "39006118";//TODO
        //InsCoverageLedgEntry: Record "39006105";//TODO
        //InsCoverageLedgEntry2: Record "39006105";//TODO
        //InsuranceReg: Record "39006102";//TODO
        TempJnlLineDim: Record 356 temporary;
        //InsuranceJnlCheckLine: Codeunit "39003906";//TODO
        //MakeInsCoverageLedgEntry: Codeunit "39003913";//TODO
        DimMgt: Codeunit 408;
        NextEntryNo: Integer;

    /* procedure RunWithCheck(var InsuranceJnlLine2: Record "39006118"; var TempJnlLineDim2: Record 356)
    begin
        InsuranceJnlLine.COPY(InsuranceJnlLine2);
        TempJnlLineDim.RESET;
        TempJnlLineDim.DELETEALL;
        DimMgt.CopyJnlLineDimToJnlLineDim(TempJnlLineDim2, TempJnlLineDim);
        Code(TRUE);
        InsuranceJnlLine2 := InsuranceJnlLine;
    end; *///TODO

    /* procedure RunWithOutCheck(var InsuranceJnlLine2: Record "39006118"; var TempJnlLineDim2: Record 356)
    begin
        InsuranceJnlLine.COPY(InsuranceJnlLine2);
        TempJnlLineDim.RESET;
        TempJnlLineDim.DELETEALL;
        DimMgt.CopyJnlLineDimToJnlLineDim(TempJnlLineDim2, TempJnlLineDim);
        Code(FALSE);
        InsuranceJnlLine2 := InsuranceJnlLine;
    end; *///TODO

    /* local procedure "Code"(CheckLine: Boolean)
    begin
        WITH InsuranceJnlLine DO BEGIN
            IF "Leave Application No." = '' THEN
                EXIT;
            IF CheckLine THEN
                InsuranceJnlCheckLine.RunCheck(InsuranceJnlLine, TempJnlLineDim);
            Insurance.GET("Leave Application No.");
            FA.GET("Staff No.");
            MakeInsCoverageLedgEntry.CopyFromJnlLine(InsCoverageLedgEntry, InsuranceJnlLine);
            MakeInsCoverageLedgEntry.CopyFromInsuranceCard(InsCoverageLedgEntry, Insurance);
        END;
        IF NextEntryNo = 0 THEN BEGIN
            InsCoverageLedgEntry.LOCKTABLE;
            IF InsCoverageLedgEntry2.FIND('+') THEN
                NextEntryNo := InsCoverageLedgEntry2."Entry No.";
            InsuranceReg.LOCKTABLE;
            IF InsuranceReg.FIND('+') THEN
                InsuranceReg."No." := InsuranceReg."No." + 1
            ELSE
                InsuranceReg."No." := 1;
            InsuranceReg.INIT;
            InsuranceReg."From Entry No." := NextEntryNo + 1;
            InsuranceReg."Creation Date" := TODAY;
            InsuranceReg."Source Code" := InsuranceJnlLine."Source Code";
            InsuranceReg."Journal Batch Name" := InsuranceJnlLine."Journal Batch Name";
            InsuranceReg."User ID" := USERID;
        END;
        NextEntryNo := NextEntryNo + 1;
        InsCoverageLedgEntry."Entry No." := NextEntryNo;
        InsCoverageLedgEntry.INSERT;
        DimMgt.MoveJnlLineDimToLedgEntryDim(
          TempJnlLineDim, DATABASE::"Ins. Coverage Ledger Entry",
          InsCoverageLedgEntry."Entry No.");
        IF InsuranceReg."To Entry No." = 0 THEN BEGIN
            InsuranceReg."To Entry No." := NextEntryNo;
            InsuranceReg.INSERT;
        END ELSE BEGIN
            InsuranceReg."To Entry No." := NextEntryNo;
            InsuranceReg.MODIFY;
        END;
    end; *///TODO
}

