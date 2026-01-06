
report 51523247 "Update Course Reg Date"
{
    Permissions = TableData 21 = rm;
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(BankReceipt; "Course Registration")
        {
            /* DataItemTableView = SORTING("Reg. Transacton ID", "Student No.", Programme, Semester, Stage)
                                ORDER(Ascending)
                                WHERE(Posted = FILTER(false),
                                      Reversed = FILTER(false),
                                      Semester = CONST("TRIM1 24"),
                                      "Registration Date" = FILTER(> 01-01-24)); *///TODO

            trigger OnAfterGetRecord()
            begin
                IF Cust.GET(BankReceipt."Student No.") THEN BEGIN //Added JKN to post receipts per programme
                                                                  /*IF Prog.GET(Cust."Global Dimension 2 Code") AND (Prog."Programme Level"=Prog."Programme Level"::Diploma) THEN
                                                                    CurrReport.SKIP;*/

                    CourseReg.RESET;
                    CourseReg.SETRANGE("Student No.", Cust."No.");
                    CourseReg.SETRANGE(Posted, FALSE);
                    CourseReg.SETRANGE(Reversed, FALSE);
                    CourseReg.SETRANGE(Semester, 'TRIM1 24');
                    IF CourseReg.FINDFIRST THEN BEGIN
                        IF CourseReg."Registration Date" > 20240101D THEN BEGIN
                            CourseReg."Registration Date" := 20240101D;
                            CourseReg.MODIFY;

                            StudentCharges.RESET;
                            StudentCharges.SETRANGE("Student No.", CourseReg."Student No.");
                            //StudentCharges.SETRANGE("Reg. Transaction ID",CourseReg."Reg. Transacton ID");
                            StudentCharges.SETRANGE(Semester, 'TRIM1 24');
                            StudentCharges.SETRANGE(Recognized, FALSE);
                            StudentCharges.SETRANGE(Posted, FALSE);
                            IF StudentCharges.FINDSET THEN BEGIN
                                REPEAT
                                    StudentCharges.Date := 20240101D;
                                    StudentCharges.MODIFY;
                                UNTIL StudentCharges.NEXT = 0;
                            END;
                        END;
                    END;
                END;

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        MESSAGE('Done');
    end;

    trigger OnPreReport()
    begin
        // IF NOT (USERID IN ['KCAU\NAVSERVICE']) THEN
        //  ERROR('Kindly note you are not allowed to run this report');
    end;

    var
        Cust: Record Customer;
        LineNo: Integer;
        BankRec: Record "Bank Integration Receipt";
        GLEntry: Record "G/L Entry";
        GenJnLine: Record "Gen. Journal Line";
        Receipt: Record Receipt;
        "********": Integer;
        AppReceipt: Record "Application Receipt";
        Receipts: Record "Application Receipt";
        ReceiptItems: Record "Receipt Items";
        AppRecs: Record "Application Receipt";
        "Total Amount": Decimal;
        Successful: Boolean;
        Successful2: Boolean;
        GenJnl: Record "Gen. Journal Line";
        Line: Integer;
        Charges: Record Charge;
        GenJnlPost: Record "Gen. Journal Line";
        //TODO GLPosting: Codeunit 12;
        AHeader: Record "Application Receipt";
        ALines: Record "Application Receipt Lines";
        GLInserted: Boolean;
        GLPosted: Boolean;
        NoSeries: Record 309;
        LastRecpt: Code[20];
        AppRec: Record "Application Form Header";
        ReceiptNo: Code[20];
        LastEntry: Integer;
        BankLedger: Record "Bank Account Ledger Entry";
        GrnLine: Record "Gen. Journal Line";
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        ErrDescText: Text[200];
        GeneralSetup: Record "General Set-Up";
        BankIntMngt: Codeunit "Bank Integration";
        ReceiptHeader: Record Receipts;
        "********App Receipt*********": Integer;
        Prog: Record Programme;
        AppFeeAmnt: Decimal;
        ChargeCode: Code[20];
        PaymentRefCode: Code[20];
        PaymentRefCodeDate: Date;
        ChargeAmt: Decimal;
        DimensionValueRec: Record "Dimension Value";
        ExcessAmt: Decimal;
        GenSetup: Record "General Set-Up";
        NoSeriesMgt: Codeunit "No. Series";
        AppReceiptLine: Record "Application Receipt Lines";
        RecePhoneNo: Text[100];
        CourseReg: Record "Course Registration";
        StudentCharges: Record "Student Charges";
}

