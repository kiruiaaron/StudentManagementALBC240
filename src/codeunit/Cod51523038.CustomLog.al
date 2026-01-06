

codeunit 51523038 "Custom_Log"
{
    

    trigger OnRun()
    begin
    end;

    var
        LogEntries: Record "Change Log Entry-Rep";
        LastEntry: Integer;

    procedure Insert_Rec(mTable: Integer;pKey: Text[200];mType: Text[30])
    begin
          LogEntries.RESET;
          IF LogEntries.FINDLAST() THEN
          LastEntry:=LogEntries."Entry No.";

          LogEntries.INIT;
          LogEntries."Entry No.":=LastEntry+1;
          LogEntries."Date and Time":=0DT;
          LogEntries.Time:=TIME;
          LogEntries."User ID":=USERID;
          LogEntries."Table No.":=mTable;
          LogEntries."Type of Change":=1;
          LogEntries."Old Value":='Replication';
          LogEntries."Primary Key":=pKey;
          IF mType='INS' THEN
          LogEntries."Type of Change":=LogEntries."Type of Change"::Insertion;
          IF mType='DEL' THEN
          LogEntries."Type of Change":=LogEntries."Type of Change"::Deletion;
          IF (mType='MOD') OR (mType='') THEN
          LogEntries."Type of Change":=LogEntries."Type of Change"::Modification;

          LogEntries.INSERT;
    end;
    
}

 