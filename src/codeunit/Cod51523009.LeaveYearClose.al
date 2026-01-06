

codeunit 51523009 "Leave Year-Close"
{
    /* TableNo = 39006136;

    trigger OnRun()
    begin
        AccountingPeriod.COPY(Rec);
        Code;
        Rec := AccountingPeriod;
    end;

    var
        Text001: Label 'You must create a new fiscal year before you can close the old year.';
        Text002: Label 'This function closes the fiscal year from %1 to %2. ';
        Text003: Label 'Once the fiscal year is closed it cannot be opened again, and the periods in the fiscal year cannot be changed.\\';
        Text004: Label 'Do you want to close the fiscal year?';
        AccountingPeriod: Record "39006136";
        AccountingPeriod2: Record "39006136";
        AccountingPeriod3: Record "39006136";
        FiscalYearStartDate: Date;
        FiscalYearEndDate: Date;

    local procedure "Code"()
    begin
        WITH AccountingPeriod DO BEGIN
          AccountingPeriod2.SETRANGE(Closed,FALSE);
          AccountingPeriod2.FIND('-');

          FiscalYearStartDate := AccountingPeriod2."Starting Date";
          AccountingPeriod := AccountingPeriod2;
          TESTFIELD("New Fiscal Year",TRUE);

          AccountingPeriod2.SETRANGE("New Fiscal Year",TRUE);
          IF AccountingPeriod2.FIND('>') THEN BEGIN
            FiscalYearEndDate := CALCDATE('<-1D>',AccountingPeriod2."Starting Date");

            AccountingPeriod3 := AccountingPeriod2;
            AccountingPeriod2.SETRANGE("New Fiscal Year");
            AccountingPeriod2.FIND('<');
          END ELSE
            ERROR(Text001);

          IF NOT
             CONFIRM(
               Text002 +
               Text003 +
               Text004,FALSE,
               FiscalYearStartDate,FiscalYearEndDate)
          THEN
            EXIT;

          RESET;

          SETRANGE("Starting Date",FiscalYearStartDate,AccountingPeriod2."Starting Date");
          MODIFYALL(Closed,TRUE);

          SETRANGE("Starting Date",FiscalYearStartDate,AccountingPeriod3."Starting Date");
          MODIFYALL("Date Locked",TRUE);

          RESET;
        END;
    end; *///TODO
}

