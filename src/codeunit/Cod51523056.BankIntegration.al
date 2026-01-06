codeunit 51523056 "Bank Integration"
{

    trigger OnRun()
    begin
    end;

    var
        H2HPayment: Record "Bank Integration Payment";
        H2HPayment2: Record "Bank Integration Payment";
        BankIntegrationSetup: Record "Bank Integration Setup";
        PaymentHeader: Record "Payments Header";
        PaymentLine: Record "Payment Line";
        //todo XmlPortLocal: XMLport "51523024";
        //TODO XmlPortTT: XMLport "51523025";
        //TOOD XmlPortMobileMoney: XMLport "51523026";
        VarOutputStream: OutStream;
        VarXmlFile: File;
        FileName: Text;
        FileErrorTxt: Label 'A payment file already exist, please contact the ICT Team to resolve the issue before you can proceed';
        ConfirmText: Label 'Are you sure you want to send the payment entries to Straight2Bank';
        FileSuccesTxt: Label 'Payment File Uploaded to Straight2Bank Servers Successfully';
        TerminationTxt: Label 'The action has been terminated!';
        BankAccount: Record "Bank Account";
        Bank: Record "Bank Account";
        Vend: Record Vendor;
        VendBankAcc: Record "Vendor Bank Account";
        Cust: Record Customer;
        CustBankAcc: Record "Customer Bank Account";
        SwiftCode: Code[20];
        BankAccountNo: Code[20];
        BranchCode: Code[20];
        BankCode: Code[10];
        BeneBankCode: Code[10];
        DebitBranchCode: Code[20];
        PaymentType: Text;
        TransactionTypeCode: Text;
        BeneName: Text[100];
        Address1: Text;
        Address2: Text;
        Address3: Text;
        ErrDescText: Text[200];
        GenLedgerSetup: Record "General Ledger Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        AppRec: Record "Application Form Header";
        AHeader: Record "Application Receipt";
        ALines: Record "Application Receipt Lines";
        BankRec: Record "Bank Integration Receipt";
        ExcessAmt: Decimal;
        GenSetup: Record "General Set-Up";
        AppReceiptLine: Record "Application Receipt Lines";
        AppReceipt: Record "Application Receipt";
        DealRate: Code[10];

    procedure FnSendPaymentToBank(var BatchRefNo: Code[20];var DebitType: Code[10])
    begin
        H2HPayment.RESET;
        H2HPayment.SETRANGE(BatchNo,BatchRefNo);
        H2HPayment.SETRANGE("Sent to Host2Host", FALSE);
        IF H2HPayment.FINDSET THEN BEGIN
        
        IF PaymentHeader.GET(H2HPayment."PV No.") THEN
          IF BankIntegrationSetup.GET(PaymentHeader."Paying Bank Account") THEN
            BankIntegrationSetup.TESTFIELD(FilePath);
        
        //FileName := BankIntegrationSetup.FilePath + 'Live_' + FORMAT(TODAY, 0, '<Day><Month Text><Year>') + '-' + FORMAT(TIME, 0, '<Hours24,2><Filler Character,0><Minutes,2><Seconds,2>') + '.csv';
        FileName:=(BankIntegrationSetup.FilePath + BankIntegrationSetup."Template Code"+ '_'+BankIntegrationSetup."GCIF_Corporate ID"+'_'+BankIntegrationSetup."CIF No."+'_'+DebitType+'_'+FORMAT(TODAY, 0, '<Day,2><Month,2><Year4>')+'_'+BankIntegrationSetup."Corporate Initials"+'_'+BatchRefNo)+ '.csv';
        
          IF EXISTS(FileName) THEN
            ERROR(FileErrorTxt);
        
              //IF PaymentHeader."Bank Payment Type"=PaymentHeader."Bank Payment Type"::"EFT" THEN BEGIN
                VarXmlFile.CREATE(FileName);
                VarXmlFile.CREATEOUTSTREAM(VarOutputStream);
              //TODO  XMLPORT.EXPORT(XMLPORT::H2HPayment_Local, VarOutputStream, H2HPayment);
                VarXmlFile.CLOSE;
                /*END ELSE IF PaymentHeader."Bank Payment Type"=PaymentHeader."Bank Payment Type"::TT THEN BEGIN
                VarXmlFile.CREATE(FileName);
                VarXmlFile.CREATEOUTSTREAM(VarOutputStream);
                XMLPORT.EXPORT(XMLPORT::H2HPayment_TT, VarOutputStream, H2HPayment);
                VarXmlFile.CLOSE;
                END ELSE IF PaymentHeader."Bank Payment Type"=PaymentHeader."Bank Payment Type"::"Mobile Money" THEN BEGIN
                VarXmlFile.CREATE(FileName);
                VarXmlFile.CREATEOUTSTREAM(VarOutputStream);
                XMLPORT.EXPORT(XMLPORT::"H2HPayment_Mobile Money", VarOutputStream, H2HPayment);
                VarXmlFile.CLOSE;
              END;*/
        
              H2HPayment2.RESET;
              H2HPayment2.SETRANGE(BatchNo,BatchRefNo);
              H2HPayment2.SETRANGE("Sent to Host2Host", FALSE);
              IF H2HPayment2.FIND('-') THEN BEGIN
                 REPEAT
                 H2HPayment2."Sent to Host2Host" := TRUE;
                 H2HPayment2.MODIFY;
        
                  IF PaymentHeader.GET(H2HPayment2."PV No.") THEN BEGIN
                  PaymentHeader."Sent to Bank":=TRUE;
                  PaymentHeader.MODIFY;
                  END;
        
                 UNTIL H2HPayment2.NEXT = 0;
        
              MESSAGE(FileSuccesTxt);
              END;
        
        END;

    end;

    procedure FnTransferPaymenttoH2H(var PaymentHeader: Record "Payments Header";var BatchRef: Code[10])
    var
        LineNo: Integer;
    begin
        WITH PaymentHeader DO BEGIN
        TransactionTypeCode:='';
        PaymentType:='';

        //LineNo:=LineNo+100;
        H2HPayment.INIT;
        H2HPayment.BatchNo:=BatchRef;
        H2HPayment."PV No.":=PaymentHeader."No.";


        IF BankAccount.GET(PaymentHeader."Paying Bank Account") THEN BEGIN
      //TODO  H2HPayment."Transaction Type Code":=FORMAT(BankAccount."Payment Type");
        BankAccount.TESTFIELD("Bank Account No.");
        H2HPayment."Debit Account No.":=BankAccount."Bank Account No.";
        BranchCode:=BankAccount."Bank Branch No.";
        BankCode:=BankAccount."Bank Clearing Code";
        END;

        H2HPayment."Value Date":=0D;
        H2HPayment."Branch Code":=DebitBranchCode;

        //PaymentHeader.CALCFIELDS(PaymentHeader."Total Net Amount");
        IF PaymentHeader."Currency Code" = '' THEN
        H2HPayment."Transaction Currency":='KES'
        ELSE
        H2HPayment."Transaction Currency":=PaymentHeader."Currency Code";

            PaymentLine.RESET;
            PaymentLine.SETRANGE(PaymentLine.No,PaymentHeader."No.");
            IF PaymentLine.FIND('-') THEN
            REPEAT
              SwiftCode:='';
              BankAccountNo:='';
              BeneBankCode :='';
              BranchCode:='';
              BeneName:='';
              Address1:='';
              Address2:='';
              PaymentType:='';
              TransactionTypeCode:='';

              IF "Bank Payment Type" IN ["Bank Payment Type"::EFT,"Bank Payment Type"::RTGS] THEN BEGIN
                TransactionTypeCode:='LBT';
                PaymentType:=FORMAT("Bank Payment Type");
              END ELSE IF "Bank Payment Type" IN ["Bank Payment Type"::"Mobile Money"] THEN BEGIN
              TransactionTypeCode:='MW';
                PaymentType:='';
              END ELSE IF "Bank Payment Type" IN ["Bank Payment Type"::TT] THEN BEGIN
              TransactionTypeCode:='TT';
                PaymentType:='';
              END;

              IF PaymentLine."Account Type" = PaymentLine."Account Type"::Vendor THEN BEGIN
                IF Vend.GET(PaymentLine."Account No.") THEN BEGIN

                VendBankAcc.RESET;
                VendBankAcc.SETRANGE("Vendor No.", Vend."No.");
                VendBankAcc.SETRANGE(Code,Vend."Preferred Bank Account Code");
                //VendBankAcc.SETRANGE("Currency Code",H2HPayment."Transaction Currency");
                IF VendBankAcc.FIND('-') THEN BEGIN
                  SwiftCode:=VendBankAcc."SWIFT Code";
                  BeneBankCode:=VendBankAcc."Bank Clearing Code";
                  BankAccountNo:=VendBankAcc."Bank Account No.";
                  BranchCode:=VendBankAcc."Bank Branch No.";
                  BeneName:=VendBankAcc.Name;
                  Address1:=VendBankAcc.Address;
                  Address2:=VendBankAcc."Address 2";
                END;
                END;
              END;

              IF PaymentLine."Account Type" = PaymentLine."Account Type"::Customer THEN BEGIN
                Cust.GET(PaymentLine."Account No.");

                CustBankAcc.RESET;
                CustBankAcc.SETRANGE("Customer No.", Cust."No.");
                CustBankAcc.SETRANGE("Currency Code",H2HPayment."Transaction Currency");
                IF CustBankAcc.FIND('-') THEN BEGIN
                  SwiftCode:=CustBankAcc."SWIFT Code";
                  BeneBankCode:=CustBankAcc."Bank Clearing Code";
                  BankAccountNo:=CustBankAcc."Bank Account No.";
                  BranchCode:=CustBankAcc."Bank Branch No.";
                  BeneName:=CustBankAcc.Name;
                  Address1:=CustBankAcc.Address;
                  Address2:=CustBankAcc."Address 2";
                END;
              END;

              IF PaymentLine."Account Type" = PaymentLine."Account Type"::"Bank Account" THEN BEGIN
                Bank.GET(PaymentLine."Account No.");

                Bank.RESET;
                Bank.SETRANGE("No.",PaymentLine."Account No.");
                Bank.SETRANGE("Currency Code",H2HPayment."Transaction Currency");
                IF Bank.FIND('-') THEN BEGIN
                  SwiftCode:=Bank."SWIFT Code";
                  BeneBankCode:=Bank."Bank Clearing Code";
                  BankAccountNo:=Bank."Bank Account No.";
                  BranchCode:=Bank."Bank Branch No.";
                  BeneName:=Bank.Name;
                  Address1:=Bank.Address;
                  Address2:=Bank."Address 2";
                END;
              END;

        //MESSAGE('Beneficiary Code =%1, Bank Code =%2',BeneBankCode,BankCode);
            IF BeneBankCode = BankCode THEN BEGIN
              TransactionTypeCode:='BT';
              PaymentType:='IFT';
            END;

              IF TransactionTypeCode = 'MW' THEN
              BankAccountNo:=PaymentHeader."Paying Mobile Phone No.";

                H2HPayment."Transaction Type Code":=TransactionTypeCode;
                H2HPayment."Payment Amount":=PaymentLine."Net Amount";
                IF TransactionTypeCode = 'TT' THEN BEGIN
                  H2HPayment."Beneficiary Bank Code_Swift":=SwiftCode;
                  H2HPayment."Purpose Code":='INV';
                  DealRate:=FORMAT(PaymentHeader."Deal Rate");
                END ELSE BEGIN
                  H2HPayment."Beneficiary Bank Code_Swift":=BeneBankCode;
                  DealRate:='';
                END;

                IF TransactionTypeCode ='LBT' THEN
                  IF H2HPayment."Payment Amount" > 999999.0 THEN
                  PaymentType:='RTGS';

                IF TransactionTypeCode = 'MW' THEN
                H2HPayment."Service Provider":='M-PESA';

                H2HPayment."Benefeciary Account No.":=BankAccountNo;
                H2HPayment."Branch Code":= BranchCode;
                H2HPayment."Beneficiary Name":=BeneName;
                H2HPayment."Beneficiay Addr. Line 1":=Address1;
                H2HPayment."Beneficiay Addr. Line 2":=Address2;
                H2HPayment."Beneficiay Addr. Line 3":=Address3;

                H2HPayment."Purpose of Payment":=PADSTR(PaymentHeader."Payment Narration",70);
                H2HPayment."Customer Reference No":=PaymentHeader."No.";
                H2HPayment."Charge Type":=FORMAT(PaymentHeader."Charge Type"); //FORMAT("Charge Type");
                H2HPayment."Charge Account No":='';
                H2HPayment."Payment Type":=PaymentType;
                H2HPayment."Deal Rate":=DealRate;
                H2HPayment."Deal Reference No":=PaymentHeader."Deal Reference No";
                //H2HPayment."Deal Date":=;
                H2HPayment."Mobile Wallet":='';
                H2HPayment."Line No.":=PaymentLine."Line No.";
                H2HPayment."Bene Mobile No":=PaymentHeader."Paying Mobile Phone No.";
                IF NOT H2HPayment.GET(H2HPayment."PV No.",BatchRef,LineNo) THEN
                H2HPayment.INSERT;

            UNTIL PaymentLine.NEXT = 0;

        //FnSendPaymentToBank(BatchRef);
        END;
    end;

    local procedure FnPostVendPayment()
    begin
    end;

    procedure PostBankIntReceiptTrans(var BankIntReceipt: Record "Bank Integration Receipt";var BankCode: Code[10])
    var
        Receipt: Record Receipt;
        ReceiptHeader: Record Receipts;
        BankRecCode: Code[10];
    begin
        WITH BankIntReceipt DO BEGIN
        GenLedgerSetup.GET;

        SETFILTER(BankIntReceipt.PaymentDate,FORMAT(GenLedgerSetup."Allow Posting From")+'..'+FORMAT(GenLedgerSetup."Allow Posting To"));

          Receipt.RESET;
          Receipt.SETRANGE(Posted,TRUE);
          Receipt.SETRANGE("Student No.",PADSTR(BankIntReceipt.AccountNumber,20));
          Receipt.SETRANGE("Bank Slip/Cheque No",BankIntReceipt.TransactionReferenceCode);
          IF Receipt.FIND('-') THEN BEGIN
            ErrDescText:='';
            ErrDescText:='The receipt '+FORMAT(Receipt."Receipt No.")+' with Reference' +FORMAT(BankIntReceipt.TransactionReferenceCode)+' already exists';
            FnBankErrors(BankIntReceipt.TransactionReferenceCode,BankIntReceipt.AccountNumber,ErrDescText);

              BankIntReceipt.Posted:=TRUE;
              BankIntReceipt.PostedDate:=Receipt.Date;
              BankIntReceipt.PostedBy:=Receipt."User ID";
              BankIntReceipt.MODIFY;
              EXIT;

          END;

          ReceiptHeader.RESET;
          ReceiptHeader.SETRANGE(Posted,TRUE);
          ReceiptHeader.SETRANGE("Account No.",PADSTR(BankIntReceipt.AccountNumber,20));
          ReceiptHeader.SETRANGE("Cheque No",BankIntReceipt.TransactionReferenceCode);
          IF ReceiptHeader.FIND('-') THEN BEGIN
            ErrDescText:='';
            ErrDescText:='The receipt '+FORMAT(Receipt."Receipt No.")+' with Reference' +FORMAT(BankIntReceipt.TransactionReferenceCode)+' already exists';
            FnBankErrors(BankIntReceipt.TransactionReferenceCode,BankIntReceipt.AccountNumber,ErrDescText);

              BankIntReceipt.Posted:=TRUE;
              BankIntReceipt.PostedDate:=Receipt.Date;
              BankIntReceipt.PostedBy:=Receipt."User ID";
              BankIntReceipt.MODIFY;

          END;

            CLEAR(BankRecCode);
            BankIntegrationSetup.RESET;
            BankIntegrationSetup.SETRANGE("Institution Code",BankIntReceipt.InstitutionCode);
            IF BankIntegrationSetup.FINDFIRST THEN
              BankRecCode:=BankIntegrationSetup.BankCode;

            IF Cust.GET(PADSTR(BankIntReceipt.AccountNumber,20)) AND (Cust."Customer Type"=Cust."Customer Type"::Customer) AND (Cust.Blocked=Cust.Blocked::" ")THEN BEGIN
            FnPostCustReceipt(BankIntReceipt,BankRecCode);
            END ELSE
            IF Cust.GET(PADSTR(BankIntReceipt.AccountNumber,20)) AND (Cust."Customer Type"=Cust."Customer Type"::Student) AND (Cust.Blocked=Cust.Blocked::" ")THEN BEGIN
            FnPostStudentReceipt(BankIntReceipt);
            END ELSE BEGIN
            ErrDescText:='';
            ErrDescText:='The Student No '+BankIntReceipt.AccountNumber+' does not exists or it is blocked';
            FnBankErrors(BankIntReceipt.TransactionReferenceCode,BankIntReceipt.AccountNumber,ErrDescText);
            END;
        END;
    end;

    procedure PostBankIntAppReceiptTrans(var BankIntReceipt: Record "Bank Integration Receipt";var BankCode: Code[10])
    var
        Receipt: Record Receipt;
        ReceiptHeader: Record Receipts;
        BankRecCode: Code[10];
    begin
        WITH BankIntReceipt DO BEGIN
        GenLedgerSetup.GET;

        SETFILTER(BankIntReceipt.PaymentDate,FORMAT(GenLedgerSetup."Allow Posting From")+'..'+FORMAT(GenLedgerSetup."Allow Posting To"));

            AHeader.RESET;
            AHeader.SETRANGE(Posted,TRUE);
            AHeader.SETRANGE(Application,PADSTR(BankIntReceipt.AccountNumber,20));
            AHeader.SETRANGE("Payment Document No.",BankIntReceipt.TransactionReferenceCode);
            IF AHeader.FIND('-') THEN BEGIN
              ErrDescText:='';
              ErrDescText:='The application receipt '+FORMAT(AHeader."Receipt No.")+' with Reference' +FORMAT(BankIntReceipt.TransactionReferenceCode)+' already exists';
              FnBankErrors(BankIntReceipt.TransactionReferenceCode,BankIntReceipt.AccountNumber,ErrDescText);

                BankIntReceipt.Posted:=TRUE;
                BankIntReceipt.PostedDate:=AHeader."Payment Document Date";
                BankIntReceipt.PostedBy:=AHeader."Posted By";
                BankIntReceipt.MODIFY;
              //CurrReport.SKIP;
            END;

            //Post Application Receipts
            IF AppRec.GET(PADSTR(BankIntReceipt.AccountNumber,20)) THEN BEGIN
              IF  AppRec."Receipt Slip No." = '' THEN BEGIN
                  IF AppRec."First Choice Course"='' THEN BEGIN
                  ErrDescText:='';
                  ErrDescText:='First choice Course cannot  be empty'+FORMAT(AppRec."Student No");
                  FnBankErrors(BankIntReceipt.TransactionReferenceCode,BankIntReceipt.AccountNumber,ErrDescText);
                  //CurrReport.SKIP;
            END ELSE
              CreateApplicationReceipt(BankIntReceipt.AccountNumber)
              END
              ELSE BEGIN

              IF AHeader.GET(AppRec."Receipt Slip No.") AND (AHeader.Posted) THEN BEGIN
              BankIntReceipt.Posted:=TRUE;
              BankIntReceipt.PostedDate:=AHeader."Receipt Date";
              BankIntReceipt.PostedBy:=USERID;
              BankIntReceipt.MODIFY;
              END ELSE BEGIN
              ErrDescText:='';
              ErrDescText:='The Application No '+BankIntReceipt.AccountNumber+' Can not be Posted, kindly check on it Manually';
              FnBankErrors(BankIntReceipt.TransactionReferenceCode,BankIntReceipt.AccountNumber,ErrDescText);
              END;
            END;
            END;

        END;
    end;

    procedure FnPostStudentReceipt(var BankIntReceipt: Record "Bank Integration Receipt")
    begin
        PostBilling(BankIntReceipt);
        PostMpesaFn(BankIntReceipt);
    end;

    procedure FnPostCustReceipt(var BankIntReceipt: Record "Bank Integration Receipt";var BankCode: Code[10])
    var
        ReceiptHeader: Record Receipts;
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLEntry: Record "G/L Entry";
        NoSeriesMngt: Codeunit NoSeriesManagement;
    begin
        BankIntegrationSetup.GET(BankCode);
        GenLedgerSetup.GET;

        BankIntegrationSetup.TESTFIELD("Journal Template");
        BankIntegrationSetup.TESTFIELD("Batch Name");

        WITH BankIntReceipt DO BEGIN

          ReceiptHeader.INIT;
        //TODO  ReceiptHeader.No:=NoSeriesMngt.GetNextNo(GenLedgerSetup."Back Office Receipts",TODAY,TRUE);
          ReceiptHeader.Date:=BankIntReceipt.PaymentDate;
          ReceiptHeader.Type:='RECEIPTS';
          ReceiptHeader."Transaction Name":='Bank Receipt';
          ReceiptHeader.Grouping:='SUNDRYDEBT';
          ReceiptHeader."Account Type":=ReceiptHeader."Account Type"::Customer;
          ReceiptHeader."Account No.":=BankIntReceipt.AccountNumber;
          ReceiptHeader."Account Name":=BankIntReceipt.AccountName;
          ReceiptHeader.Amount:=BankIntReceipt.TotalAmount;
          ReceiptHeader."Pay Mode":='Bank';
          ReceiptHeader."Received From":=BankIntReceipt.AccountName;
          ReceiptHeader."On Behalf Of":=BankIntReceipt.AccountName;
          ReceiptHeader."Cheque No":=BankIntReceipt.TransactionReferenceCode;
          ReceiptHeader.Remarks:='Receipt Ref -'+BankIntReceipt.TransactionReferenceCode;
          ReceiptHeader."Bank Code":=BankIntegrationSetup.BankCode;
          IF Cust.GET(BankIntReceipt.AccountNumber) THEN
          ReceiptHeader."Global Dimension 1 Code":=Cust."Global Dimension 1 Code";
          ReceiptHeader.Cashier:=USERID;
          IF NOT ReceiptHeader.GET(ReceiptHeader.No) THEN
          ReceiptHeader.INSERT;

           GenJnLine.RESET;
           GenJnLine.SETRANGE(GenJnLine."Journal Template Name", BankIntegrationSetup."Journal Template");
           GenJnLine.SETRANGE(GenJnLine."Journal Batch Name", BankIntegrationSetup."Batch Name");
           GenJnLine.DELETEALL;

          LineNo := LineNo + 1000;
          GenJnLine.INIT;
          GenJnLine."Journal Template Name" := BankIntegrationSetup."Journal Template";
          GenJnLine."Journal Batch Name" := BankIntegrationSetup."Batch Name";
          GenJnLine."Line No." := LineNo;
          GenJnLine."Account Type" := GenJnLine."Account Type"::Customer;
          GenJnLine."Account No." := BankIntReceipt.AccountNumber;
          GenJnLine.VALIDATE(GenJnLine."Account No.");
          GenJnLine."Posting Date" := BankIntReceipt.PaymentDate;
          GenJnLine."Document No." := ReceiptHeader.No;
          GenJnLine.Description := 'Receipt For -' + BankIntReceipt.TransactionReferenceCode;
          GenJnLine.Amount := BankIntReceipt.TotalAmount*-1;
          GenJnLine.VALIDATE(GenJnLine.Amount);
          GenJnLine."External Document No." := BankIntReceipt.TransactionReferenceCode;
          GenJnLine.VALIDATE(GenJnLine."Currency Code");
          GenJnLine."Shortcut Dimension 1 Code" := Cust."Global Dimension 1 Code";
          GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
          GenJnLine."Shortcut Dimension 2 Code" := Cust."Global Dimension 2 Code";
          GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
          GenJnLine."Bal. Account Type" := GenJnLine."Bal. Account Type"::"Bank Account";
          ErrDescText:='The Student No '+BankIntReceipt.AccountNumber+' GENJNL VALIDATION CHECK For Bal Acc:'+BankIntegrationSetup.BankCode;
         FnBankErrors(BankIntReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
          GenJnLine."Bal. Account No." := BankIntegrationSetup.BankCode;

          IF GenJnLine.Amount <> 0 THEN
              GenJnLine.INSERT;

          ////====>>>Updated<<<======//// JKN 20th May 2023
          BankIntReceipt.Scheduled:=TRUE; //to be uncommented
          BankIntReceipt.MODIFY;
          ////====>>>Updated<<<======////

          CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch", GenJnLine);

          GLEntry.RESET;
          GLEntry.SETRANGE(GLEntry."Document No.", ReceiptHeader.No);
          GLEntry.SETRANGE(GLEntry.Reversed, FALSE);
          IF GLEntry.FINDFIRST THEN BEGIN
              ReceiptHeader.Posted := TRUE;
              ReceiptHeader."Date Posted" := WORKDATE;
              ReceiptHeader."Time Posted" := TIME;
              ReceiptHeader."Posted By" := USERID;
              ReceiptHeader.MODIFY;
          END;

          IF ReceiptHeader.Posted  THEN BEGIN
             BankIntReceipt.Posted:=TRUE;
             BankIntReceipt.PostedBy:=USERID;
             BankIntReceipt.PostedDate:=WORKDATE;
             BankIntReceipt.MODIFY;
          END;

        END;
    end;

    local procedure FnBankErrors(MpesaRefNo: Text[30];StudentNo: Code[30];ErrorText: Text[200])
    var
        MpesaErrLog: Record "Mpesa Error Logs";
    begin
        MpesaErrLog.INIT;
        MpesaErrLog."Mpesa Ref No.":=MpesaRefNo;
        MpesaErrLog."Student No.":=StudentNo;
        MpesaErrLog."Error Description":=ErrorText;
        MpesaErrLog.Date:=WORKDATE;
        IF NOT MpesaErrLog.GET(MpesaErrLog."Mpesa Ref No.",MpesaErrLog."Student No.") THEN
        MpesaErrLog.INSERT
    end;

    local procedure "****Student Billing******"()
    begin
    end;

    procedure PostBilling(var BankIntTable: Record "Bank Integration Receipt")
    var
        PenaltyCharge: Record "Student Charges";
        ChargesPen: Record Charge;
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects.";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        ReceiptItems2: Record "Receipt Items";
        GenSetUp: Record "General Set-Up";
        TotalApplied: Decimal;
        Sems: Record Semester;
        DueDate: Date;
        Cust: Record Customer;
        CustPostGroup: Record "Customer Posting Group";
        window: Dialog;
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        Receipts: Record Receipt;
        CReg: Record "Course Registration";
        CustLedg: Record "Cust. Ledger Entry";
        LastRegNo: Code[20];
        Cust1: Record Customer;
        DIM1: Code[20];
        CrseReg: Record "Course Registration";
        Prg: Record Programme;
        PrgPen: Record Programme;
        OverPaid: Boolean;
        LastReceiptNo: Code[20];
        "No.Series": Record 309;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        LineNo: Integer;
        GrnLine: Record "Gen. Journal Line";
        ClassAllowance: Record "Students Class Allowed Period";
        
        "Amount to payEnable": Boolean;
        
        "Cheque NoEnable": Boolean;
        
        "Drawer NameEnable": Boolean;
        
        "Bank No.Enable": Boolean;
        
        "Bank Slip DateEnable": Boolean;
        
        "Applies to Doc NoEnable": Boolean;
        
        "Apply to OverpaymentEnable": Boolean;
        
        "CDF AccountEnable": Boolean;
        
        "CDF DescriptionEnable": Boolean;
        
        ApplicationEnable: Boolean;
        
        "Unref. Entry No.Enable": Boolean;
        
        "Staff Invoice No.Enable": Boolean;
        
        "Staff DescriptionEnable": Boolean;
        
        "Payment ByEnable": Boolean;
        BankName: Text[100];
        BankAcc: Record "Bank Account";
        BankRec: Record "Bank Account";
        StudentPayments: Record "Student Payments";
        ProgSem: Record "Programme Semesters";
        DeptCode: Code[20];
        UserSetup: Record "User Setup";
    begin
        WITH BankIntTable DO BEGIN
        
        IF Cust.GET(BankIntTable.AccountNumber) THEN  BEGIN
        Cust.TESTFIELD(Cust."Global Dimension 1 Code");
        
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",BankIntTable.AccountNumber);
        StudentCharges.SETRANGE(StudentCharges.Reversed,FALSE);
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        REPEAT
        IF ((StudentCharges.Programme<>'GRADUATION') /*AND (NOT StudentCharges."Tuition Fee")*/) THEN BEGIN
          IF Cust.GET(BankIntTable.AccountNumber)  THEN BEGIN
            IF Cust."Government Sponsored?" THEN BEGIN
             IF NOT StudentCharges."Tuition Fee" AND (StudentCharges.Amount=0)THEN BEGIN
               ErrDescText:='';
               ErrDescText:='Tution Fee '+FORMAT(StudentCharges."Transacton ID")+' For Student' +FORMAT(StudentCharges."Student No.")+' does not exists';
               FnBankErrors(BankIntTable.TransactionReferenceCode,BankIntTable.AccountNumber,ErrDescText);
              EXIT;
             END;
                /*ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description);*/ //JKN 14 April 2020
            END
            ELSE BEGIN
              IF  (StudentCharges.Amount=0)THEN BEGIN
                ErrDescText:='';
                ErrDescText:='Student Charges'+FORMAT(StudentCharges."Transacton ID")+' Cannot have 0 Amount' +FORMAT(StudentCharges.Description);
                FnBankErrors(BankIntTable.TransactionReferenceCode,BankIntTable.AccountNumber,ErrDescText);
                //CurrReport.SKIP;
                EXIT;
              END;
              /*ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description);*/ //JKN 14 April 2020
            END;
        
          IF UserSetup.GET(USERID) THEN BEGIN //Added on the 27th June 2020
          IF StudentCharges.Date < UserSetup."Allow Posting From" THEN BEGIN
                  ErrDescText:='';
                  ErrDescText:='Student Charges '+FORMAT(StudentCharges."Transacton ID")+' of '+FORMAT(StudentCharges.Description)+' and date '+FORMAT(StudentCharges.Date)+
                  ' is not within the allowed posting period. Allowed Period is '+FORMAT(UserSetup."Allow Posting From")+' to '+FORMAT(UserSetup."Allow Posting To" );
                  FnBankErrors(BankIntTable.TransactionReferenceCode,BankIntTable.AccountNumber,ErrDescText);
                  EXIT;
                 // CurrReport.SKIP;
          END;
          END;
          END;
        END;
        UNTIL StudentCharges.NEXT=0;
        
        /*IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
        EXIT;
        END;*/////JKN 14 April 2020
        END;
        
        
        IF Cust.GET(BankIntTable.AccountNumber) THEN BEGIN
        //Cust.Status:=Cust.Status::Current;
        //Cust.MODIFY;
        END;
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        GenSetUp.GET();
        
        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",BankIntTable.AccountNumber);
        StudentCharges.SETRANGE(StudentCharges.Reversed,FALSE);
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        
        REPEAT
        
        DueDate:=StudentCharges.Date;
        IF Sems.GET(StudentCharges.Semester) THEN BEGIN
        IF Sems.From<>0D THEN BEGIN
        IF Sems.From > DueDate THEN
        DueDate:=Sems.From;
        END;
        END;
        
        
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":= StudentCharges.Date;  ///TransDate;//TODAY; JKN 7th June 2020 ---Changed back on 23rd June
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        //
        IF Cust.GET(BankIntTable.AccountNumber) THEN BEGIN
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":=BankIntTable.AccountNumber;
        END;
        
        GenJnl.Amount:=StudentCharges.Amount;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=StudentCharges.Description;
      //TODO  GenJnl."Reg.ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Account Type"::"G/L Account";
        
        IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
           (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.",StudentCharges."Student No.");
        IF CReg.FIND('-') THEN BEGIN
        IF CReg."Register for"=CReg."Register for"::Stage THEN BEGIN
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",CReg.Programme);
        Stages.SETRANGE(Stages.Code,CReg.Stage);
        IF Stages.FIND('-') THEN BEGIN
        IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units"= FALSE) THEN BEGIN
        CReg.CALCFIELDS(CReg."Units Taken");
        IF CReg. Modules <> CReg."Units Taken" THEN BEGIN
        //ERROR('Units Taken must be equal to the no of modules registered for.');
        END;
        END;
        END;
        END;
        
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                    (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.",StudentCharges."Student No.");
        IF CReg.FIND('-') THEN BEGIN
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
        IF ExamsByStage.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Semester,StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByStage."G/L Account";
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
        IF ExamsByUnit.GET(StudentCharges.Programme,StudentCharges.Stage,ExamsByUnit."Unit Code",StudentCharges.Semester,
        StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByUnit."G/L Account";
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                    (StudentCharges.Charge = TRUE) THEN BEGIN
        IF Charges.GET(StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=Charges."G/L Account";
        END;
        
          ErrDescText:='The Student No '+BankIntTable.AccountNumber+' GENJNL VALIDATION CHECK For Bal Acc 2:'+Charges."G/L Account";
         FnBankErrors(BankIntTable.TransactionReferenceCode,AccountNumber,ErrDescText);
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        
        GenJnl."Shortcut Dimension 2 Code":=StudentCharges.Programme;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Due Date":=DueDate;
        GenJnl.VALIDATE(GenJnl."Due Date");
        GenJnl."Shortcut Dimension 1 Code":=Cust."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        DeptCode:='';
        StudentCharges.CALCFIELDS(StudentCharges.Department);
       //TODO GenJnl."Department Code":=StudentCharges.Department;
       //TODO GenJnl.VALIDATE(GenJnl."Department Code");
        DeptCode:=StudentCharges.Department;
        IF GenJnl.Amount<>0 THEN
        GenJnl.INSERT;
        
        //Distribute Money
        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
        Stages.TESTFIELD(Stages."Distribution Account");
        //StudentCharges.TESTFIELD(StudentCharges.Distribution);
        IF Cust.GET(BankIntTable.AccountNumber) THEN BEGIN
        CustPostGroup.GET(Cust."Customer Posting Group");
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":= StudentCharges.Date;//TransDate;//TODAY; JKN 7th June 2020 ---Changed back on 23rd June
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"G/L Account";
        GenJnl."Account No.":=GenSetUp."Pre-Payment Account";
        GenJnl.Amount:=StudentCharges.Amount * (StudentCharges.Distribution/100);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Fee Distribution';
       //TODO GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"G/L Account";
        GenJnl."Bal. Account No.":=Stages."Distribution Account";
         ErrDescText:='The Student No '+BankIntTable.AccountNumber+' GENJNL VALIDATION CHECK For Bal Acc3:'+Stages."Distribution Account";
         FnBankErrors(BankIntTable.TransactionReferenceCode,AccountNumber,ErrDescText);
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        
        GenJnl."Shortcut Dimension 2 Code":=StudentCharges.Programme;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Shortcut Dimension 1 Code":=Cust."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        StudentCharges.CALCFIELDS(StudentCharges.Department);
      //todo  GenJnl."Department Code":=DeptCode;
      //TODO  GenJnl.VALIDATE(GenJnl."Department Code");
        
        //if StudentCharges."Transaction Type"=StudentCharges."Transaction Type"::Charges then
        IF GenJnl.Amount<>0 THEN
        GenJnl.INSERT;
        
        END;
        END;
        END;
        END;
        //End Distribution
        
        
        StudentCharges.Recognized:=TRUE;
        StudentCharges.MODIFY;
        UNTIL StudentCharges.NEXT = 0;
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'General');
        GenJnl.SETRANGE("Journal Batch Name",'QUEU');
        IF GenJnl.FIND('+') THEN
        LineNo:=GenJnl."Line No.";
        
        
        
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        REPEAT
        
        //BKK
        LineNo:=LineNo+1;
        GrnLine.INIT;
        GrnLine."Journal Template Name":='General';
        GrnLine."Journal Batch Name":='QUEU';
        GrnLine."Line No.":=LineNo;
        GrnLine."Account Type":=GenJnl."Account Type";
        GrnLine."Account No.":=GenJnl."Account No.";
        GrnLine."Posting Date":=GenJnl."Posting Date";
        GrnLine."Document Type":=GenJnl."Document Type";
        GrnLine."Document No.":=GenJnl."Document No.";
        GrnLine.Description:=GenJnl.Description;
        GrnLine."VAT %":=GenJnl."VAT %";
        GrnLine."Bal. Account No.":=GenJnl."Bal. Account No.";
        GrnLine."Currency Code":=GenJnl."Currency Code";
        GrnLine.Amount:=GenJnl.Amount;
        GrnLine."Debit Amount":=GenJnl."Debit Amount";
        GrnLine."Credit Amount":=GenJnl."Credit Amount";
        GrnLine."Shortcut Dimension 1 Code":=GenJnl."Shortcut Dimension 1 Code";
        GrnLine."Shortcut Dimension 2 Code":=GenJnl."Shortcut Dimension 2 Code";
        GrnLine."Applies-to Doc. Type":=GenJnl."Applies-to Doc. Type";
        GrnLine."Applies-to Doc. No.":=GenJnl."Applies-to Doc. No.";
        GrnLine."Bal. Account Type":=GenJnl."Bal. Account Type";
      //TODO  GrnLine."Reg. ID":=GenJnl."Reg. ID";
        //TODO GrnLine."Payment Mode":=GenJnl."Payment Mode";
        //TODO GrnLine."Charge Code":=GenJnl."Charge Code";
        //TODO GrnLine."Recovery Priority":=GenJnl."Recovery Priority";
        //TODO GrnLine."Journal UserID":=GenJnl."Journal UserID";
        //TODO StudentCharges.CALCFIELDS(StudentCharges.Department);
        //TODO GrnLine."Department Code":=DeptCode;
        //TODO GrnLine.VALIDATE(GrnLine."Department Code");
        IF GrnLine.Amount<>0 THEN
        GrnLine.INSERT(TRUE);
        
        
        //window.OPEN('Posting:,#1######################');
        //window.UPDATE(1,GenJnl."Line No.");
        //GLPosting.RUN(GenJnl);
        //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl); JKN 14th April 2020
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnl)
        UNTIL GenJnl.NEXT = 0;
        //window.CLOSE;
        END;
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        
        
        Cust.Status:=Cust.Status::Current;
        Cust.MODIFY;
        
        END;
        END;
        END;

    end;

    local procedure PostMpesaFn(var BankIntTable: Record "Bank Integration Receipt")
    var
        PenaltyCharge: Record "Student Charges";
        ChargesPen: Record Charge;
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects.";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        ReceiptItems2: Record "Receipt Items";
        GenSetUp: Record "General Set-Up";
        TotalApplied: Decimal;
        Sems: Record Semester;
        DueDate: Date;
        Cust: Record Customer;
        CustPostGroup: Record "Customer Posting Group";
        window: Dialog;
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        Receipts: Record Receipt;
        CReg: Record "Course Registration";
        CustLedg: Record "Cust. Ledger Entry";
        LastRegNo: Code[20];
        Cust1: Record Customer;
        DIM1: Code[20];
        CrseReg: Record "Course Registration";
        Prg: Record Programme;
        PrgPen: Record Programme;
        OverPaid: Boolean;
        LastReceiptNo: Code[20];
        "No.Series": Record 309;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        LineNo: Integer;
        GrnLine: Record "Gen. Journal Line";
        ClassAllowance: Record "Students Class Allowed Period";
        
        "Amount to payEnable": Boolean;
        
        "Cheque NoEnable": Boolean;
        
        "Drawer NameEnable": Boolean;
        
        "Bank No.Enable": Boolean;
        
        "Bank Slip DateEnable": Boolean;
        
        "Applies to Doc NoEnable": Boolean;
        
        "Apply to OverpaymentEnable": Boolean;
        
        "CDF AccountEnable": Boolean;
        
        "CDF DescriptionEnable": Boolean;
        
        ApplicationEnable: Boolean;
        
        "Unref. Entry No.Enable": Boolean;
        
        "Staff Invoice No.Enable": Boolean;
        
        "Staff DescriptionEnable": Boolean;
        
        "Payment ByEnable": Boolean;
        BankName: Text[100];
        BankAcc: Record "Bank Account";
        BankRec: Record "Bank Account";
        StudentPayments: Record "Student Payments";
        ProgSem: Record "Programme Semesters";
    begin
        WITH BankIntTable DO BEGIN
        
        IF Cust.GET(BankIntTable.AccountNumber) THEN  BEGIN
        Cust.TESTFIELD(Cust."Global Dimension 1 Code");
        DIM1:=Cust."Global Dimension 1 Code";
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.",BankIntTable.AccountNumber);
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        StudentPayments.INIT;
        StudentPayments."Student No.":=BankIntTable.AccountNumber;
        StudentPayments."Payment Mode":=StudentPayments."Payment Mode"::Mpesa;
        StudentPayments."Cheque No":=BankIntTable.TransactionReferenceCode;
        StudentPayments."Payment By":=BankIntTable.AccountName;
        StudentPayments."Bank Slip Date":=BankIntTable.PaymentDate;
        StudentPayments."Transaction Date":=BankIntTable.PaymentDate;
        
         BankIntegrationSetup.RESET;
         BankIntegrationSetup.SETRANGE("Institution Code",BankIntTable.InstitutionCode);
         IF BankIntegrationSetup.FINDFIRST THEN
           StudentPayments."Bank No.":=BankIntegrationSetup.BankCode; //'5';
        
        ProgSem.RESET;
        ProgSem.SETRANGE(ProgSem.Current,TRUE);
        ProgSem.SETRANGE(ProgSem.Campus,Cust."Global Dimension 1 Code");
        ProgSem.SETRANGE(ProgSem."Programme Code",Cust."Global Dimension 2 Code");
        IF ProgSem.FIND('-') THEN
        StudentPayments.Semester:=ProgSem.Semester;
        
        StudentPayments."User ID":=USERID;
        StudentPayments.INSERT;
        COMMIT;
        
        
        StudentPayments."Amount to pay":=BankIntTable.PaymentAmount;
        StudentPayments.MODIFY;
        
        WITH StudentPayments DO BEGIN
          IF BankIntTable.PaymentDate <= 20231231D THEN
            Semester:='TRIM3 23';
          IF BankIntTable.PaymentDate > 20231231D THEN
            Semester:='TRIM1 24';
        
        LastRegNo:='';
        
        StudentPayments.CALCFIELDS(Balance);
        IF StudentPayments."Amount to pay" < StudentPayments.Balance THEN BEGIN
        CrseReg.RESET;
        CrseReg.SETRANGE(CrseReg."Student No.","Student No.");
        //CrseReg.SETRANGE(CrseReg.Posted,TRUE);
        //CrseReg.SETRANGE(CrseReg.Penalized,FALSE);
        //CrseReg.SETRANGE(CrseReg.Reversed,FALSE);
        CrseReg.SETRANGE(CrseReg.Semester,Semester);
        //CrseReg.SETCURRENTKEY("Registration Date","Student No.",Programme,Stage,"Reg. Transacton ID");
        //CrseReg.ASCENDING := FALSE;
        IF CrseReg.FIND('-') THEN
        IF (CrseReg.Penalized=FALSE) AND (CrseReg.Reversed=FALSE) THEN BEGIN
        //ERROR(CrseReg.Programme);
         IF Prg.GET(CrseReg.Programme) THEN
         IF  Prg."Charge Penalty" = TRUE THEN
         IF CrseReg.Penalized = FALSE THEN BEGIN
          /*IF CONFIRM('The Amount being paid is less than the Account Balance, This will create a penalty charge',FALSE) = TRUE THEN BEGIN
           //CREATE PENALTY CHARGE
           PenaltyCharge.INIT;
           PenaltyCharge.Programme:=CrseReg.Programme;
           PenaltyCharge.Stage:=CrseReg.Stage;
           PenaltyCharge.Semester:=CrseReg.Semester;
           PenaltyCharge."Student No.":="Student No.";
           PenaltyCharge."Reg. Transacton ID":=CrseReg."Reg. Transacton ID";
           PenaltyCharge."Transaction Type":=StudentCharges."Transaction Type"::"Stage Fees";
           PenaltyCharge.Date:=TODAY;
           ChargesPen.RESET;
           ChargesPen.SETRANGE(ChargesPen.Penalty,TRUE);
           IF ChargesPen.FIND('-') THEN BEGIN
           PenaltyCharge.Code:=ChargesPen.Code;
           PenaltyCharge.Description:=ChargesPen.Description;
           PenaltyCharge.Amount:=ChargesPen.Amount;
           PenaltyCharge.Charge:=TRUE;
           PenaltyCharge.Recognized:=FALSE;
           PenaltyCharge."Transacton ID":='';
           PenaltyCharge.VALIDATE(PenaltyCharge."Transacton ID");
           PenaltyCharge.INSERT;
           END;
          //END PENALTY CHARGE
          END;*///JKN 14 April 2020
          END;
         CrseReg.Penalized := TRUE;
         CrseReg.MODIFY;
         END;
        END;
        //END TONY CODE
        
        TotalApplied:=0;
        
        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
      //TODO  CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
        CustLedg.SETRANGE(CustLedg.Open,TRUE);
        CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
        IF CustLedg.FIND('-') THEN BEGIN
        REPEAT
      //TODO  TotalApplied:=TotalApplied+CustLedg."Amount Applied";
        UNTIL CustLedg.NEXT = 0;
        END;
        
        //("Amount to pay" - TotalApplied)
        //ERROR('%1',TotalApplied);
        IF "Amount to pay" <> TotalApplied THEN BEGIN
        /*IF CONFIRM('There is an overpayment. Do you want to continue?',FALSE) = FALSE THEN BEGIN
        EXIT;
        END ELSE BEGIN
        OverPaid:=TRUE;
        END;*/ //JKN 14 April 2020
        
        IF "Amount to pay" <> TotalApplied THEN
        OverPaid:=TRUE; //JKN 14 April 2020
        END;
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        GenSetUp.GET();
        
        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.","Student No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        
        REPEAT
        StudentCharges.CALCFIELDS(StudentCharges.Department);
        DueDate:=StudentCharges.Date;
        IF Sems.GET(StudentCharges.Semester) THEN BEGIN
        IF Sems.From<>0D THEN BEGIN
        IF Sems.From > DueDate THEN
        DueDate:=Sems.From;
        END;
        END;
        
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        //
        IF Cust.GET("Student No.") THEN BEGIN
        
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":="Student No.";
        END;
        
        
        
        
        GenJnl.Amount:=StudentCharges.Amount;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=StudentCharges.Description;
    //TODO    GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Account Type"::"G/L Account";
        
        IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
           (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN BEGIN
        IF CReg."Register for"=CReg."Register for"::Stage THEN BEGIN
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",CReg.Programme);
        Stages.SETRANGE(Stages.Code,CReg.Stage);
        IF Stages.FIND('-') THEN BEGIN
        IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units"= FALSE) THEN BEGIN
        CReg.CALCFIELDS(CReg."Units Taken");
        IF CReg. Modules <> CReg."Units Taken" THEN BEGIN
            ErrDescText:='';
            ErrDescText:='Units Taken must be equal to the no of modules registered for.';
            FnBankErrors(BankIntTable.TransactionReferenceCode,BankIntTable.AccountNumber,ErrDescText);
            EXIT;
        //CurrReport.SKIP;
        END;
        /*ERROR('Units Taken must be equal to the no of modules registered for.');*///JKN 14 April 2020
        
        END;
        END;
        END;
        
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                    (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN BEGIN
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
        IF ExamsByStage.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Semester,StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByStage."G/L Account";
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
        IF ExamsByUnit.GET(StudentCharges.Programme,StudentCharges.Stage,ExamsByUnit."Unit Code",StudentCharges.Semester,
        StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByUnit."G/L Account";
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                    (StudentCharges.Charge = TRUE) THEN BEGIN
        IF Charges.GET(StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=Charges."G/L Account";
        END;
        
        
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        GenJnl."Shortcut Dimension 1 Code":=DIM1;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Due Date":=DueDate;
        GenJnl.VALIDATE(GenJnl."Due Date");
        IF "Payment Mode"="Payment Mode"::"Applies to Overpayment" THEN BEGIN
        IF StudentCharges."Apply to"=TRUE THEN BEGIN
        //GenJnl."Applies-to Doc. Type":=GenJnl."Applies-to Doc. Type"::Payment;
        GenJnl."Applies-to Doc. No.":="Applies to Doc No";
        GenJnl.VALIDATE(GenJnl."Applies-to Doc. No.")
        END;
        END;
        StudentCharges.CALCFIELDS(StudentCharges.Department);
      //TODO  GenJnl."Department Code":=StudentCharges.Department;
      //TODO  GenJnl.VALIDATE(GenJnl."Department Code");//JK
        GenJnl.INSERT;
        
        //Distribute Money
        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
        Stages.TESTFIELD(Stages."Distribution Account");
        StudentCharges.TESTFIELD(StudentCharges.Distribution);
        IF Cust.GET("Student No.") THEN BEGIN
        CustPostGroup.GET(Cust."Customer Posting Group");
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"G/L Account";
        GenJnl."Account No.":=GenSetUp."Pre-Payment Account";
        GenJnl.Amount:=StudentCharges.Amount * (StudentCharges.Distribution/100);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Fee Distribution';
      //TODO  GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"G/L Account";
        GenJnl."Bal. Account No.":=Stages."Distribution Account";
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        GenJnl."Shortcut Dimension 1 Code":=DIM1;
        
        CReg.RESET;
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN
        GenJnl."Shortcut Dimension 2 Code":=CReg.Programme;
        
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        
        StudentCharges.CALCFIELDS(StudentCharges.Department);
    //TODO    GenJnl."Department Code":=StudentCharges.Department;
    //TODO    GenJnl.VALIDATE(GenJnl."Department Code");//JK
        
        GenJnl.INSERT;
        
        END;
        END;
        END;
        END;
        //End Distribution
        
        
        StudentCharges.Recognized:=TRUE;
        IF "Payment Mode"="Payment Mode"::"Applies to Overpayment" THEN BEGIN
        IF StudentCharges."Apply to"=TRUE THEN BEGIN
        StudentCharges."Apply to":=FALSE;
        StudentCharges."Amount Paid":=StudentCharges."Amount Paid" + StudentCharges."Applied Amount";
        StudentCharges."Applied Amount":=0;
        IF StudentCharges."Amount Paid" >= StudentCharges.Amount THEN
        StudentCharges."Fully Paid":=TRUE;
        END;
        END;
        StudentCharges.MODIFY;
        
        UNTIL StudentCharges.NEXT = 0;
        
        
        Cust.Status:=Cust.Status::Current;
        Cust.MODIFY;
        
        END ELSE BEGIN
        IF "Payment Mode"="Payment Mode"::"Applies to Overpayment" THEN BEGIN
          ErrDescText:='';
          ErrDescText:='Overpayment must be applied manualy.';
          FnBankErrors(BankIntTable.TransactionReferenceCode,BankIntTable.AccountNumber,ErrDescText);
          EXIT;
        //CurrReport.SKIP;
        END;
        /*ERROR('Overpayment must be applied manualy.');*/ //JKN 14 April 2020
        END;
        
        /////////////////////////////////////////////////////////////////////////////////
        //Receive payments
        IF "Payment Mode"<>"Payment Mode"::"Applies to Overpayment" THEN BEGIN
        
        //Over Payment
        TotalApplied:=0;
        //Cust1.RESET;
        //Cust1.SETRANGE(Cust1."No.","Student No.");
        //IF Cust1.FIND('-') THEN BEGIN
        
        //END;
        
        
        
        //Update Class Period
        IF Cust.GET("Student No.") THEN BEGIN
        Cust.CALCFIELDS(Cust.Balance);
        IF (Cust.Balance-"Amount to pay")<1 THEN BEGIN
        
        Sems.RESET;
        Sems.SETRANGE(Sems.Code,Semester);
        Sems.SETRANGE(Sems.Campus,Cust."Global Dimension 1 Code");
        IF Sems.FIND('-') THEN BEGIN
        
        Sems.TESTFIELD(Sems.From);
        Sems.TESTFIELD(Sems."To");
        Cust."Allow Entrance From":=Sems.From;
        Cust."Allow Entrance To":=Sems."To";
        Cust.SmartRead:='Y';
        Cust.MODIFY;
        
        InsertClassAll("Student No.",Sems.From,Sems."To");
        END ELSE BEGIN
          ErrDescText:='';
          ErrDescText:='Semester '+Semester+' with  Campus '+Cust."Global Dimension 1 Code"+' does not exists';
          FnBankErrors(  BankIntTable.TransactionReferenceCode,BankIntTable.AccountNumber,ErrDescText);
        //CurrReport.SKIP;
        EXIT;
        //JKN ERROR('Semester '+Semester+' with  Campus '+Cust."Global Dimension 1 Code"+' does not exists');
        END;
        END;
        END;
        
        ////====>>>Updated<<<======//// JKN 7th June 2020
        BankIntTable.Scheduled:=TRUE;
        BankIntTable.MODIFY;
        ////====>>>Updated<<<======////
        
        
        //BKK
        GenSetUp.GET();
        GenSetUp.TESTFIELD(GenSetUp."Receipt Nos.");
        "No.Series".RESET;
        "No.Series".SETRANGE("No.Series"."Series Code",GenSetUp."Receipt Nos.");
        "No.Series".SETFILTER("No.Series"."Starting Date",'<=%1',20240211D); // To Do
        IF "No.Series".FIND('+') THEN BEGIN
        LastReceiptNo:=INCSTR("No.Series"."Last No. Used" );
        "No.Series"."Last No. Used":=LastReceiptNo;
        "No.Series".MODIFY;
        END;
        //BKK
        
        
        
        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
       //TODO CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
        CustLedg.SETRANGE(CustLedg.Open,TRUE);
        CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
        IF CustLedg.FIND('-') THEN BEGIN
        REPEAT
      //TODO  TotalApplied:=TotalApplied+CustLedg."Amount Applied";
        UNTIL CustLedg.NEXT = 0;
        END;
        
        
        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
       //TODO CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
        CustLedg.SETRANGE(CustLedg.Open,TRUE);
        CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
        IF CustLedg.FIND('-') THEN BEGIN
        
        
        //Receipt.RESET;
        //Receipt.SETRANGE(Receipt."Student No.","Student No."); //RONO-15/07/09
        //IF Receipt.FIND('+') THEN BEGIN
        
        REPEAT
        CustLedg.CALCFIELDS(CustLedg."Remaining Amount");
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=LastReceiptNo;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        IF Cust.GET("Student No.") THEN BEGIN
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":="Student No.";
        END;
      //TODO  GenJnl.Amount:=CustLedg."Amount Applied" * -1;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=CustLedg.Description;
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.GET(CustLedg."Document No.","Student No.") THEN BEGIN
     //TODO   GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        
        StudentCharges.CALCFIELDS(StudentCharges.Department);
     //TODO   GenJnl."Department Code":=StudentCharges.Department;
      //TODO  GenJnl.VALIDATE(GenJnl."Department Code"); //JK
        END;
        GenJnl."Shortcut Dimension 1 Code":=DIM1;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        GenJnl."Shortcut Dimension 2 Code":=CustLedg."Global Dimension 2 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        //PKK
        GenJnl."Applies-to Doc. Type":=CustLedg."Document Type";
        GenJnl."Applies-to Doc. No.":=CustLedg."Document No.";
        GenJnl.VALIDATE(GenJnl."Applies-to Doc. No.");
        GenJnl.INSERT;
        
        ReceiptItems.RESET;
        ReceiptItems.SETRANGE(ReceiptItems."Receipt No",LastReceiptNo);
        //ReceiptItems.SETRANGE(ReceiptItems."Transaction ID",CustLedg."Document No.");
        //ReceiptItems.SETRANGE(ReceiptItems."Uniq No 2",CustLedg."Entry No.");
        IF NOT ReceiptItems.FIND('-') THEN BEGIN
         ReceiptItems.INIT;
         ReceiptItems."Receipt No":=LastReceiptNo;
         ReceiptItems."Transaction ID":=CustLedg."Document No.";
         //ERROR('Test Test');
        
         StudentCharges.RESET;
         StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
         IF StudentCharges.GET(CustLedg."Document No.","Student No.") THEN BEGIN
         ReceiptItems.Code:=StudentCharges.Code;
         ReceiptItems."Reg. No":=StudentCharges."Reg. Transacton ID";
         LastRegNo:=StudentCharges."Reg. Transacton ID";
         END;
         //ReceiptItems."Uniq No 2":=CustLedg."Entry No.";
         ReceiptItems."Student No.":="Student No.";
         ReceiptItems.Description:=CustLedg.Description;
         //TODO  ReceiptItems.Amount:=CustLedg."Amount Applied";
         ReceiptItems.Programme:=StudentCharges.Programme;
         //TODO ReceiptItems.Balance:=CustLedg."Remaining Amount" - CustLedg."Amount Applied";
         ReceiptItems.Campus := Cust."Global Dimension 1 Code";
         ReceiptItems.INSERT;
                //Replicator
                TableNo:=39106371;
                Custom_Log.Insert_Rec(TableNo,'Receipt No.='+LastReceiptNo+',Transaction ID='+CustLedg."Document No."
                +',Description='+CustLedg.Description,'INS');
        
        END;
       //TODO CustLedg."Apply to":=FALSE;
       //TODO CustLedg."Amount Applied":=0;
        CustLedg.MODIFY;
        
        
        UNTIL CustLedg.NEXT = 0;
        
        
        //END;
        
        END;
        
        //Over Payment
        IF "Amount to pay" <> TotalApplied THEN BEGIN
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=LastReceiptNo;
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        GenJnl."Account No.":="Student No.";
        GenJnl.Amount:=("Amount to pay" - TotalApplied)* -1;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Over Payment';
        GenJnl."Shortcut Dimension 1 Code":=DIM1;
        GenJnl.INSERT;
        
        
        
        
        ReceiptItems.INIT;
        ReceiptItems."Receipt No":=LastReceiptNo;
        ReceiptItems.Code:='OP';
        ReceiptItems.Description:='Over Payment';
        ReceiptItems.Amount:="Amount to pay" - TotalApplied;
        ReceiptItems."Reg. No":=LastRegNo;
        IF Cust.GET("Student No.") THEN
        ReceiptItems.Campus := Cust."Global Dimension 1 Code";
        
        IF NOT ReceiptItems2.GET(ReceiptItems."Receipt No",ReceiptItems."Uniq No 2",ReceiptItems."Transaction ID",ReceiptItems.Description
        ,
        ReceiptItems."Line No") THEN
        
        ReceiptItems.INSERT;
        
        
        
        
        
        END;
        
        IF "Payment Mode"="Payment Mode"::Sponsor THEN BEGIN
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=LastReceiptNo;
        GenJnl."External Document No.":="Cheque No";
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        GenJnl."Account No.":="Sponsor No";
        GenJnl.Amount:="Amount to pay";
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=Cust.Name;
        GenJnl.INSERT;
        
        END ELSE BEGIN
        //Sponsor
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=LastReceiptNo;
        GenJnl."External Document No.":="Cheque No";
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"Bank Account";
        GenJnl."Account No.":="Bank No.";
        GenJnl.Amount:="Amount to pay";
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=Cust.Name;
        GenJnl.INSERT;
        
        END;
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnl);
        
            /*GLEntry.RESET;
            GLEntry.SETRANGE(GLEntry."Document No.",LastReceiptNo);
            GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
            IF GLEntry.FINDFIRST THEN BEGIN*/ /// Changed JKN 4th June 2020
              BankIntTable.Posted:=TRUE;
              BankIntTable.PostedDate:=WORKDATE;
              BankIntTable.PostedBy:=USERID;
              BankIntTable.MODIFY;
        
              Receipt.INIT;
              Receipt."Receipt No.":=LastReceiptNo;
              //Receipt.VALIDATE(Receipt."Receipt No.");
              Receipt."Student No.":="Student No.";
              Receipt.Date:="Transaction Date";
              Receipt."KCA Rcpt No":="KCA Receipt No";
              Receipt."Payment Mode":="Payment Mode";
              Receipt.Amount:="Amount to pay";
              Receipt."Payment By":="Payment By";
              Receipt."Transaction Date":=WORKDATE;
              Receipt."Transaction Time":=TIME;
              Receipt."User ID":=DATABASE.USERID;
              IF Cust.GET("Student No.") THEN
              Receipt."Campus Code":=Cust."Global Dimension 1 Code";
              Receipt."Bank Slip Date":="Bank Slip Date";
              Receipt."Bank Code":="Bank No.";
              Receipt."Bank Slip/Cheque No":=BankIntTable.TransactionReferenceCode;
              Receipt.Semester:=Semester;
              Receipt.Posted:=TRUE;
              Receipt.INSERT;
        
            //END;
        END;
        
        /*
        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Document No.",LastReceiptNo); // Confirm if was posted
        IF CustLedg.FIND('-') THEN BEGIN
        Receipt.INIT;
        Receipt."Receipt No.":=LastReceiptNo;
        //Receipt.VALIDATE(Receipt."Receipt No.");
        Receipt."Student No.":="Student No.";
        Receipt.TESTFIELD(Receipt."Student No.");
        Receipt.Date:="Transaction Date";
        Receipt."KCA Rcpt No":="KCA Receipt No";
        Receipt."Payment Mode":="Payment Mode";
        Receipt.Amount:="Amount to pay";
        Receipt."Payment By":="Payment By";
        Receipt."Transaction Date":=TODAY;
        Receipt."Transaction Time":=TIME;
        Receipt."User ID":=DATABASE.USERID;
        IF Cust.GET("Student No.") THEN
        Receipt."Campus Code":=Cust."Global Dimension 1 Code";
        Receipt."Bank Slip Date":="Bank Slip Date";
        Receipt."Bank Code":="Bank No.";
        Receipt."Bank Slip/Cheque No":=BankIntTable.TransactionReferenceCode;
        Receipt.Semester:=Semester;
        Receipt.Posted:=TRUE;
        Receipt.INSERT;
        END;*/ /// Changed JKN 4th June 2020
        
        END;
        END;
        END;///StudentPayments.
        
        END;

    end;

    procedure InsertClassAll(StudNo: Code[20];FromD: Date;ToDate: Date)
    var
        LastClNo: Code[20];
        GenSetUp: Record "General Set-Up";
        ClassAllowance: Record "Students Class Allowed Period";
        "No.Series": Record 309;
    begin
           GenSetUp.GET;
           GenSetUp.TESTFIELD(GenSetUp."Class Allowance Nos");
           "No.Series".RESET;
           "No.Series".SETRANGE("No.Series"."Series Code",GenSetUp."Class Allowance Nos");
           "No.Series".SETFILTER("No.Series"."Starting Date",'<=%1',20240211D); // To DO
           IF "No.Series".FIND('+') THEN BEGIN
           LastClNo:=INCSTR("No.Series"."Last No. Used");
           "No.Series"."Last No. Used":=LastClNo;
           "No.Series".MODIFY;
           END;
           //MESSAGE(FORMAT(LastClNo));
           ClassAllowance.INIT;
           ClassAllowance.Code:=LastClNo;
           ClassAllowance."Student No":=StudNo;
           ClassAllowance.Date:=WORKDATE;
           ClassAllowance."Allow From":=FromD;
           ClassAllowance."Allow To":= ToDate;
           ClassAllowance.Remarks:='Full SEMESTER FEES';
           ClassAllowance.Posted:=TRUE;
           ClassAllowance."Posted By":=USERID;
           ClassAllowance."Posting Date":=WORKDATE;
           ClassAllowance."No. Series":=GenSetUp."Class Allowance Nos";
           ClassAllowance.INSERT;
    end;

    procedure CreateApplicationReceipt(var AppCode: Code[30])
    var
        AppFeeAmnt: Decimal;
        ChargeCode: Code[20];
        PaymentRefCode: Code[20];
        PaymentRefCodeDate: Date;
        ChargeAmt: Decimal;
        Prog: Record Programme;
        Charges: Record Charge;
        DimensionValueRec: Record "Dimension Value";
    begin
        //JK - 24th May 2020 -  DISCUSS HOW TO POST EXTRA AMOUNTS WHEN APP IS MORE THAN SET APP CHARGE AMOUNT
        AppFeeAmnt:=0;
        ChargeCode:='';
        PaymentRefCode:='';
        PaymentRefCodeDate:=0D;

        BankRec.RESET;
        BankRec.SETRANGE(Posted,FALSE);
        BankRec.SETRANGE(AccountNumber,AppCode);
        IF BankRec.FIND('-') THEN BEGIN
            PaymentRefCode:= BankRec.TransactionReferenceCode;
            PaymentRefCodeDate:=BankRec.PaymentDate;
            AppFeeAmnt:=BankRec.PaymentAmount;

            IF AppRec.GET(AppCode) THEN BEGIN
             //AppRec.TESTFIELD("First Choice Course");

              Prog.GET(AppRec."First Choice Course");

              DimensionValueRec.RESET;
              DimensionValueRec.SETRANGE(Code,AppRec.Campus);
              IF DimensionValueRec.FINDFIRST THEN BEGIN
                    IF DimensionValueRec.Blocked THEN BEGIN
                      AppRec.Campus:='MAIN';
                      AppRec.MODIFY;
                    END;
              END;

              Charges.RESET;
              Charges.SETRANGE("Programme Level",Prog."Programme Level");
              Charges.SETRANGE("Charge Type",Charges."Charge Type"::"Application Fee");
              IF Charges.FIND('-')THEN BEGIN
                ChargeCode:=Charges.Code;
                ChargeAmt:=Charges.Amount;

            END ELSE BEGIN
                ErrDescText:='';
                ErrDescText:='Charge Code  cannot  be empty for %1'+FORMAT(Prog.Code);
                FnBankErrors(BankRec.TransactionReferenceCode,BankRec.AccountNumber,ErrDescText);

            END;


          IF AppFeeAmnt = 0 THEN BEGIN
            ErrDescText:='';
            ErrDescText:='Application Fee Amount Cannot be 0 for Programme '+FORMAT(AppRec."First Choice Course");
            FnBankErrors(BankRec.TransactionReferenceCode,BankRec.AccountNumber,ErrDescText);
            //ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");
          END;
          //charges amount less than the required
           IF AppFeeAmnt<ChargeAmt THEN BEGIN
            ErrDescText:='';
            ErrDescText:='Application Fee Amount Cannot be less than the required Amount %1 '+FORMAT(ChargeAmt);
            FnBankErrors(BankRec.TransactionReferenceCode,BankRec.AccountNumber,ErrDescText);
            //ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");
            EXIT;
          END;
          ExcessAmt:=0;
          //check if amount is more than the required
          IF AppFeeAmnt>ChargeAmt THEN BEGIN
            ExcessAmt:=0;//AppFeeAmnt-ChargeAmt;
            //CreateOverpaymentReceipt(AppCode);
            END;

          GenSetup.GET();
          AppReceipt.INIT;
          AppReceipt."Receipt No.":=NoSeriesMgt.GetNextNo(GenSetup."Application Receipt Nos",TODAY,TRUE);
         // AppReceipt.Application:=AppCode;
          AppReceipt.VALIDATE(Application,AppCode);
          AppReceipt."Campus Code":=AppRec.Campus;
          AppReceipt."Department Code":=Prog."Exam Department";
          AppReceipt.Campus:=AppRec.Campus;
          AppReceipt.Programme:=AppRec."First Choice Course";
          AppReceipt."Journal Template Name":=GenSetup."Receipt Journal Template Name";
          AppReceipt."Jounal Batch Name":=GenSetup."Receipt Jounal Batch Name";
          AppReceipt."Receipt Date":=WORKDATE;
          AppReceipt."Payment Document No.":= PaymentRefCode;
          AppReceipt."Payment Document Date":=PaymentRefCodeDate;

          AppReceipt.Status:=AppReceipt.Status::New;
          AppReceipt."Bank Code" := '5';
        //TODO  AppReceipt."Payment Mode":=AppReceipt."Payment Mode"::PDQ;
          IF NOT AppReceipt.GET(AppReceipt."Receipt No.") THEN
          AppReceipt.INSERT(TRUE)
          ELSE AppReceipt.MODIFY(TRUE);

          AppReceiptLine.INIT;
          AppReceiptLine."No.":=AppReceipt."Receipt No.";
          AppReceiptLine.Application:=AppReceipt.Application;
          AppReceiptLine."Charge ID":=ChargeCode;
          AppReceiptLine."Line No":=1000;
          IF ExcessAmt=0 THEN
          AppReceiptLine.Amount:=AppFeeAmnt
          ELSE
          AppReceiptLine.Amount:=AppFeeAmnt-ExcessAmt;

          AppReceiptLine."Journal Template Name":=GenSetup."Receipt Journal Template Name";
          AppReceiptLine."Jounal Batch Name":=GenSetup."Receipt Jounal Batch Name";
          AppReceiptLine.Apply:=TRUE;
          IF NOT AppReceiptLine.GET(AppReceipt."Receipt No.",AppReceiptLine."Charge ID",AppReceiptLine."Line No",AppReceipt.Application) THEN //No.,Charge ID,Line No,Application
          AppReceiptLine.INSERT(TRUE)
          ELSE AppReceiptLine.MODIFY(TRUE);

          //Post Receipt
          DeleteJournalLines;
          CreateGLEntries(AppReceipt,AppReceipt."Receipt No.");
          END;
        END;
    end;

    procedure CreateGLEntries(var AppReceiptRec: Record "Application Receipt";var ReceiptNo1: Code[20])
    var
        Line: Integer;
        GenJnl: Record "Gen. Journal Line";
        GLInserted: Boolean;
        GLPosted: Boolean;
        Charges: Record Charge;
        GenJnlPost: Record "Gen. Journal Line";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
    begin
        WITH AppReceiptRec DO BEGIN
        Line := Line + 1000;
        /*AHeader.RESET;
        AHeader.SETRANGE(AHeader."Receipt No.",ReceiptNo);
        AHeader.SETRANGE(AHeader.Posted,FALSE);*/
        IF AHeader.GET(ReceiptNo1) AND (NOT AHeader.Posted) THEN BEGIN
        ALines.RESET;
        ALines.SETRANGE(ALines."No.","Receipt No.");
        ALines.SETRANGE(ALines.Apply,TRUE);
        ALines.SETRANGE(ALines.Posted,FALSE);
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
            ErrDescText:='';
            ErrDescText:='The Charge %1 does not have a G/L Account code '+FORMAT(Charges.Code);
            FnBankErrors(BankRec.TransactionReferenceCode,BankRec.AccountNumber,ErrDescText);
            //ERROR('The Charge %1 does not have a G/L Account code',Charges.Code);
          END;
        
          GenJnl.VALIDATE(GenJnl."Account No.");
          GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"Bank Account";
          GenJnl."Bal. Account No.":=AHeader."Bank Code";
           ErrDescText:='The Student No '+Charges."G/L Account"+' GENJNL VALIDATION CHECK For Bal Acc3:'+AHeader."Bank Code";
         FnBankErrors(Charges."G/L Account",Charges."G/L Account",ErrDescText);
          GenJnl.VALIDATE(GenJnl."Bal. Account No.");
          GenJnl."Posting Date" := WORKDATE; //TODO
          GenJnl."Document No." := "Receipt No.";
          GenJnl.VALIDATE(GenJnl."Document No.");
          GenJnl.Description := Charges.Description + ' - ' + AHeader.Application;
          GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
          GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
          GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
          GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
          GenJnl."External Document No." := AHeader."Payment Document No.";
          GenJnl."Document Date" := AHeader."Payment Document Date";
       //TODO   GenJnl."Payment Mode" := AHeader."Payment Mode";
          GenJnl."Shortcut Dimension 1 Code":=AHeader."Campus Code";
       //TODO   GenJnl."Department Code":=AHeader."Department Code";
          GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        //TODO  GenJnl.VALIDATE(GenJnl."Department Code");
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

    procedure DeleteJournalLines()
    var
        GenSetup: Record "General Set-Up";
        GenJnl: Record "Gen. Journal Line";
    begin
        GenSetup.GET();

        GenJnl.RESET;
        GenJnl.SETRANGE(GenJnl."Journal Template Name",GenSetup."Receipt Journal Template Name");
        GenJnl.SETRANGE(GenJnl."Journal Batch Name",GenSetup."Receipt Jounal Batch Name");
        IF GenJnl.FIND('-') THEN
         GenJnl.DELETEALL;
    end;

    procedure PostJournalLines(var AppReceiptRec: Record "Application Receipt"): Boolean
    var
        BankLedger: Record "Bank Account Ledger Entry";
        LastEntry: Integer;
        TableNo: Integer;
        Custom_Log: Codeunit Custom_Log;
        Line: Integer;
        LineNo: Integer;
        GenJnlPost: Record "Gen. Journal Line";
        GenJnl: Record "Gen. Journal Line";
    begin
        WITH AppReceiptRec DO BEGIN
          BankLedger.RESET;
          IF BankLedger.FINDLAST() THEN
          LastEntry:=BankLedger."Entry No.";
           //Replication
           TableNo:=81;
           Custom_Log.Insert_Rec(TableNo,FORMAT(AHeader."Journal Template Name")+''+FORMAT(AHeader."Jounal Batch Name")+''+FORMAT(LineNo),'INS');

          GenJnlPost.RESET;
          GenJnlPost.SETRANGE(GenJnlPost."Journal Template Name",AHeader."Journal Template Name");
          GenJnlPost.SETRANGE(GenJnlPost."Journal Batch Name",AHeader."Jounal Batch Name");
          IF GenJnlPost.FIND('-') THEN BEGIN
          CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnl);
          //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnlPost);
          UpdateApplicationForm(AppReceiptRec); //Update after posting receipts
          END;

          CALCFIELDS("Exist in GL");
          IF "Exist in GL">0 THEN BEGIN
          CreateReceipt("Receipt No.");
          UpdateRecords(AppReceiptRec);
          GenJnlPost.DELETEALL;
          END;
        END;
    end;

    procedure UpdateApplicationForm(var AppReceiptRec: Record "Application Receipt")
    begin
        WITH AppReceiptRec DO BEGIN
         IF AppRec.GET(Application) THEN BEGIN
            AppRec."Receipt Slip No.":="Receipt No.";
            AppRec.Status := AppRec.Status::"Department Approved";
            AppRec.MODIFY;
         END;
        END;
    end;

    procedure CreateReceipt(var ReceiptNo: Code[20])
    var
        Successful: Boolean;
        Successful2: Boolean;
        ReceiptItems: Record "Receipt Items";
        Receipt: Record Receipt;
    begin
        Successful := FALSE;
        //CREATE RECEIPT HEADER
        AHeader.RESET;
        AHeader.SETRANGE(AHeader."Receipt No.",ReceiptNo);
        //rono-15/07/09
        IF AHeader.FIND('-') THEN BEGIN
        AHeader.CALCFIELDS(AHeader."Total Charges");
        Receipt.INIT;
        Receipt."Receipt No." := ReceiptNo; //changed from taking table no series
        //Receipt.VALIDATE(Receipt."Receipt No.");
        Receipt."Student No." := AHeader.Application;
        Receipt."Student Name" := AHeader."Applicant Name";
        Receipt.Date := WORKDATE;
        Receipt."Payment Mode" := AHeader."Payment Mode";
        Receipt.Amount := AHeader."Total Charges";
        Receipt."Transaction Date" := AHeader."Receipt Date";
        Receipt."Bank Slip/Cheque No" := AHeader."Payment Document No.";
        Receipt."Transaction Time":=TIME;
        Receipt."User ID" :=USERID ;
        Receipt."Campus Code" := AHeader.Campus;
        Receipt."Bank Code":=AHeader."Bank Code";//rono -24/07/09
        // := Programme;
        Receipt."Bank Slip Date":= AHeader."Payment Document Date";
        //Receipt."Bank Code 2":= AHeader."Bank Code";
        Receipt.Posted:=TRUE;
        Receipt.INSERT;

        IF Receipt.INSERT THEN
         Successful := TRUE
        ELSE
         Successful := FALSE;
        END;
        //END CREATE R.HEADER

        //CREATE RECEIPT LINES
        ALines.RESET;
        ALines.SETRANGE(ALines."No.",ReceiptNo);
        ALines.SETRANGE(ALines.Apply,TRUE);
        ALines.SETRANGE(ALines.Posted,FALSE);
        IF ALines.FIND('-') THEN BEGIN
         REPEAT
         ReceiptItems.INIT;
         //ReceiptItems."Receipt No" := Receipt."Receipt No.";
          ReceiptItems."Receipt No" := AHeader."Receipt No.";
         ReceiptItems."Transaction ID" := ALines.Application;
         ReceiptItems.Code := ALines."Charge ID";
         ReceiptItems."Reg. No":= ALines.Application;
         ReceiptItems."Student No." := ALines.Application;
         ReceiptItems.Description := ALines.Description;
         ReceiptItems.Amount := ALines.Amount;
         ReceiptItems.Programme:=  AHeader.Programme;
         ReceiptItems.Balance:=0;
         ReceiptItems.Campus := AHeader.Campus;
        IF ReceiptItems.INSERT THEN
         Successful2 := TRUE
        ELSE
         Successful2 := FALSE;

         UNTIL ALines.NEXT = 0;
        END;
        COMMIT;
    end;

    procedure UpdateRecords(var AppReceptRec: Record "Application Receipt")
    var
        Application: Record "Application Receipt";
    begin
        WITH AppReceptRec DO BEGIN
        ALines.RESET;
        ALines.SETRANGE(ALines.Application,Application);
        ALines.SETRANGE(ALines.Apply,TRUE);
        IF ALines.FIND('-') THEN BEGIN
         REPEAT
          ALines.Posted := TRUE;
          ALines.MODIFY;
         UNTIL ALines.NEXT = 0;
        END;

        //AHeader."Receipt No." := Receipt."Receipt No.";
        AHeader."Receipt Date" :=  WORKDATE;
        AHeader.Status := AHeader.Status::Posted;
        AHeader.Posted := TRUE;
        AHeader."Posted By":=USERID;
        AHeader.MODIFY;
        //EXIT(TRUE);

        END;
    end;
}

