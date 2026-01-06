

report 51523224 "Post Bank Receipt"
{
    Permissions = TableData 21 = rm;
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(BankReceipt; "Bank Integration Receipt")
        {
            /*  DataItemTableView = SORTING(TransactionDate)
                                 ORDER(Descending)
                                 WHERE(Posted = FILTER(false),
                                       Select = FILTER(false),
                                       Scheduled = FILTER(false),
                                       Uploaded = FILTER(false),
                                       PaymentDate = FILTER(> 01-04-24)); *///TODO
            RequestFilterFields = TransactionReferenceCode;

            trigger OnAfterGetRecord()
            var
                AppFeeChargeAmt: Decimal;
            begin
                //Added JKN to post receipts per programme
                /*IF Prog.GET(Cust."Global Dimension 2 Code") AND (Prog."Programme Level"=Prog."Programme Level"::Diploma) THEN
                  CurrReport.SKIP;*/
                //MESSAGE(FORMAT(AHeader.Application));
                IF Cust.GET(AccountNumber) THEN BEGIN

                    IF Cust."Bill-to Customer No." <> '' THEN
                        IF Cust."Bill-to Customer No." <> AccountNumber THEN
                            CurrReport.SKIP;

                    /*CourseReg.RESET;
                    CourseReg.SETRANGE("Student No.",AccountNumber);
                    CourseReg.SETRANGE(Posted,FALSE);
                    CourseReg.SETRANGE(Reversed,FALSE);
                    CourseReg.SETRANGE(Semester,'TRIM1 24');
                    CourseReg.SETFILTER("Total Billed",'<=%1',0);
                    IF CourseReg.FINDFIRST THEN
                      CurrReport.SKIP;*/
                END;
                //IF AccountNumber = '24/*' THEN
                //CurrReport.SKIP;

                GeneralSetup.GET;
                SETFILTER(BankReceipt.TransactionDate, FORMAT(GeneralSetup."Allow Posting From") + '..' + FORMAT(GeneralSetup."Allow Posting To"));

                Receipt.RESET;
                Receipt.SETRANGE(Posted, TRUE);
                Receipt.SETRANGE("Student No.", PADSTR(BankReceipt.AccountNumber, 20));
                Receipt.SETRANGE("Bank Slip/Cheque No", BankReceipt.TransactionReferenceCode);
                IF Receipt.FIND('-') THEN BEGIN
                    ErrDescText := '';
                    ErrDescText := 'The receipt ' + FORMAT(Receipt."Receipt No.") + ' with Reference' + FORMAT(BankReceipt.TransactionReferenceCode) + ' already exists';
                    FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);

                    BankReceipt.Posted := TRUE;
                    BankReceipt.PostedDate := Receipt.Date;
                    BankReceipt.PostedBy := Receipt."User ID";
                    BankReceipt.MODIFY;

                    CurrReport.SKIP;
                END;

                ReceiptHeader.RESET;
                ReceiptHeader.SETRANGE(Posted, TRUE);
                ReceiptHeader.SETRANGE("Account No.", PADSTR(BankReceipt.AccountNumber, 20));
                ReceiptHeader.SETRANGE("Cheque No", BankReceipt.TransactionReferenceCode);
                IF ReceiptHeader.FIND('-') THEN BEGIN
                    ErrDescText := '';
                    ErrDescText := 'The receipt ' + FORMAT(Receipt."Receipt No.") + ' with Reference' + FORMAT(BankReceipt.TransactionReferenceCode) + ' already exists';
                    FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);

                    BankReceipt.Posted := TRUE;
                    BankReceipt.PostedDate := Receipt.Date;
                    BankReceipt.PostedBy := Receipt."User ID";
                    BankReceipt.MODIFY;

                    CurrReport.SKIP;
                END;

                AHeader.RESET;
                AHeader.SETRANGE(Posted, TRUE);
                AHeader.SETRANGE(Application, PADSTR(BankReceipt.AccountNumber, 20));
                AHeader.SETRANGE("Payment Document No.", BankReceipt.TransactionReferenceCode);
                IF AHeader.FIND('-') THEN BEGIN
                    ErrDescText := '';
                    ErrDescText := 'The application receipt ' + FORMAT(AHeader."Receipt No.") + ' with Reference' + FORMAT(BankReceipt.TransactionReferenceCode) + ' already exists';
                    FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);

                    BankReceipt.Posted := TRUE;
                    BankReceipt.PostedDate := AHeader."Payment Document Date";
                    BankReceipt.PostedBy := AHeader."Posted By";
                    BankReceipt.MODIFY;

                    CurrReport.SKIP;
                END;

                //Post Customer Receipts and Student Billing
                BankReceipt.SETFILTER(AccountNumber, '<>%1', 'A/*');
                IF BankReceipt.FINDSET THEN BEGIN
                    IF Cust.GET(PADSTR(BankReceipt.AccountNumber, 20)) AND (Cust."Customer Type" = Cust."Customer Type"::Customer) AND (Cust.Blocked = Cust.Blocked::" ") THEN BEGIN
                        PostCustReceipt(BankReceipt);
                    END ELSE
                        IF Cust.GET(PADSTR(BankReceipt.AccountNumber, 20)) AND (Cust."Customer Type" = Cust."Customer Type"::Student) AND (Cust.Blocked = Cust.Blocked::" ") THEN BEGIN
                            PostBilling(BankReceipt);
                            PostBankFn(BankReceipt);
                        END ELSE BEGIN
                            ErrDescText := '';
                            ErrDescText := 'The Student No ' + BankReceipt.AccountNumber + ' does not exists or it is blocked';
                            FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                        END;
                END;

                //Post Application Receipts
                BankReceipt.SETFILTER(AccountNumber, '%1', 'A/*');
                IF BankReceipt.FINDSET THEN BEGIN
                    IF AppRec.GET(PADSTR(BankReceipt.AccountNumber, 20)) THEN BEGIN
                        //Check if Application Fee for same Application has been paid - Added 4th May 2024
                        AppFeeChargeAmt := 0;
                        IF Prog.GET(AppRec."First Choice Course") THEN BEGIN
                            Charges.RESET;
                            Charges.SETRANGE("Programme Level", Prog."Programme Level");
                            Charges.SETRANGE("Charge Type", Charges."Charge Type"::"Application Fee");
                            IF Charges.FIND('-') THEN BEGIN
                                AppFeeChargeAmt := Charges.Amount;

                                IF BankReceipt.PaymentAmount <> AppFeeChargeAmt THEN
                                    AppFeeChargeAmt := BankReceipt.PaymentAmount;

                                /*AppRecs.RESET;
                                AppRecs.SETRANGE(Posted,TRUE);
                                AppRecs.SETRANGE(AppRecs.Application,BankReceipt.AccountNumber);
                                AppRecs.CALCSUMS(Amount);
                                IF AppRecs.Amount >=AppFeeChargeAmt THEN BEGIN
                                  ErrDescText:='';
                                  ErrDescText:='Application Fee for Application No %1'+FORMAT(BankReceipt.AccountNumber)+' has been posted with Receipt No%2'+FORMAT(AppRec."Receipt Slip No.");
                                  FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                                  CurrReport.SKIP;
                                END;*/// Remove condition to by-pass overpayment using application number
                            END;
                        END;
                        //******************

                        IF AppRec."Receipt Slip No." = '' THEN BEGIN
                            IF AppRec."First Choice Course" = '' THEN BEGIN
                                ErrDescText := '';
                                ErrDescText := 'First choice Course cannot  be empty' + FORMAT(AppRec."Student No");
                                FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                                CurrReport.SKIP;
                            END ELSE
                                CreateApplicationReceipt(BankReceipt.AccountNumber, BankReceipt.TransactionReferenceCode);
                        END ELSE IF AHeader.GET(AppRec."Receipt Slip No.") AND (AHeader.Posted) THEN BEGIN
                            BankReceipt.Posted := TRUE;
                            BankReceipt.PostedDate := AHeader."Receipt Date";
                            BankReceipt.PostedBy := USERID;
                            BankReceipt.MODIFY;
                        END ELSE IF AHeader.GET(AppRec."Receipt Slip No.") AND (NOT AHeader.Posted) THEN BEGIN
                            DeleteJournalLines;
                            CreateGLEntries(AHeader, AppRec."Receipt Slip No.");
                        END ELSE BEGIN
                            ErrDescText := '';
                            ErrDescText := 'The Application No ' + BankReceipt.AccountNumber + ' Can not be Posted, kindly check on it Manually';
                            FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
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
        CustPostGroup: Record 92;
        window: Dialog;
        //TODO GLPosting: Codeunit 12;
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
        BankAcc: Record 270;
        BankRec: Record 270;
        StudentPayments: Record "Student Payments";
        ProgSem: Record "Programme Semesters";
        DeptCode: Code[20];
        UserSetup: Record "User Setup";
    begin
        WITH BankIntegrationReceipt DO BEGIN

            IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN

                IF Cust."Customer Type" = Cust."Customer Type"::Customer THEN
                    CurrReport.SKIP;

                Cust.TESTFIELD(Cust."Global Dimension 1 Code");

                StudentCharges.RESET;
                StudentCharges.SETRANGE(StudentCharges."Student No.", BankIntegrationReceipt.AccountNumber);
                StudentCharges.SETRANGE(StudentCharges.Reversed, FALSE);
                StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                IF StudentCharges.FIND('-') THEN BEGIN
                    REPEAT
                        IF ((StudentCharges.Programme <> 'GRADUATION') /*AND (NOT StudentCharges."Tuition Fee")*/) THEN BEGIN
                            IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN

                                IF StudentCharges.Code = '' THEN BEGIN
                                    ErrDescText := '';
                                    ErrDescText := 'The Student Charges ' + FORMAT(StudentCharges."Transacton ID") + ' For Student' + FORMAT(StudentCharges."Student No.") + 'in Semester' + FORMAT(StudentCharges.Semester) + 'does not exists';
                                    CurrReport.SKIP;
                                END;

                                /* IF Cust."Government Sponsered?" THEN BEGIN
                                    IF NOT StudentCharges."Tuition Fee" AND (StudentCharges.Amount = 0) THEN BEGIN
                                        ErrDescText := '';
                                        ErrDescText := 'Tution Fee ' + FORMAT(StudentCharges."Transacton ID") + ' For Student' + FORMAT(StudentCharges."Student No.") + ' does not exists';
                                        // FnBankErrors('',BankReceipt.AccountNumber,ErrDescText);
                                        CurrReport.SKIP;
                                    END;
                                    /*ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description); //JKN 14 April 2020
                                END
                                ELSE BEGIN
                                    IF (StudentCharges.Amount = 0) THEN BEGIN
                                        ErrDescText := '';
                                        ErrDescText := 'Student Charges' + FORMAT(StudentCharges."Transacton ID") + ' Cannot have 0 Amount' + FORMAT(StudentCharges.Description);
                                        FnBankErrors(FORMAT(BankReceipt.TransactionReferenceCode), BankReceipt.AccountNumber, ErrDescText);
                                        CurrReport.SKIP;
                                    END;
                                    /*ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description); //JKN 14 April 2020
                                END; *///TODO

                                IF UserSetup.GET(USERID) THEN BEGIN //Added on the 27th June 2020
                                    IF StudentCharges.Date < UserSetup."Allow Posting From" THEN BEGIN
                                        ErrDescText := '';
                                        ErrDescText := 'Student Charges ' + FORMAT(StudentCharges."Transacton ID") + ' of ' + FORMAT(StudentCharges.Description) + ' and date ' + FORMAT(StudentCharges.Date) +
                                        ' is not within the allowed posting period. Allowed Period is ' + FORMAT(UserSetup."Allow Posting From") + ' to ' + FORMAT(UserSetup."Allow Posting To");
                                        FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                                        CurrReport.SKIP;
                                    END;
                                END;
                            END;
                        END;
                    UNTIL StudentCharges.NEXT = 0;

                    /*IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
                    EXIT;
                    END;*/////JKN 14 April 2020
                END;


                IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
                    //Cust.Status:=Cust.Status::Current;
                    //Cust.MODIFY;
                END;


                GenJnl.RESET;
                GenJnl.SETRANGE("Journal Template Name", 'SALES');
                GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                GenJnl.DELETEALL;

                GenSetUp.GET();

                //Charge Student if not charged
                StudentCharges.RESET;
                StudentCharges.SETRANGE(StudentCharges."Student No.", BankIntegrationReceipt.AccountNumber);
                StudentCharges.SETRANGE(StudentCharges.Reversed, FALSE);
                StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                IF StudentCharges.FIND('-') THEN BEGIN

                    REPEAT

                        DueDate := StudentCharges.Date;
                        IF Sems.GET(StudentCharges.Semester) THEN BEGIN
                            IF Sems.From <> 0D THEN BEGIN
                                IF Sems.From > DueDate THEN
                                    DueDate := Sems.From;
                            END;
                        END;



                        GenJnl.INIT;
                        GenJnl."Line No." := GenJnl."Line No." + 10000;
                        GenJnl."Posting Date" := StudentCharges.Date;  ///TransDate;//WorkDate; JKN 7th June 2020 ---Changed back on 23rd June

                        GenJnl."Document No." := StudentCharges."Transacton ID";
                        GenJnl.VALIDATE(GenJnl."Document No.");
                        GenJnl."Journal Template Name" := 'SALES';
                        GenJnl."Journal Batch Name" := 'STUD PAY';
                        GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                        //
                        IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
                            IF Cust."Bill-to Customer No." <> '' THEN
                                GenJnl."Account No." := Cust."Bill-to Customer No."
                            ELSE
                                GenJnl."Account No." := BankReceipt.AccountNumber;
                        END;

                        GenJnl.Amount := StudentCharges.Amount;
                        GenJnl.VALIDATE(GenJnl."Account No.");
                        GenJnl.VALIDATE(GenJnl.Amount);
                        GenJnl.Description := StudentCharges.Description;
                        //TODO  GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                        GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                        IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                           (StudentCharges.Charge = FALSE) THEN BEGIN
                            GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                            CReg.RESET;
                            CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                            CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                            CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                            IF CReg.FIND('-') THEN BEGIN
                                IF CReg."Register for" = CReg."Register for"::Stage THEN BEGIN
                                    Stages.RESET;
                                    Stages.SETRANGE(Stages."Programme Code", CReg.Programme);
                                    Stages.SETRANGE(Stages.Code, CReg.Stage);
                                    IF Stages.FIND('-') THEN BEGIN
                                        IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units" = FALSE) THEN BEGIN
                                            CReg.CALCFIELDS(CReg."Units Taken");
                                            IF CReg.Modules <> CReg."Units Taken" THEN BEGIN
                                                //ERROR('Units Taken must be equal to the no of modules registered for.');
                                            END;
                                        END;
                                    END;
                                END;

                                CReg.Posted := TRUE;
                                CReg.MODIFY;
                            END;


                        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                                    (StudentCharges.Charge = FALSE) THEN BEGIN
                            GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                            CReg.RESET;
                            CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                            CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                            CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                            IF CReg.FIND('-') THEN BEGIN
                                CReg.Posted := TRUE;
                                CReg.MODIFY;
                            END;



                        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                            IF ExamsByStage.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Semester, StudentCharges.Code) THEN
                                GenJnl."Bal. Account No." := ExamsByStage."G/L Account";

                        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
                            IF ExamsByUnit.GET(StudentCharges.Programme, StudentCharges.Stage, ExamsByUnit."Unit Code", StudentCharges.Semester,
                            StudentCharges.Code) THEN
                                GenJnl."Bal. Account No." := ExamsByUnit."G/L Account";

                        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                                    (StudentCharges.Charge = TRUE) THEN BEGIN
                            IF Charges.GET(StudentCharges.Code) THEN
                                GenJnl."Bal. Account No." := Charges."G/L Account";
                        END;


                        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                            IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                            END;

                        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                            IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                            END;
                        END;

                        GenJnl."Shortcut Dimension 2 Code" := StudentCharges.Programme;
                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                        GenJnl."Due Date" := DueDate;
                        GenJnl.VALIDATE(GenJnl."Due Date");
                        GenJnl."Shortcut Dimension 1 Code" := Cust."Global Dimension 1 Code";
                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                        DeptCode := '';
                        StudentCharges.CALCFIELDS(StudentCharges.Department);
                        //TODO  GenJnl."Department Code" := StudentCharges.Department;
                        //TODO  GenJnl.VALIDATE(GenJnl."Department Code");
                        DeptCode := StudentCharges.Department;
                        IF GenJnl.Amount <> 0 THEN
                            GenJnl.INSERT;

                        //Distribute Money
                        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                            IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                                    Stages.TESTFIELD(Stages."Distribution Account");
                                    //StudentCharges.TESTFIELD(StudentCharges.Distribution);
                                    IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
                                        CustPostGroup.GET(Cust."Customer Posting Group");

                                        GenJnl.INIT;
                                        GenJnl."Line No." := GenJnl."Line No." + 10000;
                                        GenJnl."Posting Date" := StudentCharges.Date;//TransDate;//TODAY; JKN 7th June 2020 ---Changed back on 23rd June
                                        GenJnl."Document No." := StudentCharges."Transacton ID";
                                        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                        GenJnl.VALIDATE(GenJnl."Document No.");
                                        GenJnl."Journal Template Name" := 'SALES';
                                        GenJnl."Journal Batch Name" := 'STUD PAY';
                                        GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                        GenJnl."Account No." := GenSetUp."Pre-Payment Account";
                                        GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                        GenJnl.VALIDATE(GenJnl."Account No.");
                                        GenJnl.VALIDATE(GenJnl.Amount);
                                        GenJnl.Description := 'Fee Distribution';
                                        //TODO GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                                        GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                        GenJnl."Bal. Account No." := Stages."Distribution Account";
                                        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                            IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                                GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                            END;

                                        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                            IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                                GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                            END;
                                        END;

                                        GenJnl."Shortcut Dimension 2 Code" := StudentCharges.Programme;
                                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                        GenJnl."Shortcut Dimension 1 Code" := Cust."Global Dimension 1 Code";
                                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                        StudentCharges.CALCFIELDS(StudentCharges.Department);
                                        //TODO  GenJnl."Department Code" := DeptCode;
                                        //TODO GenJnl.VALIDATE(GenJnl."Department Code");

                                        //if StudentCharges."Transaction Type"=StudentCharges."Transaction Type"::Charges then
                                        IF GenJnl.Amount <> 0 THEN
                                            GenJnl.INSERT;

                                    END;
                                END;
                            END;
                        END;
                        //End Distribution


                        StudentCharges.Recognized := TRUE;
                        StudentCharges.MODIFY;
                    UNTIL StudentCharges.NEXT = 0;

                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'General');
                    GenJnl.SETRANGE("Journal Batch Name", 'QUEU');
                    IF GenJnl.FIND('+') THEN
                        LineNo := GenJnl."Line No.";





                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    IF GenJnl.FIND('-') THEN BEGIN
                        REPEAT

                            //BKK
                            LineNo := LineNo + 1;
                            GrnLine.INIT;
                            GrnLine."Journal Template Name" := 'General';
                            GrnLine."Journal Batch Name" := 'QUEU';
                            GrnLine."Line No." := LineNo;
                            GrnLine."Account Type" := GenJnl."Account Type";
                            GrnLine."Account No." := GenJnl."Account No.";
                            GrnLine."Posting Date" := GenJnl."Posting Date";
                            GrnLine."Document Type" := GenJnl."Document Type";
                            GrnLine."Document No." := GenJnl."Document No.";
                            GrnLine.Description := GenJnl.Description;
                            GrnLine."VAT %" := GenJnl."VAT %";
                            GrnLine."Bal. Account No." := GenJnl."Bal. Account No.";
                            GrnLine."Currency Code" := GenJnl."Currency Code";
                            GrnLine.Amount := GenJnl.Amount;
                            GrnLine."Debit Amount" := GenJnl."Debit Amount";
                            GrnLine."Credit Amount" := GenJnl."Credit Amount";
                            GrnLine."Shortcut Dimension 1 Code" := GenJnl."Shortcut Dimension 1 Code";
                            GrnLine."Shortcut Dimension 2 Code" := GenJnl."Shortcut Dimension 2 Code";
                            GrnLine."Applies-to Doc. Type" := GenJnl."Applies-to Doc. Type";
                            GrnLine."Applies-to Doc. No." := GenJnl."Applies-to Doc. No.";
                            GrnLine."Bal. Account Type" := GenJnl."Bal. Account Type";
                            // GrnLine."Reg. ID" := GenJnl."Reg. ID";//TODO
                            // GrnLine."Payment Mode" := GenJnl."Payment Mode";//TODO
                            // GrnLine."Charge Code" := GenJnl."Charge Code";//TODO
                            // GrnLine."Recovery Priority" := GenJnl."Recovery Priority";//TODO
                            // GrnLine."Journal UserID" := GenJnl."Journal UserID";//TODO
                            // StudentCharges.CALCFIELDS(StudentCharges.Department);//TODO
                            // GrnLine."Department Code" := DeptCode;//TODO
                            // GrnLine.VALIDATE(GrnLine."Department Code");//TODO
                            IF GrnLine.Amount <> 0 THEN
                                GrnLine.INSERT(TRUE);


                            //window.OPEN('Posting:,#1######################');
                            //window.UPDATE(1,GenJnl."Line No.");
                            //GLPosting.RUN(GenJnl);
                            //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl); JKN 14th April 2020
                            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch", GenJnl)
                        UNTIL GenJnl.NEXT = 0;
                        //window.CLOSE;
                    END;


                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;



                    //TODO Cust.Status := Cust.Status::Current;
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
        CustPostGroup: Record 92;
        window: Dialog;
        //TODO GLPosting: Codeunit 12;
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
        BankAcc: Record 270;
        BankRec: Record 270;
        StudentPayments: Record "Student Payments";
        ProgSem: Record "Programme Semesters";
        BankIntSetup: Record "Bank Integration Setup";
        AppFormHead: Record "Application Form Header";
    begin
        WITH BankIntegrationReceipt DO BEGIN

            IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN BEGIN
                Cust.TESTFIELD(Cust."Global Dimension 1 Code");
                DIM1 := Cust."Global Dimension 1 Code";

                StudentPayments.RESET;
                StudentPayments.SETRANGE(StudentPayments."Student No.", BankIntegrationReceipt.AccountNumber);
                IF StudentPayments.FIND('-') THEN
                    StudentPayments.DELETEALL;



                StudentPayments.INIT;
                StudentPayments."Student No." := BankIntegrationReceipt.AccountNumber;
                StudentPayments."Payment Mode" := StudentPayments."Payment Mode"::Mpesa;
                StudentPayments."Cheque No" := BankIntegrationReceipt.TransactionReferenceCode;
                StudentPayments."Payment By" := BankIntegrationReceipt.AccountName;
                StudentPayments."Bank Slip Date" := DT2DATE(BankIntegrationReceipt.TransactionDate);
                StudentPayments."Transaction Date" := DT2DATE(BankIntegrationReceipt.TransactionDate);

                BankIntSetup.RESET;
                BankIntSetup.SETRANGE("Institution Code", BankIntegrationReceipt.InstitutionCode);
                IF BankIntSetup.FINDFIRST THEN
                    StudentPayments."Bank No." := BankIntSetup.BankCode; //'5';

                ProgSem.RESET;
                ProgSem.SETRANGE(ProgSem.Current, TRUE);
                ProgSem.SETRANGE(ProgSem.Campus, Cust."Global Dimension 1 Code");
                ProgSem.SETRANGE(ProgSem."Programme Code", Cust."Global Dimension 2 Code");
                IF ProgSem.FIND('-') THEN
                    StudentPayments.Semester := ProgSem.Semester;

                StudentPayments."User ID" := USERID;
                StudentPayments.INSERT;
                COMMIT;

                StudentPayments."Amount to pay" := BankIntegrationReceipt.TotalAmount;
                StudentPayments.MODIFY;

                WITH StudentPayments DO BEGIN
                    //Semester:= 'TRIM3 23'; // JKN TODO

                    LastRegNo := '';

                    StudentPayments.CALCFIELDS(Balance);
                    IF StudentPayments."Amount to pay" < StudentPayments.Balance THEN BEGIN
                        CrseReg.RESET;
                        CrseReg.SETRANGE(CrseReg."Student No.", "Student No.");
                        //CrseReg.SETRANGE(CrseReg.Posted,TRUE);
                        //CrseReg.SETRANGE(CrseReg.Penalized,FALSE);
                        //CrseReg.SETRANGE(CrseReg.Reversed,FALSE);
                        CrseReg.SETRANGE(CrseReg.Semester, Semester);
                        //CrseReg.SETCURRENTKEY("Registration Date","Student No.",Programme,Stage,"Reg. Transacton ID");
                        //CrseReg.ASCENDING := FALSE;
                        IF CrseReg.FIND('-') THEN
                            IF (CrseReg.Penalized = FALSE) AND (CrseReg.Reversed = FALSE) THEN BEGIN
                                //ERROR(CrseReg.Programme);
                                IF Prg.GET(CrseReg.Programme) THEN
                                    IF Prg."Charge Penalty" = TRUE THEN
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
                                             PenaltyCharge.Date:=WorkDate;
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

                    TotalApplied := 0;

                    CustLedg.RESET;
                    CustLedg.SETRANGE(CustLedg."Customer No.", "Student No.");
                    //TODO  CustLedg.SETRANGE(CustLedg."Apply to", TRUE);
                    CustLedg.SETRANGE(CustLedg.Open, TRUE);
                    CustLedg.SETRANGE(CustLedg.Reversed, FALSE);
                    IF CustLedg.FIND('-') THEN BEGIN
                        REPEAT
                        //TODO TotalApplied := TotalApplied + CustLedg."Amount Applied";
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
                            OverPaid := TRUE; //JKN 14 April 2020
                    END;

                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'CASH RECEI');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;

                    GenSetUp.GET();

                    //Charge Student if not charged
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", "Student No.");
                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                    IF StudentCharges.FIND('-') THEN BEGIN

                        REPEAT
                            StudentCharges.CALCFIELDS(StudentCharges.Department);
                            DueDate := StudentCharges.Date;
                            IF Sems.GET(StudentCharges.Semester) THEN BEGIN
                                IF Sems.From <> 0D THEN BEGIN
                                    IF Sems.From > DueDate THEN
                                        DueDate := Sems.From;
                                END;
                            END;


                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := "Transaction Date";
                            GenJnl."Document No." := StudentCharges."Transacton ID";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            //
                            IF Cust.GET("Student No.") THEN BEGIN

                                IF Cust."Bill-to Customer No." <> '' THEN
                                    GenJnl."Account No." := Cust."Bill-to Customer No."
                                ELSE
                                    GenJnl."Account No." := "Student No.";
                            END;




                            GenJnl.Amount := StudentCharges.Amount;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := StudentCharges.Description;
                            //TODO GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                            GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                            IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                               (StudentCharges.Charge = FALSE) THEN BEGIN
                                GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                                CReg.RESET;
                                CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                IF CReg.FIND('-') THEN BEGIN
                                    IF CReg."Register for" = CReg."Register for"::Stage THEN BEGIN
                                        Stages.RESET;
                                        Stages.SETRANGE(Stages."Programme Code", CReg.Programme);
                                        Stages.SETRANGE(Stages.Code, CReg.Stage);
                                        IF Stages.FIND('-') THEN BEGIN
                                            IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units" = FALSE) THEN BEGIN
                                                CReg.CALCFIELDS(CReg."Units Taken");
                                                IF CReg.Modules <> CReg."Units Taken" THEN BEGIN
                                                    ErrDescText := '';
                                                    ErrDescText := 'Units Taken must be equal to the no of modules registered for.';
                                                    FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                                                    CurrReport.SKIP;
                                                END;
                                                /*ERROR('Units Taken must be equal to the no of modules registered for.');*///JKN 14 April 2020

                                            END;
                                        END;
                                    END;

                                    CReg.Posted := TRUE;
                                    CReg.MODIFY;
                                END;


                            END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                                        (StudentCharges.Charge = FALSE) THEN BEGIN
                                GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                                CReg.RESET;
                                CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                IF CReg.FIND('-') THEN BEGIN
                                    CReg.Posted := TRUE;
                                    CReg.MODIFY;
                                END;



                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                                IF ExamsByStage.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Semester, StudentCharges.Code) THEN
                                    GenJnl."Bal. Account No." := ExamsByStage."G/L Account";

                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
                                IF ExamsByUnit.GET(StudentCharges.Programme, StudentCharges.Stage, ExamsByUnit."Unit Code", StudentCharges.Semester,
                                StudentCharges.Code) THEN
                                    GenJnl."Bal. Account No." := ExamsByUnit."G/L Account";

                            END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                                        (StudentCharges.Charge = TRUE) THEN BEGIN
                                IF Charges.GET(StudentCharges.Code) THEN
                                    GenJnl."Bal. Account No." := Charges."G/L Account";
                            END;


                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                    GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                END;

                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                    GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                END;
                            END;
                            GenJnl."Shortcut Dimension 1 Code" := DIM1;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."Due Date" := DueDate;
                            GenJnl.VALIDATE(GenJnl."Due Date");
                            IF "Payment Mode" = "Payment Mode"::"Applies to Overpayment" THEN BEGIN
                                IF StudentCharges."Apply to" = TRUE THEN BEGIN
                                    //GenJnl."Applies-to Doc. Type":=GenJnl."Applies-to Doc. Type"::Payment;
                                    GenJnl."Applies-to Doc. No." := "Applies to Doc No";
                                    GenJnl.VALIDATE(GenJnl."Applies-to Doc. No.")
                                END;
                            END;
                            StudentCharges.CALCFIELDS(StudentCharges.Department);
                            //TODO GenJnl."Department Code" := StudentCharges.Department;
                            //TODO GenJnl.VALIDATE(GenJnl."Department Code");//JK
                            GenJnl.INSERT;

                            //Distribute Money
                            IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                    IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                                        Stages.TESTFIELD(Stages."Distribution Account");
                                        StudentCharges.TESTFIELD(StudentCharges.Distribution);
                                        IF Cust.GET("Student No.") THEN BEGIN
                                            CustPostGroup.GET(Cust."Customer Posting Group");

                                            GenJnl.INIT;
                                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                                            GenJnl."Posting Date" := "Transaction Date";
                                            GenJnl."Document No." := StudentCharges."Transacton ID";
                                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                            GenJnl.VALIDATE(GenJnl."Document No.");
                                            GenJnl."Journal Template Name" := 'CASH RECEI';
                                            GenJnl."Journal Batch Name" := 'STUD PAY';
                                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                            GenJnl."Account No." := GenSetUp."Pre-Payment Account";
                                            GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                            GenJnl.VALIDATE(GenJnl."Account No.");
                                            GenJnl.VALIDATE(GenJnl.Amount);
                                            GenJnl.Description := 'Fee Distribution';
                                            //TODO  GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                            GenJnl."Bal. Account No." := Stages."Distribution Account";
                                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                            IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                                    GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                                END;

                                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                                IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                                    GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                                END;
                                            END;
                                            GenJnl."Shortcut Dimension 1 Code" := DIM1;

                                            CReg.RESET;
                                            CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                            IF CReg.FIND('-') THEN
                                                GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");

                                            StudentCharges.CALCFIELDS(StudentCharges.Department);
                                            //TODO  GenJnl."Department Code" := StudentCharges.Department;
                                            //TODO GenJnl.VALIDATE(GenJnl."Department Code");//JK

                                            GenJnl.INSERT;

                                        END;
                                    END;
                                END;
                            END;
                            //End Distribution


                            StudentCharges.Recognized := TRUE;
                            IF "Payment Mode" = "Payment Mode"::"Applies to Overpayment" THEN BEGIN
                                IF StudentCharges."Apply to" = TRUE THEN BEGIN
                                    StudentCharges."Apply to" := FALSE;
                                    StudentCharges."Amount Paid" := StudentCharges."Amount Paid" + StudentCharges."Applied Amount";
                                    StudentCharges."Applied Amount" := 0;
                                    IF StudentCharges."Amount Paid" >= StudentCharges.Amount THEN
                                        StudentCharges."Fully Paid" := TRUE;
                                END;
                            END;
                            StudentCharges.MODIFY;

                        UNTIL StudentCharges.NEXT = 0;


                        //TODO  Cust.Status := Cust.Status::Current;
                        Cust.MODIFY;

                    END ELSE BEGIN
                        IF "Payment Mode" = "Payment Mode"::"Applies to Overpayment" THEN BEGIN
                            ErrDescText := '';
                            ErrDescText := 'Overpayment must be applied manualy.';
                            FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                            CurrReport.SKIP;
                        END;
                        /*ERROR('Overpayment must be applied manualy.');*/ //JKN 14 April 2020
                    END;

                    /////////////////////////////////////////////////////////////////////////////////
                    //Receive payments
                    IF "Payment Mode" <> "Payment Mode"::"Applies to Overpayment" THEN BEGIN

                        //Over Payment
                        TotalApplied := 0;
                        //Cust1.RESET;
                        //Cust1.SETRANGE(Cust1."No.","Student No.");
                        //IF Cust1.FIND('-') THEN BEGIN

                        //END;



                        //Update Class Period
                        IF Cust.GET("Student No.") THEN BEGIN
                            Cust.CALCFIELDS(Cust.Balance);
                            IF (Cust.Balance - "Amount to pay") < 1 THEN BEGIN

                                Sems.RESET;
                                Sems.SETRANGE(Sems.Code, Semester);
                                Sems.SETRANGE(Sems.Campus, Cust."Global Dimension 1 Code");
                                IF Sems.FIND('-') THEN BEGIN

                                    Sems.TESTFIELD(Sems.From);
                                    Sems.TESTFIELD(Sems."To");
                                    Cust."Allow Entrance From" := Sems.From;
                                    Cust."Allow Entrance To" := Sems."To";
                                    Cust.SmartRead := 'Y';
                                    Cust.MODIFY;

                                    InsertClassAll("Student No.", Sems.From, Sems."To");
                                END ELSE BEGIN
                                    ErrDescText := '';
                                    ErrDescText := 'Semester ' + Semester + ' with  Campus ' + Cust."Global Dimension 1 Code" + ' does not exists';
                                    FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                                    CurrReport.SKIP;
                                    //JKN ERROR('Semester '+Semester+' with  Campus '+Cust."Global Dimension 1 Code"+' does not exists');
                                END;
                            END;
                        END;

                        ////====>>>Updated<<<======//// JKN 7th June 2020
                        BankIntegrationReceipt.Scheduled := TRUE; //to be uncommented
                        BankIntegrationReceipt.MODIFY;
                        ////====>>>Updated<<<======////


                        //BKK
                        GenSetUp.GET();
                        GenSetUp.TESTFIELD(GenSetUp."Receipt Nos.");
                        "No.Series".RESET;
                        "No.Series".SETRANGE("No.Series"."Series Code", GenSetUp."Receipt Nos.");
                        "No.Series".SETFILTER("No.Series"."Starting Date", '<=%1', 20240211D);
                        IF "No.Series".FIND('+') THEN BEGIN
                            LastReceiptNo := INCSTR("No.Series"."Last No. Used");
                            "No.Series"."Last No. Used" := LastReceiptNo;
                            "No.Series".MODIFY;
                        END;
                        //BKK



                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Customer No.", "Student No.");
                        //TODO CustLedg.SETRANGE(CustLedg."Apply to", TRUE);
                        CustLedg.SETRANGE(CustLedg.Open, TRUE);
                        CustLedg.SETRANGE(CustLedg.Reversed, FALSE);
                        IF CustLedg.FIND('-') THEN BEGIN
                            REPEAT
                            //TODO TotalApplied := TotalApplied + CustLedg."Amount Applied";
                            UNTIL CustLedg.NEXT = 0;
                        END;


                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Customer No.", "Student No.");
                        //TODO CustLedg.SETRANGE(CustLedg."Apply to", TRUE);
                        CustLedg.SETRANGE(CustLedg.Open, TRUE);
                        CustLedg.SETRANGE(CustLedg.Reversed, FALSE);
                        IF CustLedg.FIND('-') THEN BEGIN


                            //Receipt.RESET;
                            //Receipt.SETRANGE(Receipt."Student No.","Student No."); //RONO-15/07/09
                            //IF Receipt.FIND('+') THEN BEGIN

                            REPEAT
                                CustLedg.CALCFIELDS(CustLedg."Remaining Amount");

                                IF DimensionValueRec.GET('CAMPUS', CustLedg."Global Dimension 1 Code") THEN BEGIN
                                    IF DimensionValueRec.Blocked THEN BEGIN
                                        ErrDescText := '';
                                        ErrDescText := 'Student No. ' + CustLedg."Customer No." + ' with invoice customer open entry ' + CustLedg."Document No." + ' for Campus ' + CustLedg."Global Dimension 1 Code" + ' is Blocked';
                                        CurrReport.SKIP;
                                    END;
                                END;//Revert JKN

                                GenJnl.INIT;
                                GenJnl."Line No." := GenJnl."Line No." + 10000;
                                GenJnl."Posting Date" := "Transaction Date";
                                GenJnl."Document No." := LastReceiptNo;
                                GenJnl.VALIDATE(GenJnl."Document No.");
                                GenJnl."Journal Template Name" := 'CASH RECEI';
                                GenJnl."Journal Batch Name" := 'STUD PAY';
                                GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                                IF Cust.GET("Student No.") THEN BEGIN
                                    IF Cust."Bill-to Customer No." <> '' THEN
                                        GenJnl."Account No." := Cust."Bill-to Customer No."
                                    ELSE
                                        GenJnl."Account No." := "Student No.";
                                END;
                                //TODO GenJnl.Amount := CustLedg."Amount Applied" * -1;
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.VALIDATE(GenJnl.Amount);
                                GenJnl.Description := CustLedg.Description;
                                StudentCharges.RESET;
                                StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                                IF StudentCharges.GET(CustLedg."Document No.", "Student No.") THEN BEGIN
                                    //TODO GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";

                                    StudentCharges.CALCFIELDS(StudentCharges.Department);
                                    //TODO GenJnl."Department Code" := StudentCharges.Department;
                                    //TODO GenJnl.VALIDATE(GenJnl."Department Code"); //JK
                                END;
                                GenJnl."Shortcut Dimension 1 Code" := DIM1;
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                GenJnl."Shortcut Dimension 2 Code" := CustLedg."Global Dimension 2 Code";
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                //PKK
                                GenJnl."Applies-to Doc. Type" := CustLedg."Document Type";
                                GenJnl."Applies-to Doc. No." := CustLedg."Document No.";
                                GenJnl.VALIDATE(GenJnl."Applies-to Doc. No.");

                                GenJnl.INSERT;

                                ReceiptItems.RESET;
                                ReceiptItems.SETRANGE(ReceiptItems."Receipt No", LastReceiptNo);
                                //ReceiptItems.SETRANGE(ReceiptItems."Transaction ID",CustLedg."Document No.");
                                //ReceiptItems.SETRANGE(ReceiptItems."Uniq No 2",CustLedg."Entry No.");
                                IF NOT ReceiptItems.FIND('-') THEN BEGIN
                                    ReceiptItems.INIT;
                                    ReceiptItems."Receipt No" := LastReceiptNo;
                                    ReceiptItems."Transaction ID" := CustLedg."Document No.";
                                    //ERROR('Test Test');

                                    StudentCharges.RESET;
                                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                                    IF StudentCharges.GET(CustLedg."Document No.", "Student No.") THEN BEGIN
                                        ReceiptItems.Code := StudentCharges.Code;
                                        ReceiptItems."Reg. No" := StudentCharges."Reg. Transacton ID";
                                        LastRegNo := StudentCharges."Reg. Transacton ID";
                                    END;
                                    //ReceiptItems."Uniq No 2":=CustLedg."Entry No.";
                                    ReceiptItems."Student No." := "Student No.";
                                    ReceiptItems.Description := CustLedg.Description;
                                    //TODO ReceiptItems.Amount := CustLedg."Amount Applied";
                                    ReceiptItems.Programme := StudentCharges.Programme;
                                    //TODO ReceiptItems.Balance := CustLedg."Remaining Amount" - CustLedg."Amount Applied";
                                    ReceiptItems.Campus := Cust."Global Dimension 1 Code";
                                    ReceiptItems.INSERT;
                                    //Replicator
                                    TableNo := 39106371;
                                    //TODO  Custom_Log.Insert_Rec(TableNo, 'Receipt No.=' + LastReceiptNo + ',Transaction ID=' + CustLedg."Document No."+ ',Description=' + CustLedg.Description, 'INS');

                                END;
                                //TODO CustLedg."Apply to" := FALSE;
                                //TODO CustLedg."Amount Applied" := 0;
                                CustLedg.MODIFY;


                            UNTIL CustLedg.NEXT = 0;


                            //END;

                        END;

                        //Over Payment
                        IF "Amount to pay" <> TotalApplied THEN BEGIN
                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := "Transaction Date";
                            GenJnl."Document No." := LastReceiptNo;
                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            GenJnl."Account No." := "Student No.";
                            GenJnl.Amount := ("Amount to pay" - TotalApplied) * -1;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := 'Over Payment';
                            GenJnl."Shortcut Dimension 1 Code" := DIM1;
                            GenJnl.INSERT;




                            ReceiptItems.INIT;
                            ReceiptItems."Receipt No" := LastReceiptNo;
                            ReceiptItems.Code := 'OP';
                            ReceiptItems.Description := 'Over Payment';
                            ReceiptItems.Amount := "Amount to pay" - TotalApplied;
                            ReceiptItems."Reg. No" := LastRegNo;
                            IF Cust.GET("Student No.") THEN
                                ReceiptItems.Campus := Cust."Global Dimension 1 Code";

                            IF NOT ReceiptItems2.GET(ReceiptItems."Receipt No", ReceiptItems."Uniq No 2", ReceiptItems."Transaction ID", ReceiptItems.Description
                            ,
                            ReceiptItems."Line No") THEN
                                ReceiptItems.INSERT;





                        END;

                        IF "Payment Mode" = "Payment Mode"::Sponsor THEN BEGIN
                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := "Transaction Date";
                            GenJnl."Document No." := LastReceiptNo;
                            GenJnl."External Document No." := "Cheque No";
                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            GenJnl."Account No." := "Sponsor No";
                            GenJnl.Amount := "Amount to pay";
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := Cust.Name;
                            GenJnl.INSERT;

                        END ELSE BEGIN
                            //Sponsor

                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := "Transaction Date";
                            GenJnl."Document No." := LastReceiptNo;
                            GenJnl."External Document No." := "Cheque No";
                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::"Bank Account";
                            GenJnl."Account No." := "Bank No.";
                            GenJnl.Amount := "Amount to pay";
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := Cust.Name;
                            GenJnl.INSERT;

                        END;


                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name", 'CASH RECEI');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                            //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
                            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch", GenJnl);

                            /*GLEntry.RESET;
                            GLEntry.SETRANGE(GLEntry."Document No.",LastReceiptNo);
                            GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
                            IF GLEntry.FINDFIRST THEN BEGIN*/ /// Changed JKN 4th June 2020
                            BankIntegrationReceipt.Posted := TRUE;
                            BankIntegrationReceipt.PostedDate := WORKDATE;
                            BankIntegrationReceipt.PostedBy := USERID;
                            BankIntegrationReceipt.MODIFY;

                            Receipt.INIT;
                            Receipt."Receipt No." := LastReceiptNo;
                            //Receipt.VALIDATE(Receipt."Receipt No.");
                            Receipt."Student No." := "Student No.";
                            Receipt.Date := "Transaction Date";
                            Receipt."KCA Rcpt No" := "KCA Receipt No";
                            Receipt."Payment Mode" := "Payment Mode";
                            Receipt.Amount := "Amount to pay";
                            Receipt."Payment By" := "Payment By";
                            Receipt."Transaction Date" := WORKDATE;
                            Receipt."Transaction Time" := TIME;
                            Receipt."User ID" := DATABASE.USERID;
                            IF Cust.GET("Student No.") THEN
                                Receipt."Campus Code" := Cust."Global Dimension 1 Code";
                            Receipt."Bank Slip Date" := "Bank Slip Date";
                            Receipt."Bank Code" := "Bank No.";
                            Receipt."Bank Slip/Cheque No" := BankIntegrationReceipt.TransactionReferenceCode;
                            Receipt.Semester := Semester;
                            Receipt.Posted := TRUE;
                            Receipt.INSERT;

                            //Send SMS Alert on Receipt of Money
                            IF BankIntegrationReceipt.Posted THEN BEGIN
                                IF Cust.GET(BankIntegrationReceipt.AccountNumber) THEN
                                    RecePhoneNo := Cust."Phone No."
                                ELSE
                                    IF AppFormHead.GET(BankIntegrationReceipt.AccountNumber) THEN
                                        RecePhoneNo := AppFormHead."Telephone No. 1";

                                IF RecePhoneNo <> '' THEN
                                    SendSMS(BankIntegrationReceipt.AccountNumber, RecePhoneNo, BankIntegrationReceipt.TotalAmount, BankIntegrationReceipt.PaymentDate);
                            END;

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
                        Receipt."Transaction Date":=WorkDate;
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
                        END;*/ /// Changed JKN 4th June 2020

                    END;
                END;
            END;///StudentPayments.

        END;

    end;

    procedure InsertClassAll(StudNo: Code[20]; FromD: Date; ToDate: Date)
    var
        LastClNo: Code[20];
        GenSetUp: Record "General Set-Up";
        ClassAllowance: Record "Students Class Allowed Period";
        "No.Series": Record 309;
    begin
        GenSetUp.GET;
        GenSetUp.TESTFIELD(GenSetUp."Class Allowance Nos");
        "No.Series".RESET;
        "No.Series".SETRANGE("No.Series"."Series Code", GenSetUp."Class Allowance Nos");
        IF "No.Series".FIND('+') THEN BEGIN
            LastClNo := INCSTR("No.Series"."Last No. Used");
            "No.Series"."Last No. Used" := LastClNo;
            "No.Series".MODIFY;
        END;
        //MESSAGE(FORMAT(LastClNo));
        ClassAllowance.INIT;
        ClassAllowance.Code := LastClNo;
        ClassAllowance."Student No" := StudNo;
        ClassAllowance.Date := WORKDATE;
        ClassAllowance."Allow From" := FromD;
        ClassAllowance."Allow To" := ToDate;
        ClassAllowance.Remarks := 'Full SEMESTER FEES';
        ClassAllowance.Posted := TRUE;
        ClassAllowance."Posted By" := USERID;
        ClassAllowance."Posting Date" := TODAY;
        ClassAllowance."No. Series" := GenSetUp."Class Allowance Nos";
        ClassAllowance.INSERT; ///JKN Removed for Posting Past Receipts
    end;

    local procedure "******Post Receipt Billing End*********"()
    begin
    end;

    local procedure FnBankErrors(MpesaRefNo: Text[50]; StudentNo: Code[30]; ErrorText: Text[200])
    var
        MpesaErrLog: Record 51523300;
    begin
        MpesaErrLog.INIT;
        MpesaErrLog."Mpesa Ref No." := MpesaRefNo;
        MpesaErrLog."Student No." := StudentNo;
        MpesaErrLog."Error Description" := ErrorText;
        MpesaErrLog.Date := WORKDATE;
        IF NOT MpesaErrLog.GET(MpesaErrLog."Mpesa Ref No.", MpesaErrLog."Student No.") THEN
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
            BankIntSetup.SETRANGE(BankIntSetup."Institution Code", BankIntegrationReceipt.InstitutionCode);
            IF BankIntSetup.FINDLAST THEN;
            //TODO BankIntMngt.FnPostCustReceipt(BankIntegrationReceipt, BankIntSetup.BankCode);
        END;
    end;

    local procedure "******Post Application Receipts********"()
    begin
    end;

    procedure CreateApplicationReceipt(var AppCode: Code[30]; var TransID: Code[50])
    var
        BankIntSetup: Record "Bank Integration Setup";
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
                FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
            END;

            BankRec.RESET;
            BankRec.SETRANGE(Posted, FALSE);
            BankRec.SETRANGE(TransactionReferenceCode, TransID);
            BankRec.SETRANGE(AccountNumber, AppCode);
            IF BankRec.FIND('-') THEN BEGIN
                PaymentRefCode := BankRec.TransactionReferenceCode;
                PaymentRefCodeDate := BankRec.PaymentDate;
                AppFeeAmnt := BankRec.PaymentAmount;

                IF AppFeeAmnt = 0 THEN BEGIN
                    ErrDescText := '';
                    ErrDescText := 'Application Fee Amount Cannot be 0 for Programme ' + FORMAT(AppRec."First Choice Course");
                    FnBankErrors(BankRec.TransactionReferenceCode, BankRec.AccountNumber, ErrDescText);
                    //ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");
                END;
                //charges amount less than the required
                IF AppFeeAmnt < ChargeAmt THEN BEGIN
                    ErrDescText := '';
                    ErrDescText := 'Application Fee Amount Cannot be less than the required Amount %1 ' + FORMAT(ChargeAmt);
                    FnBankErrors(BankRec.TransactionReferenceCode, BankRec.AccountNumber, ErrDescText);
                    //ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");
                    EXIT;
                END;
                ExcessAmt := 0;
                //check if amount is more than the required
                IF AppFeeAmnt > ChargeAmt THEN BEGIN
                    ExcessAmt := 0;//AppFeeAmnt-ChargeAmt;
                                   //CreateOverpaymentReceipt(AppCode,TransID); //removed 24th May 2023 JKN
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
                AppReceipt."Receipt Date" := WORKDATE;
                AppReceipt."Payment Document No." := PaymentRefCode;
                AppReceipt."Payment Document Date" := PaymentRefCodeDate;
                AppReceipt."Payment Mode" := AppReceipt."Payment Mode"::Mpesa;
                AppReceipt.VALIDATE("Charge ID", ChargeCode);

                AppReceipt.Status := AppReceipt.Status::New;

                BankIntSetup.RESET;
                BankIntSetup.SETRANGE("Institution Code", BankRec.InstitutionCode);
                IF BankIntSetup.FINDFIRST THEN
                    AppReceipt."Bank Code" := BankIntSetup.BankCode; //'5';
                AppReceipt."Payment Mode" := AppReceipt."Payment Mode"::Mpesa;

                IF NOT AppReceipt.GET(AppReceipt."Receipt No.") THEN
                    AppReceipt.INSERT(TRUE)
                ELSE
                    AppReceipt.MODIFY(TRUE);

                AppReceiptLine.INIT;
                AppReceiptLine."No." := AppReceipt."Receipt No.";
                AppReceiptLine.Application := AppReceipt.Application;
                AppReceiptLine.VALIDATE("Charge ID", ChargeCode);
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
                                FnBankErrors(BankReceipt.TransactionReferenceCode, BankReceipt.AccountNumber, ErrDescText);
                                //ERROR('The Charge %1 does not have a G/L Account code',Charges.Code);
                            END;

                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"Bank Account";
                            GenJnl."Bal. Account No." := AHeader."Bank Code";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            GenJnl."Posting Date" := WORKDATE;
                            GenJnl."Document No." := "Receipt No.";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl.Description := Charges.Description + ' - ' + AHeader.Application;
                            GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."External Document No." := AHeader."Payment Document No.";
                            GenJnl."Document Date" := AHeader."Payment Document Date";
                            //TODO GenJnl."Payment Mode" := AHeader."Payment Mode";
                            GenJnl."Shortcut Dimension 1 Code" := AHeader."Campus Code";
                            //TODO  GenJnl."Department Code" := AHeader."Department Code";
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            //TODO GenJnl.VALIDATE(GenJnl."Department Code");
                            IF GenJnl."Amount (LCY)" <> 0 THEN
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
            Receipt.Date := WORKDATE;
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
            //Custom_Log.Insert_Rec(TableNo,FORMAT(AHeader."Journal Template Name")+''+FORMAT(AHeader."Jounal Batch Name")+''+FORMAT(LineNo),'INS');

            GenJnlPost.RESET;
            GenJnlPost.SETRANGE(GenJnlPost."Journal Template Name", AHeader."Journal Template Name");
            GenJnlPost.SETRANGE(GenJnlPost."Journal Batch Name", AHeader."Jounal Batch Name");
            IF GenJnlPost.FIND('-') THEN BEGIN
                CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch", GenJnl);

                BankRec.RESET;
                BankRec.SETRANGE(TransactionReferenceCode, GenJnlPost."External Document No.");
                BankRec.SETRANGE(AccountNumber, AppReceiptRec.Application);
                BankRec.SETRANGE(Posted, FALSE);
                IF BankRec.FIND('-') THEN BEGIN
                    BankRec.Posted := TRUE;
                    BankRec.PostedDate := WORKDATE;
                    BankRec.PostedBy := USERID;
                    BankRec.MODIFY;
                END;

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
            AHeader."Receipt Date" := WORKDATE;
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

    local procedure CreateOverpaymentReceipt(VarAppCode: Code[30]; TransID: Code[50])
    var
        BankIntSetup: Record "Bank Integration Setup";
    begin

        BankRec.RESET;
        BankRec.SETRANGE(Posted, FALSE);
        BankRec.SETRANGE(TransactionReferenceCode, TransID);
        BankRec.SETRANGE(AccountNumber, VarAppCode);
        IF BankRec.FIND('-') THEN BEGIN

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
            AppReceipt."Receipt Date" := WORKDATE;
            AppReceipt."Payment Document No." := PaymentRefCode;
            AppReceipt."Payment Document Date" := PaymentRefCodeDate;

            AppReceipt.Status := AppReceipt.Status::New;

            BankIntSetup.RESET;
            BankIntSetup.SETRANGE("Institution Code", BankRec.InstitutionCode);
            IF BankIntSetup.FINDFIRST THEN
                AppReceipt."Bank Code" := BankIntSetup.BankCode; //'5';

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
        END;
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
                            IF Charges.GET(ALines."Charge ID") THEN
                                GenJnl."Account No." := Charges."G/L Account";
                            //GeneralSetup.TESTFIELD("Over Payment Account");// Removed on 23rd May 2023
                            //GeneralSetup."Over Payment Account";//
                            GenJnl.VALIDATE(GenJnl."Account No.");

                            GenJnl.Amount := ABS(ALines.Amount);
                            GenJnl.Amount := -GenJnl.Amount;
                            GenJnl.VALIDATE(GenJnl.Amount);
                            /*
                           END ELSE BEGIN
                             ErrDescText:='';
                             ErrDescText:='The Charge %1 does not have a G/L Account code '+FORMAT(Charges.Code);
                             FnBankErrors(BankReceipt.TransactionReferenceCode,BankReceipt.AccountNumber,ErrDescText);
                             //ERROR('The Charge %1 does not have a G/L Account code',Charges.Code);
                           END;
                           */

                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"Bank Account";
                            GenJnl."Bal. Account No." := AHeader."Bank Code";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            GenJnl."Posting Date" := WORKDATE;
                            GenJnl."Document No." := "Receipt No.";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl.Description := COPYSTR((Charges.Description + ' - ' + AHeader.Application + '-' + 'Overpayment'), 1, 50);
                            GenJnl."Shortcut Dimension 1 Code" := AHeader.Campus;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            GenJnl."Shortcut Dimension 2 Code" := AHeader.Programme;
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."External Document No." := AHeader."Payment Document No.";
                            GenJnl."Document Date" := AHeader."Payment Document Date";
                            //TODO  GenJnl."Payment Mode" := AHeader."Payment Mode";
                            GenJnl."Shortcut Dimension 1 Code" := AHeader."Campus Code";
                            //TODO GenJnl."Department Code" := AHeader."Department Code";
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

    local procedure SendSMS(var StudentNo: Code[30]; var PhoneNo: Text[100]; var ReceiptAmnt: Decimal; var ReceiptDate: Date)
    var
        MobilePhoneNo: Text;
        MessageText: Text;
        SMSWebService: Codeunit "SMS Web Service";
    begin
        /* To finalize Testing
          MobilePhoneNo:=PhoneNo;
          MessageText:='Dear Client, we have received your payment of KES'+FORMAT(ReceiptAmnt)+' has been received for Account No.'+StudentNo+' on '+FORMAT(ReceiptDate)+'This is a test sms';
        
          IF (MobilePhoneNo <> '') AND (MessageText <> '') THEN
          IF NOT SMSWebService.SendSMS(MobilePhoneNo,MessageText) THEN;*/

    end;
}

