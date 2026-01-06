report 51523251 "Post Bank Receipts - New"
{
    Permissions = TableData 21=rm;
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(BankReceipt;"Bank Integration Receipt")
        {
            DataItemTableView = SORTING(TransactionDate)
                                ORDER(Descending)
                                WHERE(Posted=FILTER(false),
                                      Select=FILTER(false),
                                      Scheduled=FILTER(false),
                                      Uploaded=FILTER(false),
                                      PaymentDate=FILTER(>'01-04-24'),
                                      AccountNumber=FILTER(<>'A'));
            RequestFilterFields = TransactionReferenceCode;

            trigger OnAfterGetRecord()
            var
                AppFeeChargeAmt: Decimal;
                CustLedg: Record "Cust. Ledger Entry";
                BankLedg: Record "Bank Account Ledger Entry";
            begin
                IF Cust.GET(AccountNumber) THEN BEGIN
                  IF Cust."Bill-to Customer No." <> '' THEN
                  IF Cust."Bill-to Customer No." <> AccountNumber THEN
                  CurrReport.SKIP;
                END;
                
                GeneralSetup.GET;
                SETFILTER(BankReceipt.TransactionDate,FORMAT(GeneralSetup."Allow Posting From")+'..'+FORMAT(GeneralSetup."Allow Posting To"));
                
                    CustLedg.RESET;
                    CustLedg.SETRANGE(CustLedg."Customer No.",PADSTR(BankReceipt.AccountNumber,20));
                    CustLedg.SETRANGE("External Document No.",BankReceipt.TransactionReferenceCode);
                    CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
                    IF CustLedg.FIND('-') THEN BEGIN
                      ErrDescText:='';
                      ErrDescText:='The customer ledger entries with External Document Reference' +FORMAT(BankReceipt.TransactionReferenceCode)+' already exists';
                      FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                
                        BankReceipt.Posted:=TRUE;
                        BankReceipt.PostedDate:=CustLedg."Posting Date";
                        BankReceipt.PostedBy:=CustLedg."User ID";
                        BankReceipt.MODIFY;
                      CurrReport.SKIP;
                    END;
                
                    BankLedg.RESET;
                    //BankLedg.SETRANGE(BankLedg."Customer No.",PADSTR(BankReceipt.AccountNumber,20));
                    BankLedg.SETRANGE("External Document No.",BankReceipt.TransactionReferenceCode);
                    BankLedg.SETRANGE(BankLedg.Reversed,FALSE);
                    IF BankLedg.FIND('-') THEN BEGIN
                      ErrDescText:='';
                      ErrDescText:='The Bank ledger entries with External Document Reference' +FORMAT(BankReceipt.TransactionReferenceCode)+' already exists';
                      FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                
                        BankReceipt.Posted:=TRUE;
                        BankReceipt.PostedDate:=BankLedg."Posting Date";
                        BankReceipt.PostedBy:=BankLedg."User ID";
                        BankReceipt.MODIFY;
                      CurrReport.SKIP;
                    END;
                
                    /*StudPayment.RESET;
                    StudPayment.SETRANGE("Cheque No",BankReceipt.TransactionReferenceCode);
                    StudPayment.SETRANGE("Student No.",PADSTR(BankReceipt.AccountNumber,20));
                    StudPayment.SETFILTER("Rcpt No.",%1,<>'');
                    StudPayment.SETRANGE("User ID",'KCAU\NAVSERVICE');
                    IF StudPayment.FIND('-') THEN BEGIN
                      ErrDescText:='';
                      ErrDescText:='The payment form with Reference' +FORMAT(BankReceipt.TransactionReferenceCode)+' already exists';
                      FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                
                        BankReceipt.Posted:=TRUE;
                        BankReceipt.PostedDate:=StudPayment."Transaction Date";
                        BankReceipt.PostedBy:=StudPayment."User ID";
                        BankReceipt.MODIFY;
                      CurrReport.SKIP;
                    END;*/
                
                    Receipt.RESET;
                    Receipt.SETRANGE(Posted,TRUE);
                    Receipt.SETRANGE("Student No.",PADSTR(BankReceipt.AccountNumber,20));
                    Receipt.SETRANGE("Bank Slip/Cheque No",BankReceipt.TransactionReferenceCode);
                    IF Receipt.FIND('-') THEN BEGIN
                      ErrDescText:='';
                      ErrDescText:='The receipt '+FORMAT(Receipt."Receipt No.")+' with Reference' +FORMAT(BankReceipt.TransactionReferenceCode)+' already exists';
                      FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                
                        BankReceipt.Posted:=TRUE;
                        BankReceipt.PostedDate:=Receipt.Date;
                        BankReceipt.PostedBy:=Receipt."User ID";
                        BankReceipt.MODIFY;
                      CurrReport.SKIP;
                    END;
                
                    ReceiptHeader.RESET;
                    ReceiptHeader.SETRANGE(Posted,TRUE);
                    ReceiptHeader.SETRANGE("Account No.",PADSTR(BankReceipt.AccountNumber,20));
                    ReceiptHeader.SETRANGE("Cheque No",BankReceipt.TransactionReferenceCode);
                    IF ReceiptHeader.FIND('-') THEN BEGIN
                      ErrDescText:='';
                      ErrDescText:='The receipt '+FORMAT(Receipt."Receipt No.")+' with Reference' +FORMAT(BankReceipt.TransactionReferenceCode)+' already exists';
                      FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                
                        BankReceipt.Posted:=TRUE;
                        BankReceipt.PostedDate:=Receipt.Date;
                        BankReceipt.PostedBy:=Receipt."User ID";
                        BankReceipt.MODIFY;
                      CurrReport.SKIP;
                    END;
                
                    //Post Customer Receipts and Student Billing
                   /*BankReceipt.RESET;
                    BankReceipt.SETFILTER(AccountNumber,'<>%1','A/*');
                    IF BankReceipt.FINDSET THEN BEGIN */
                      IF Cust.GET(PADSTR(AccountNumber,20)) AND (Cust."Customer Type"=Cust."Customer Type"::Customer) AND (Cust.Blocked=Cust.Blocked::" ")THEN BEGIN
                      PostCustReceipt(BankReceipt);
                      END ELSE
                      IF Cust.GET(PADSTR(AccountNumber,20)) AND (Cust."Customer Type"=Cust."Customer Type"::Student) AND (Cust.Blocked=Cust.Blocked::" ")THEN BEGIN
                      PostBilling(BankReceipt);
                      PostBankFn(BankReceipt);
                      END ELSE BEGIN
                      ErrDescText:='';
                      ErrDescText:='The Student No '+AccountNumber+' does not exists or it is blocked';
                      FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
                      END;
                    //END;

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
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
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
        NoSeriesMgt: Codeunit NoSeriesManagement;
        AppReceiptLine: Record "Application Receipt Lines";
        RecePhoneNo: Text[100];
        CourseReg: Record "Course Registration";
        StudPayment: Record "Student Payments";

    local procedure "******Post Receipt Billing************"()
    begin
    end;

    procedure PostBilling(var BankIntegrationReceipt: Record "Bank Integration Receipt")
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
        WITH BankIntegrationReceipt DO BEGIN
        
        IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN  BEGIN
          IF Cust."Customer Type" = Cust."Customer Type"::Customer THEN
            CurrReport.SKIP;
        
        Cust.TESTFIELD(Cust."Global Dimension 1 Code");
        
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",BankIntegrationReceipt.AccountNumber);
        StudentCharges.SETRANGE(StudentCharges.Reversed,FALSE);
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        REPEAT
        IF ((StudentCharges.Programme<>'GRADUATION') /*AND (NOT StudentCharges."Tuition Fee")*/) THEN BEGIN
          IF Cust.GET(BankIntegrationReceipt.AccountNumber)  THEN BEGIN
        
             IF StudentCharges.Code = '' THEN BEGIN
               ErrDescText:='';
               ErrDescText:='The Student Charges '+FORMAT(StudentCharges."Transacton ID")+' For Student' +FORMAT(StudentCharges."Student No.")+'in Semester' +FORMAT(StudentCharges.Semester)+'does not exists';
               CurrReport.SKIP;
            END;
        
            IF Cust."Government Sponsored?" THEN BEGIN
             IF NOT StudentCharges."Tuition Fee" AND (StudentCharges.Amount=0)THEN BEGIN
               ErrDescText:='';
               ErrDescText:='Tution Fee '+FORMAT(StudentCharges."Transacton ID")+' For Student' +FORMAT(StudentCharges."Student No.")+' does not exists';
              // FnBankErrors('',BankReceipt.AccountNumber,ErrDescText);
               CurrReport.SKIP;
             END;
                /*ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description);*/ //JKN 14 April 2020
            END
            ELSE BEGIN
              IF  (StudentCharges.Amount=0)THEN BEGIN
                ErrDescText:='';
                ErrDescText:='Student Charges'+FORMAT(StudentCharges."Transacton ID")+' Cannot have 0 Amount' +FORMAT(StudentCharges.Description);
                FnBankErrors(FORMAT(BankReceipt.TransactionReferenceCode),BankReceipt.AccountNumber,ErrDescText);
                CurrReport.SKIP;
              END;
              /*ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description);*/ //JKN 14 April 2020
            END;
        
          IF UserSetup.GET(USERID) THEN BEGIN //Added on the 27th June 2020
          IF StudentCharges.Date < UserSetup."Allow Posting From" THEN BEGIN
                  ErrDescText:='';
                  ErrDescText:='Student Charges '+FORMAT(StudentCharges."Transacton ID")+' of '+FORMAT(StudentCharges.Description)+' and date '+FORMAT(StudentCharges.Date)+
                  ' is not within the allowed posting period. Allowed Period is '+FORMAT(UserSetup."Allow Posting From")+' to '+FORMAT(UserSetup."Allow Posting To" );
                  FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                  CurrReport.SKIP;
          END;
          END;
          END;
        END;
        UNTIL StudentCharges.NEXT=0;
        
        /*IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
        EXIT;
        END;*/////JKN 14 April 2020
        END;
        
        
        IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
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
        StudentCharges.SETRANGE(StudentCharges."Student No.",BankIntegrationReceipt.AccountNumber);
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
        GenJnl."Posting Date":= StudentCharges.Date;  ///TransDate;//WorkDate; JKN 7th June 2020 ---Changed back on 23rd June
        
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        //
        IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":=BankReceipt.AccountNumber;
        END;
        
         ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        GenJnl.Amount:=StudentCharges.Amount;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=StudentCharges.Description;
       //todo GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
        IF ExamsByUnit.GET(StudentCharges.Programme,StudentCharges.Stage,ExamsByUnit."Unit Code",StudentCharges.Semester,
        StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByUnit."G/L Account";
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                    (StudentCharges.Charge = TRUE) THEN BEGIN
        IF Charges.GET(StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=Charges."G/L Account";
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        END;
        
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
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
    //todo    GenJnl."Department Code":=StudentCharges.Department;
    //todo    GenJnl.VALIDATE(GenJnl."Department Code");
        DeptCode:=StudentCharges.Department;
        IF GenJnl.Amount<>0 THEN
        GenJnl.INSERT;
        
        //Distribute Money
        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
        Stages.TESTFIELD(Stages."Distribution Account");
        //StudentCharges.TESTFIELD(StudentCharges.Distribution);
        IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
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
         ErrDescText:='The Student No '+AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        GenJnl."Account No.":=GenSetUp."Pre-Payment Account";
        GenJnl.Amount:=StudentCharges.Amount * (StudentCharges.Distribution/100);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Fee Distribution';
      //todo  GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
        
        GenJnl."Shortcut Dimension 2 Code":=StudentCharges.Programme;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Shortcut Dimension 1 Code":=Cust."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        StudentCharges.CALCFIELDS(StudentCharges.Department);
      //todo  GenJnl."Department Code":=DeptCode;
       //todo GenJnl.VALIDATE(GenJnl."Department Code");
        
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
        //todo GrnLine."Reg. ID":=GenJnl."Reg. ID";
        //todo GrnLine."Payment Mode":=GenJnl."Payment Mode";
        //todo GrnLine."Charge Code":=GenJnl."Charge Code";
        //todo GrnLine."Recovery Priority":=GenJnl."Recovery Priority";
        //todo GrnLine."Journal UserID":=GenJnl."Journal UserID";
        //todo StudentCharges.CALCFIELDS(StudentCharges.Department);
        //todo GrnLine."Department Code":=DeptCode;
        //todo GrnLine.VALIDATE(GrnLine."Department Code");
        IF GrnLine.Amount<>0 THEN
        GrnLine.INSERT(TRUE);
        
        
        //window.OPEN('Posting:,#1######################');
        //window.UPDATE(1,GenJnl."Line No.");
        //GLPosting.RUN(GenJnl);
        //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl); JKN 14th April 2020
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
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

    local procedure PostBankFn(var BankIntegrationReceipt: Record "Bank Integration Receipt")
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
        BankIntSetup: Record "Bank Integration Setup";
        AppFormHead: Record "Application Form Header";
    begin
        WITH BankIntegrationReceipt DO BEGIN

        IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN  BEGIN
        Cust.TESTFIELD(Cust."Global Dimension 1 Code");
        DIM1:=Cust."Global Dimension 1 Code";

        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.",BankIntegrationReceipt.AccountNumber);
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;

        StudentPayments.INIT;
        StudentPayments."Student No.":=BankIntegrationReceipt.AccountNumber;
        StudentPayments."Payment Mode":=StudentPayments."Payment Mode"::Mpesa;
        StudentPayments."Cheque No":=BankIntegrationReceipt.TransactionReferenceCode;
        StudentPayments."Payment By":=BankIntegrationReceipt.AccountName;
        StudentPayments."Bank Slip Date":=DT2DATE(BankIntegrationReceipt.TransactionDate);
        StudentPayments."Transaction Date":=DT2DATE(BankIntegrationReceipt.TransactionDate);

         BankIntSetup.RESET;
         BankIntSetup.SETRANGE("Institution Code",BankIntegrationReceipt.InstitutionCode);
         IF BankIntSetup.FINDFIRST THEN
           StudentPayments."Bank No.":=BankIntSetup.BankCode;

        ProgSem.RESET;
        ProgSem.SETRANGE(ProgSem.Current,TRUE);
        ProgSem.SETRANGE(ProgSem.Campus,Cust."Global Dimension 1 Code");
        ProgSem.SETRANGE(ProgSem."Programme Code",Cust."Global Dimension 2 Code");
        IF ProgSem.FIND('-') THEN
        StudentPayments.Semester:=ProgSem.Semester;

        StudentPayments."User ID":=USERID;
        StudentPayments.INSERT;
        COMMIT;

        StudentPayments."Amount to pay":=BankIntegrationReceipt.TotalAmount;
        StudentPayments.MODIFY;

        WITH StudentPayments DO BEGIN

        LastRegNo:='';
        TotalApplied:=0;

        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
     //todo   CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
        CustLedg.SETRANGE(CustLedg.Open,TRUE);
        CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
        IF CustLedg.FIND('-') THEN BEGIN
        REPEAT
      //todo  TotalApplied:=TotalApplied+CustLedg."Amount Applied";
        UNTIL CustLedg.NEXT = 0;
        END;

        IF "Amount to pay" <> TotalApplied THEN BEGIN
        OverPaid:=TRUE; //JKN 14 April 2020
        END;

        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;

        GenSetUp.GET();

        Cust.Status:=Cust.Status::Current;
        Cust.MODIFY;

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
          FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
        CurrReport.SKIP;

        END;
        END;

        BankIntegrationReceipt.Scheduled:=TRUE;
        BankIntegrationReceipt.MODIFY;

        GenSetUp.GET();
        GenSetUp.TESTFIELD(GenSetUp."Receipt Nos.");
        "No.Series".RESET;
        "No.Series".SETRANGE("No.Series"."Series Code",GenSetUp."Receipt Nos.");
        "No.Series".SETFILTER("No.Series"."Starting Date",'<=%1',20240211D);
        IF "No.Series".FIND('+') THEN BEGIN
        LastReceiptNo:=INCSTR("No.Series"."Last No. Used" );
        "No.Series"."Last No. Used":=LastReceiptNo;
        "No.Series".MODIFY;
        END;

        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=LastReceiptNo;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        GenJnl."Account No.":="Student No.";
        GenJnl.Amount:= "Amount to pay"*-1;
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl."External Document No.":=TransactionReferenceCode;//JKN 5th Aug 2024

        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
      //todo  CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
        CustLedg.SETRANGE(CustLedg.Open,TRUE);
        CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
        IF CustLedg.FIND('-') THEN
          GenJnl.Description:=CustLedg.Description
          ELSE
        GenJnl.Description:='Receipt-'+TransactionReferenceCode;

        GenJnl."Shortcut Dimension 1 Code":=DIM1;
        GenJnl.INSERT;


        ReceiptItems.INIT;
        ReceiptItems."Receipt No":=LastReceiptNo;

        IF "Amount to pay" <> TotalApplied THEN BEGIN
          ReceiptItems.Code:='OP';
          ReceiptItems.Description:='Over payment';
        END ELSE BEGIN
        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
     //todo   CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
        CustLedg.SETRANGE(CustLedg.Open,TRUE);
        CustLedg.SETRANGE(CustLedg.Reversed,FALSE);
        IF CustLedg.FIND('-') THEN BEGIN

         StudentCharges.RESET;
         StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
         IF StudentCharges.GET(CustLedg."Document No.","Student No.") THEN BEGIN
         ReceiptItems.Code:=StudentCharges.Code;
         ReceiptItems.Description:=StudentCharges.Description;
         END;
        END;
        END;
        ReceiptItems.Amount:="Amount to pay";
        ReceiptItems."Reg. No":=LastRegNo;
        IF Cust.GET("Student No.") THEN
        ReceiptItems.Campus := Cust."Global Dimension 1 Code";

        IF NOT ReceiptItems2.GET(ReceiptItems."Receipt No",ReceiptItems."Uniq No 2",ReceiptItems."Transaction ID",ReceiptItems.Description,ReceiptItems."Line No") THEN
        ReceiptItems.INSERT;

        //Bank
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":="Transaction Date";
        GenJnl."Document No.":=LastReceiptNo;
        GenJnl."External Document No.":="Cheque No";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='CASH RECEI';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"Bank Account";
        GenJnl."Account No.":="Bank No.";
        GenJnl.Amount:="Amount to pay";
        ErrDescText:='The Student No '+BankReceipt.AccountNumber+' GENJNL VALIDATION CHECK';
         FnBankErrors(BankReceipt.TransactionReferenceCode,AccountNumber,ErrDescText);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=Cust.Name;
        GenJnl.INSERT;

        StudentPayments."Rcpt No.":=LastReceiptNo;
        StudentPayments."KCA Receipt No":=LastReceiptNo;
        StudentPayments.MODIFY;//JKN 5th Aug 2024

        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnl);
         BankIntegrationReceipt.Posted:=TRUE;
         BankIntegrationReceipt.PostedDate:=WORKDATE;
         BankIntegrationReceipt.PostedBy:=USERID;
         BankIntegrationReceipt.MODIFY;

              Receipt.INIT;
              Receipt."Receipt No.":=LastReceiptNo;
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
              Receipt."Bank Slip/Cheque No":=BankIntegrationReceipt.TransactionReferenceCode;
              Receipt.Semester:=Semester;
              Receipt.Posted:=TRUE;
              Receipt.INSERT;

          //Send SMS Alert on Receipt of Money
          IF BankIntegrationReceipt.Posted THEN BEGIN
            IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN
            RecePhoneNo:=Cust."Phone No."
            ELSE
            IF AppFormHead.GET(BankIntegrationReceipt.AccountNumber) THEN
            RecePhoneNo:=AppFormHead."Telephone No. 1";

          IF RecePhoneNo <> '' THEN
          SendSMS(BankIntegrationReceipt.AccountNumber,RecePhoneNo,BankIntegrationReceipt.TotalAmount,BankIntegrationReceipt.PaymentDate);
          END;

        END;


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
           ClassAllowance."Posting Date":=TODAY;
           ClassAllowance."No. Series":=GenSetUp."Class Allowance Nos";
           ClassAllowance.INSERT; ///JKN Removed for Posting Past Receipts
    end;

    local procedure "******Post Receipt Billing End*********"()
    begin
    end;

    local procedure FnBankErrors(MpesaRefNo: Text[50];StudentNo: Code[30];ErrorText: Text[200])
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

    local procedure "******Post Customer Receipts*********"()
    begin
    end;

    procedure PostCustReceipt(var BankIntegrationReceipt: Record "Bank Integration Receipt")
    var
        BankIntSetup: Record "Bank Integration Setup";
    begin
        WITH BankIntegrationReceipt DO BEGIN

          BankIntSetup.RESET;
          BankIntSetup.SETRANGE(BankIntSetup."Institution Code",BankIntegrationReceipt.InstitutionCode);
          IF BankIntSetup.FINDLAST THEN
             BankIntMngt.FnPostCustReceipt(BankIntegrationReceipt,BankIntSetup.BankCode);
        END;
    end;

    local procedure SendSMS(var StudentNo: Code[30];var PhoneNo: Text[100];var ReceiptAmnt: Decimal;var ReceiptDate: Date)
    var
        MobilePhoneNo: Text;
        MessageText: Text;
        SMSWebService: Codeunit "51523043";
    begin
        /* To finalize Testing
          MobilePhoneNo:=PhoneNo;
          MessageText:='Dear Client, we have received your payment of KES'+FORMAT(ReceiptAmnt)+' has been received for Account No.'+StudentNo+' on '+FORMAT(ReceiptDate)+'This is a test sms';
        
          IF (MobilePhoneNo <> '') AND (MessageText <> '') THEN
          IF NOT SMSWebService.SendSMS(MobilePhoneNo,MessageText) THEN;*/

    end;
}

