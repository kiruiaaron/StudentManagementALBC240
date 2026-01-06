

report 51523183 "Post Mpesa Application Receipt"
{
    Permissions = TableData 21 = rm;
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(MpesaRecord; MPESA)
        {
            /*  DataItemTableView = SORTING(TransDate)
                                 ORDER(Descending)
                                 WHERE(Posted = FILTER(false),
                                       Select = FILTER(false),
                                       Scheduled = FILTER(false),
                                       StudentNo = FILTER(A)); *///TODO
            RequestFilterFields = TransID;

            trigger OnAfterGetRecord()
            begin
                GeneralSetup.GET;

                SETFILTER(MpesaRecord.TransDate, FORMAT(GeneralSetup."Allow Posting From") + '..' + FORMAT(GeneralSetup."Allow Posting To"));

                Receipt.RESET;
                Receipt.SETRANGE(Posted, TRUE);
                Receipt.SETRANGE("Student No.", COPYSTR(MpesaRecord.StudentNo, 1, 20));
                Receipt.SETRANGE("Bank Slip/Cheque No", MpesaRecord.TransID);
                IF Receipt.FIND('-') THEN BEGIN
                    ErrDescText := '';
                    ErrDescText := 'The receipt ' + FORMAT(Receipt."Receipt No.") + ' with Reference' + FORMAT(MpesaRecord.TransID) + ' already exists';
                    FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);

                    MpesaRecord.Posted := TRUE;
                    MpesaRecord.PostedDate := Receipt.Date;
                    MpesaRecord.PostedBy := Receipt."User ID";
                    MpesaRecord.MODIFY;

                    CurrReport.SKIP;
                END;

                /*    {IF Cust.GET(MpesaRecord.StudentNo) AND (Cust."Customer Type"=Cust."Customer Type"::Student) AND (Cust.Blocked=Cust.Blocked::" ")THEN BEGIN
                    PostBilling(MpesaRecord);
                    PostMpesaFn(MpesaRecord);
                    END ELSE BEGIN
                    ErrDescText:='';
                    ErrDescText:='The Student No '+MpesaRecord.StudentNo+' does not exists or it is blocked';
                    FnMpesaErrors(MpesaRecord.TransID,MpesaRecord.StudentNo,ErrDescText);
                    END;}/// Not Required for posting application receipts JKN 7th June 2020
                */
                IF AppRec.GET(PADSTR(MpesaRecord.StudentNo, 20)) THEN BEGIN
                    IF AppRec."Receipt Slip No." = '' THEN BEGIN
                        IF AppRec."First Choice Course" = '' THEN BEGIN
                            ErrDescText := '';
                            ErrDescText := 'First choice Course cannot  be empty' + FORMAT(AppRec."Student No");
                            FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);
                            CurrReport.SKIP;
                        END ELSE
                            //CreateApplicationReceipt(MpesaRecord.StudentNo)
                            ErrDescText := '';
                        ErrDescText := 'Cannot post this record' + FORMAT(AppRec."Student No");
                        FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);
                    END
                    ELSE BEGIN

                        IF AHeader.GET(AppRec."Receipt Slip No.") AND (AHeader.Posted) THEN BEGIN
                            MpesaRecord.Posted := TRUE;
                            MpesaRecord.PostedDate := AHeader."Receipt Date";
                            MpesaRecord.PostedBy := USERID;
                            MpesaRecord.MODIFY;
                        END ELSE BEGIN
                            ErrDescText := '';
                            ErrDescText := 'The Application No ' + MpesaRecord.StudentNo + ' Can not be Posted, kindly check on it Manually';
                            FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);
                        END;
                        //
                    END;
                END; //Commented for Posting Application Receipts || Pending Testing

                // JKN Debug // Wait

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

    trigger OnPreReport()
    begin
        IF NOT (USERID IN ['KCAU\NAVSERVICE']) THEN
            ERROR('Kindly note you are not allowed to run this report');
    end;

    var
        Cust: Record Customer;
        LineNo: Integer;
        MpesaRec: Record MPESA;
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
        //TODO  GLPosting:  Codeunit 12;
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
        DimensionValueRec: Record "Dimension Value";
        ExcessAmt: Decimal;
        AppReceiptLine: Record "Application Receipt Lines";
        NoSeriesMgt: Codeunit "No. Series";
        GenSetup: Record "General Set-Up";
        Prog: Record Programme;
        AppFeeAmnt: Decimal;
        ChargeCode: Code[20];
        PaymentRefCode: Code[20];
        PaymentRefCodeDate: Date;
        ChargeAmt: Decimal;

    local procedure "*******PostApplicationReceipt*********"()
    begin
    end;

    procedure CreateApplicationReceipt(var AppCode: Code[30])
    begin
        //JK - 24th May 2020 -  DISCUSS HOW TO POST EXTRA AMOUNTS WHEN APP IS MORE THAN SET APP CHARGE AMOUNT

        AppFeeAmnt := 0;
        ChargeCode := '';
        PaymentRefCode := '';
        PaymentRefCodeDate := 0D;

        IF AppRec.GET(AppCode) THEN BEGIN
            //AppRec.TESTFIELD("First Choice Course");

            Prog.GET(AppRec."First Choice Course");

            DimensionValueRec.RESET;
            DimensionValueRec.SETRANGE(Code, AppRec.Campus);
            IF DimensionValueRec.FINDFIRST THEN BEGIN
                IF DimensionValueRec.Blocked THEN BEGIN
                    AppRec.Campus := 'MAIN';
                    AppRec.MODIFY;
                END;

            END;



            Charges.RESET;
            Charges.SETRANGE("Programme Level", Prog."Programme Level");
            Charges.SETRANGE("Charge Type", Charges."Charge Type"::"Application Fee");
            IF Charges.FIND('-') THEN BEGIN
                ChargeCode := Charges.Code;
                ChargeAmt := Charges.Amount;

            END ELSE BEGIN
                ErrDescText := '';
                ErrDescText := 'Charge Code  cannot  be empty for %1' + FORMAT(Prog.Code);
                FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);

            END;


            MpesaRec.RESET;
            MpesaRec.SETRANGE(Posted, FALSE);
            MpesaRec.SETRANGE(StudentNo, AppCode);
            IF MpesaRec.FIND('-') THEN BEGIN
                PaymentRefCode := MpesaRec.TransID;
                PaymentRefCodeDate := MpesaRec.TransDate;
                AppFeeAmnt := MpesaRec.TransAmount;
            END;

            IF AppFeeAmnt = 0 THEN BEGIN
                ErrDescText := '';
                ErrDescText := 'Application Fee Amount Cannot be 0 for Programme ' + FORMAT(AppRec."First Choice Course");
                FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);
                //ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");
            END;
            //charges amount less than the required
            IF AppFeeAmnt < ChargeAmt THEN BEGIN
                ErrDescText := '';
                ErrDescText := 'Application Fee Amount Cannot be less than the required Amount %1 ' + FORMAT(ChargeAmt);
                FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);
                //ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");
                EXIT;
            END;
            ExcessAmt := 0;
            //check if amount is more than the required
            IF AppFeeAmnt > ChargeAmt THEN BEGIN
                ExcessAmt := 0;//AppFeeAmnt-ChargeAmt;
                               //CreateOverpaymentReceipt(AppCode);
            END;

            GenSetup.GET();
            AppReceipt.INIT;
            AppReceipt."Receipt No." := NoSeriesMgt.GetNextNo(GenSetup."Application Receipt Nos", TODAY, TRUE);
            // AppReceipt.Application:=AppCode;
            AppReceipt.VALIDATE(Application, AppCode);
            AppReceipt."Campus Code" := AppRec.Campus;
            AppReceipt."Department Code" := Prog."Exam Department";
            AppReceipt.Campus := AppRec.Campus;
            AppReceipt.Programme := AppRec."First Choice Course";
            AppReceipt."Journal Template Name" := GenSetup."Receipt Journal Template Name";
            AppReceipt."Jounal Batch Name" := GenSetup."Receipt Jounal Batch Name";
            AppReceipt."Receipt Date" := TODAY;
            AppReceipt."Payment Document No." := PaymentRefCode;
            AppReceipt."Payment Document Date" := PaymentRefCodeDate;

            AppReceipt.Status := AppReceipt.Status::New;
            AppReceipt."Bank Code" := '5';
            AppReceipt."Payment Mode" := AppReceipt."Payment Mode"::Mpesa;
            IF NOT AppReceipt.GET(AppReceipt."Receipt No.") THEN
                AppReceipt.INSERT(TRUE)
            ELSE
                AppReceipt.MODIFY(TRUE);

            AppReceiptLine.INIT;
            AppReceiptLine."No." := AppReceipt."Receipt No.";
            AppReceiptLine.Application := AppReceipt.Application;
            AppReceiptLine."Charge ID" := ChargeCode;
            AppReceiptLine."Line No" := 1000;
            IF ExcessAmt = 0 THEN
                AppReceiptLine.Amount := AppFeeAmnt
            ELSE
                AppReceiptLine.Amount := AppFeeAmnt - ExcessAmt;

            AppReceiptLine."Journal Template Name" := GenSetup."Receipt Journal Template Name";
            AppReceiptLine."Jounal Batch Name" := GenSetup."Receipt Jounal Batch Name";
            AppReceiptLine.Apply := TRUE;
            IF NOT AppReceiptLine.GET(AppReceipt."Receipt No.", AppReceiptLine."Charge ID", AppReceiptLine."Line No", AppReceipt.Application) THEN //No.,Charge ID,Line No,Application
                AppReceiptLine.INSERT(TRUE)
            ELSE
                AppReceiptLine.MODIFY(TRUE);

            //Post Receipt
            DeleteJournalLines;
            CreateGLEntries(AppReceipt, AppReceipt."Receipt No.");

        END;
    end;

    procedure CreateGLEntries(var AppReceiptRec: Record "Application Receipt"; var ReceiptNo1: Code[20])
    begin
        WITH AppReceiptRec DO BEGIN
            Line := Line + 1000;
            /*AHeader.RESET;
            AHeader.SETRANGE(AHeader."Receipt No.",ReceiptNo);
            AHeader.SETRANGE(AHeader.Posted,FALSE);*/
            IF AHeader.GET(ReceiptNo1) AND (NOT AHeader.Posted) THEN BEGIN
                ALines.RESET;
                ALines.SETRANGE(ALines."No.", "Receipt No.");
                ALines.SETRANGE(ALines.Apply, TRUE);
                ALines.SETRANGE(ALines.Posted, FALSE);
                IF ALines.FIND('-') THEN BEGIN
                    REPEAT
                        IF Line <> 0 THEN BEGIN
                            GenJnl."Journal Template Name" := AHeader."Journal Template Name";
                            GenJnl.VALIDATE(GenJnl."Journal Template Name");
                            GenJnl."Journal Batch Name" := AHeader."Jounal Batch Name";
                            GenJnl.VALIDATE(GenJnl."Journal Batch Name");
                            GenJnl."Line No." := Line;
                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                            Charges.RESET;
                            IF Charges.GET(ALines."Charge ID") THEN BEGIN
                                GenJnl."Account No." := Charges."G/L Account";
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.Amount := 0;
                                GenJnl.Amount := ABS(ALines.Amount);
                                GenJnl.Amount := -GenJnl.Amount;
                                GenJnl.VALIDATE(GenJnl.Amount);
                            END ELSE BEGIN
                                ErrDescText := '';
                                ErrDescText := 'The Charge %1 does not have a G/L Account code ' + FORMAT(Charges.Code);
                                FnMpesaErrors(MpesaRecord.TransID, MpesaRecord.StudentNo, ErrDescText);
                                //ERROR('The Charge %1 does not have a G/L Account code',Charges.Code);
                            END;

                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"Bank Account";
                            GenJnl."Bal. Account No." := AHeader."Bank Code";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            GenJnl."Posting Date" := TODAY;
                            GenJnl."Document No." := "Receipt No.";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl.Description := Charges.Description + ' - ' + AHeader.Application;
                            GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."External Document No." := AHeader."Payment Document No.";
                            GenJnl."Document Date" := AHeader."Payment Document Date";
                            //TODO  GenJnl."Payment Mode" := AHeader."Payment Mode";
                            GenJnl."Shortcut Dimension 1 Code" := AHeader."Campus Code";
                            //TODO  GenJnl."Department Code":=AHeader."Department Code";
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            //TODO GenJnl.VALIDATE(GenJnl."Department Code");
                            GenJnl.INSERT();
                            IF GenJnl.INSERT THEN
                                GLInserted := TRUE
                            ELSE
                                GLInserted := FALSE;
                            Line := Line + 1000;
                        END;
                    UNTIL ALines.NEXT = 0;
                END;
            END;

            PostJournalLines(AppReceiptRec);
            COMMIT;
        END;

    end;

    procedure CreateReceipt(var ReceiptNo: Code[20])
    begin
        Successful := FALSE;
        //CREATE RECEIPT HEADER
        AHeader.RESET;
        AHeader.SETRANGE(AHeader."Receipt No.", ReceiptNo);
        //rono-15/07/09
        IF AHeader.FIND('-') THEN BEGIN
            AHeader.CALCFIELDS(AHeader."Total Charges");
            Receipt.INIT;
            Receipt."Receipt No." := ReceiptNo; //changed from taking table no series
                                                //Receipt.VALIDATE(Receipt."Receipt No.");
            Receipt."Student No." := AHeader.Application;
            Receipt."Student Name" := AHeader."Applicant Name";
            Receipt.Date := TODAY;
            Receipt."Payment Mode" := AHeader."Payment Mode";
            Receipt.Amount := AHeader."Total Charges";
            Receipt."Transaction Date" := AHeader."Receipt Date";
            Receipt."Bank Slip/Cheque No" := AHeader."Payment Document No.";
            Receipt."Transaction Time" := TIME;
            Receipt."User ID" := USERID;
            Receipt."Campus Code" := AHeader.Campus;
            Receipt."Bank Code" := AHeader."Bank Code";//rono -24/07/09
                                                       // := Programme;
            Receipt."Bank Slip Date" := AHeader."Payment Document Date";
            //Receipt."Bank Code 2":= AHeader."Bank Code";
            Receipt.Posted := TRUE;
            Receipt.INSERT;

            IF Receipt.INSERT THEN
                Successful := TRUE
            ELSE
                Successful := FALSE;
        END;
        //END CREATE R.HEADER

        //CREATE RECEIPT LINES
        ALines.RESET;
        ALines.SETRANGE(ALines."No.", ReceiptNo);
        ALines.SETRANGE(ALines.Apply, TRUE);
        ALines.SETRANGE(ALines.Posted, FALSE);
        IF ALines.FIND('-') THEN BEGIN
            REPEAT
                ReceiptItems.INIT;
                //ReceiptItems."Receipt No" := Receipt."Receipt No.";
                ReceiptItems."Receipt No" := AHeader."Receipt No.";
                ReceiptItems."Transaction ID" := ALines.Application;
                ReceiptItems.Code := ALines."Charge ID";
                ReceiptItems."Reg. No" := ALines.Application;
                ReceiptItems."Student No." := ALines.Application;
                ReceiptItems.Description := ALines.Description;
                ReceiptItems.Amount := ALines.Amount;
                ReceiptItems.Programme := AHeader.Programme;
                ReceiptItems.Balance := 0;
                ReceiptItems.Campus := AHeader.Campus;
                IF ReceiptItems.INSERT THEN
                    Successful2 := TRUE
                ELSE
                    Successful2 := FALSE;

            UNTIL ALines.NEXT = 0;
        END;
        COMMIT;
    end;

    procedure DeleteJournalLines()
    var
        GenSetup: Record "General Set-Up";
    begin
        GenSetup.GET();

        GenJnl.RESET;
        GenJnl.SETRANGE(GenJnl."Journal Template Name", GenSetup."Receipt Journal Template Name");
        GenJnl.SETRANGE(GenJnl."Journal Batch Name", GenSetup."Receipt Jounal Batch Name");
        IF GenJnl.FIND('-') THEN
            GenJnl.DELETEALL;
    end;

    procedure PostJournalLines(var AppReceiptRec: Record "Application Receipt"): Boolean
    begin
        WITH AppReceiptRec DO BEGIN
            BankLedger.RESET;
            IF BankLedger.FINDLAST() THEN
                LastEntry := BankLedger."Entry No.";
            //Replication
            TableNo := 81;
            //TODO Custom_Log.Insert_Rec(TableNo,FORMAT(AHeader."Journal Template Name")+''+FORMAT(AHeader."Jounal Batch Name")+''+FORMAT(LineNo),'INS');

            GenJnlPost.RESET;
            GenJnlPost.SETRANGE(GenJnlPost."Journal Template Name", AHeader."Journal Template Name");
            GenJnlPost.SETRANGE(GenJnlPost."Journal Batch Name", AHeader."Jounal Batch Name");
            IF GenJnlPost.FIND('-') THEN BEGIN
                CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch", GenJnl);
                //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnlPost);
                UpdateApplicationForm(AppReceiptRec); //Update after posting receipts
            END;

            CALCFIELDS("Exist in GL");
            IF "Exist in GL" > 0 THEN BEGIN
                CreateReceipt("Receipt No.");
                UpdateRecords(AppReceiptRec);
                GenJnlPost.DELETEALL;
            END;
        END;
    end;

    procedure UpdateRecords(var AppReceptRec: Record "Application Receipt")
    var
        Application: Record "Application Receipt";
    begin
        WITH AppReceptRec DO BEGIN
            ALines.RESET;
            ALines.SETRANGE(ALines.Application, Application);
            ALines.SETRANGE(ALines.Apply, TRUE);
            IF ALines.FIND('-') THEN BEGIN
                REPEAT
                    ALines.Posted := TRUE;
                    ALines.MODIFY;
                UNTIL ALines.NEXT = 0;
            END;

            //AHeader."Receipt No." := Receipt."Receipt No.";
            AHeader."Receipt Date" := TODAY;
            AHeader.Status := AHeader.Status::Posted;
            AHeader.Posted := TRUE;
            AHeader."Posted By" := USERID;
            AHeader.MODIFY;
            //EXIT(TRUE);

        END;
    end;

    procedure UpdateApplicationForm(var AppReceiptRec: Record "Application Receipt")
    begin
        WITH AppReceiptRec DO BEGIN
            IF AppRec.GET(Application) THEN BEGIN
                AppRec."Receipt Slip No." := "Receipt No.";
                AppRec.Status := AppRec.Status::"Department Approved";
                AppRec.MODIFY;
            END;
        END;
    end;

    local procedure "************Log Errors***********"()
    begin
    end;

    local procedure FnMpesaErrors(var MpesaRefNo: Text[30]; var StudentNo: Code[30]; var ErrorText: Text[200])
    var
        MpesaErrLog: Record 51523300;
    begin
        MpesaErrLog.INIT;
        MpesaErrLog."Mpesa Ref No." := MpesaRefNo;
        MpesaErrLog."Student No." := StudentNo;
        MpesaErrLog."Error Description" := ErrorText;
        MpesaErrLog.Date := TODAY;
        IF NOT MpesaErrLog.GET(MpesaErrLog."Mpesa Ref No.", MpesaErrLog."Student No.") THEN
            MpesaErrLog.INSERT
    end;

    local procedure CreateOverpaymentReceipt(VarAppCode: Code[20])
    begin

        GenSetup.GET();
        AppReceipt.INIT;
        AppReceipt."Receipt No." := NoSeriesMgt.GetNextNo(GenSetup."Application Receipt Nos", TODAY, TRUE);
        // AppReceipt.Application:=AppCode;
        AppReceipt.VALIDATE(Application, VarAppCode);
        AppReceipt."Campus Code" := AppRec.Campus;
        AppReceipt."Department Code" := Prog."Exam Department";
        AppReceipt.Campus := AppRec.Campus;
        AppReceipt.Programme := AppRec."First Choice Course";
        AppReceipt."Journal Template Name" := GenSetup."Receipt Journal Template Name";
        AppReceipt."Jounal Batch Name" := GenSetup."Receipt Jounal Batch Name";
        AppReceipt."Receipt Date" := TODAY;
        AppReceipt."Payment Document No." := PaymentRefCode;
        AppReceipt."Payment Document Date" := PaymentRefCodeDate;

        AppReceipt.Status := AppReceipt.Status::New;
        AppReceipt."Bank Code" := '5';
        AppReceipt."Payment Mode" := AppReceipt."Payment Mode"::Mpesa;
        IF NOT AppReceipt.GET(AppReceipt."Receipt No.") THEN
            AppReceipt.INSERT(TRUE)
        ELSE
            AppReceipt.MODIFY(TRUE);

        AppReceiptLine.INIT;
        AppReceiptLine."No." := AppReceipt."Receipt No.";
        AppReceiptLine.Application := AppReceipt.Application;
        AppReceiptLine."Charge ID" := ChargeCode;
        AppReceiptLine."Line No" := 1000;
        AppReceiptLine.Amount := ExcessAmt;
        AppReceiptLine."Journal Template Name" := GenSetup."Receipt Journal Template Name";
        AppReceiptLine."Jounal Batch Name" := GenSetup."Receipt Jounal Batch Name";
        AppReceiptLine.Apply := TRUE;
        IF NOT AppReceiptLine.GET(AppReceipt."Receipt No.", AppReceiptLine."Charge ID", AppReceiptLine."Line No", AppReceipt.Application) THEN //No.,Charge ID,Line No,Application
            AppReceiptLine.INSERT(TRUE)
        ELSE
            AppReceiptLine.MODIFY(TRUE);

        //Post Receipt
        DeleteJournalLines;
        CreateOverPaymentGLEntries(AppReceipt, AppReceipt."Receipt No.");
    end;

    procedure CreateOverPaymentGLEntries(var AppReceiptRec: Record "Application Receipt"; var ReceiptNo1: Code[20])
    begin
        WITH AppReceiptRec DO BEGIN
            Line := Line + 1000;
            /*AHeader.RESET;
            AHeader.SETRANGE(AHeader."Receipt No.",ReceiptNo);
            AHeader.SETRANGE(AHeader.Posted,FALSE);*/
            IF AHeader.GET(ReceiptNo1) AND (NOT AHeader.Posted) THEN BEGIN
                ALines.RESET;
                ALines.SETRANGE(ALines."No.", "Receipt No.");
                ALines.SETRANGE(ALines.Apply, TRUE);
                ALines.SETRANGE(ALines.Posted, FALSE);
                IF ALines.FIND('-') THEN BEGIN
                    REPEAT
                        IF Line <> 0 THEN BEGIN
                            GenJnl."Journal Template Name" := AHeader."Journal Template Name";
                            GenJnl.VALIDATE(GenJnl."Journal Template Name");
                            GenJnl."Journal Batch Name" := AHeader."Jounal Batch Name";
                            GenJnl.VALIDATE(GenJnl."Journal Batch Name");
                            GenJnl."Line No." := Line;
                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                            Charges.RESET;
                            //IF Charges.GET(ALines."Charge ID") THEN BEGIN;
                            GeneralSetup.TESTFIELD("Over Payment Account");
                            GenJnl."Account No." := GeneralSetup."Over Payment Account";//  Charges."G/L Account";
                            GenJnl.VALIDATE(GenJnl."Account No.");

                            GenJnl.Amount := ABS(ALines.Amount);
                            GenJnl.Amount := -GenJnl.Amount;
                            GenJnl.VALIDATE(GenJnl.Amount);
                            /*
                           END ELSE BEGIN
                             ErrDescText:='';
                             ErrDescText:='The Charge %1 does not have a G/L Account code '+FORMAT(Charges.Code);
                             FnMpesaErrors(MpesaRecord.TransID,MpesaRecord.StudentNo,ErrDescText);
                             //ERROR('The Charge %1 does not have a G/L Account code',Charges.Code);
                           END;
                           */

                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"Bank Account";
                            GenJnl."Bal. Account No." := AHeader."Bank Code";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            GenJnl."Posting Date" := TODAY;
                            GenJnl."Document No." := "Receipt No.";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl.Description := COPYSTR((Charges.Description + ' - ' + AHeader.Application + '-' + 'Overpayment'), 1, 50);
                            GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."External Document No." := AHeader."Payment Document No.";
                            GenJnl."Document Date" := AHeader."Payment Document Date";
                            //TODO GenJnl."Payment Mode" := AHeader."Payment Mode";
                            GenJnl."Shortcut Dimension 1 Code" := AHeader."Campus Code";
                            //TODO GenJnl."Department Code":=AHeader."Department Code";
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            //TODO GenJnl.VALIDATE(GenJnl."Department Code");
                            GenJnl.INSERT();
                            IF GenJnl.INSERT THEN
                                GLInserted := TRUE
                            ELSE
                                GLInserted := FALSE;
                            Line := Line + 1000;
                        END;
                    UNTIL ALines.NEXT = 0;
                END;
            END;

            PostJournalLines(AppReceiptRec);
            COMMIT;
        END;

    end;
}

