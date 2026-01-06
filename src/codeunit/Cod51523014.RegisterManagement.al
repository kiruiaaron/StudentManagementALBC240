
codeunit 51523014 "Register Management"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        RegisterNo: Integer;
        FromEntryNo: Integer;
        ToEntryNo: Integer;

    procedure ResetValues()
    begin
        RegisterNo:=0;FromEntryNo:=0;ToEntryNo:=0;
    end;

    procedure SetRegisterNumber(var "No.": Integer)
    begin
        RegisterNo:="No.";
    end;

    procedure SetFromEntryNumber(var "No.": Integer)
    begin
        FromEntryNo:="No.";
    end;

    procedure SetToEntryNumber(var "No.": Integer)
    begin
        ToEntryNo:="No.";
    end;

    procedure GetRegisterNumber() RegisterNumber: Integer
    begin
        RegisterNumber:=RegisterNo;
        EXIT(RegisterNumber);
    end;

    procedure GetFromEntryNo() EntryNo: Integer
    begin
        EntryNo:=FromEntryNo;
        EXIT(EntryNo);
    end;

    procedure GetToEntryNo() EntryNo: Integer
    begin
        EntryNo:=ToEntryNo;
        EXIT(EntryNo);
    end;
}

