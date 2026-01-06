

codeunit 51523041 MpesaWebService
{

    trigger OnRun()
    begin
    end;

    var
        MPESA: Record MPESA;

    procedure CreateMpesaTransaction(TransID: Text; TransactionType: Text; MPESA_ID: Code[10]; TransTime: Time; TransDate: Date; TransAmount: Decimal; BusinessShortCode: Text; AccountNo: Code[50]; MSISDN: Text; FirstName: Text; MiddleName: Text; LastName: Text; MessageArrivalTime: DateTime)
    begin
        MPESA.TransID := TransID;
        MPESA.TransactionType := TransactionType;
        MPESA.MPESA_ID := MPESA_ID;
        MPESA.TransTime := TransTime;
        MPESA.TransDate := TransDate;
        MPESA.TransAmount := TransAmount;
        MPESA.BusinessShortCode := BusinessShortCode;
        MPESA.StudentNo := AccountNo;
        MPESA.MSISDN := MSISDN;
        MPESA.FirstName := FirstName;
        MPESA.MiddleName := MiddleName;
        MPESA.LastName := LastName;
        MPESA.MessageArrivalTime := MessageArrivalTime;
        MPESA.INSERT(TRUE);
    end;
}

