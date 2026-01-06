page 51523613 "Bank Receipts"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Bank Integration Receipt";
    SourceTableView = WHERE(Posted=FILTER(False));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Select;Rec.Select)
                {
                }
                field(TransactionReferenceCode;Rec.TransactionReferenceCode)
                {
                    Editable = false;
                }
                field(TransactionDate;Rec.TransactionDate)
                {
                    Editable = false;
                }
                field(DocumentReferenceNumber;Rec.DocumentReferenceNumber)
                {
                    Editable = true;
                }
                field(TotalAmount;Rec.TotalAmount)
                {
                    Editable = false;
                }
                field(Currency;Rec.Currency)
                {
                    Editable = false;
                }
                field(BankCode;Rec.BankCode)
                {
                    Editable = false;
                }
                field(PaymentDate;Rec.PaymentDate)
                {
                    Editable = false;
                }
                field(PaymentReferenceCode;Rec.PaymentReferenceCode)
                {
                    Editable = false;
                }
                field(PaymentCode;Rec.PaymentCode)
                {
                    Editable = false;
                }
                field(PaymentMode;Rec.PaymentMode)
                {
                    Editable = false;
                }
                field(PaymentAmount;Rec.PaymentAmount)
                {
                    Enabled = false;
                }
                field(AdditionalInfo;Rec.AdditionalInfo)
                {
                    Editable = false;
                }
                field(AccountNumber;Rec.AccountNumber)
                {
                }
                field(AccountName;Rec.AccountName)
                {
                    Editable = false;
                }
                field(InstitutionCode;Rec.InstitutionCode)
                {
                    Editable = false;
                }
                field(InstitutionName;Rec.InstitutionName)
                {
                    Editable = false;
                }
                field(PostedDate;Rec.PostedDate)
                {
                    Editable = false;
                }
                field(PostedBy;Rec.PostedBy)
                {
                    Editable = false;
                }
                field(Posted;Rec.Posted)
                {
                    Editable = false;
                }
                field(PostedManually;Rec.PostedManually)
                {
                    Editable = false;
                }
                field(UpdatedDate;Rec.UpdatedDate)
                {
                    Editable = false;
                }
                field(Scheduled;Rec.Scheduled)
                {
                    Editable = false;
                }
                field("Receipt Manually Created";Rec."Receipt Manually Created")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Function)
            {
                Caption = 'Function';
                action("Post Document")
                {
                    AccessByPermission = TableData 21=RM;
                    Image = PostDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        Receipt: Record Receipt;
                        BankLedg: Record "Bank Account Ledger Entry";
                    begin
                        IF CONFIRM('Are you sure you want to post the unposted entries ?')=TRUE THEN BEGIN
                        BankIntRec.RESET;
                        BankIntRec.SETRANGE(TransactionReferenceCode,Rec.TransactionReferenceCode);
                        BankIntRec.SETRANGE(Select,TRUE);
                        BankIntRec.SETRANGE(Scheduled,FALSE);
                        BankIntRec.SETRANGE(PostedManually,FALSE);
                        BankIntRec.SETRANGE(Posted,FALSE);
                        IF BankIntRec.FIND('-') THEN BEGIN
                            IF Cust.GET(BankIntRec.AccountNumber) AND (Cust."Customer Type"=Cust."Customer Type"::Student) AND (Cust.Blocked=Cust.Blocked::" ") THEN BEGIN

                              BankLedg.RESET;
                              //BankLedg.SETRANGE(BankLedg."Customer No.",PADSTR(BankReceipt.AccountNumber,20));
                              BankLedg.SETRANGE("External Document No.",BankIntRec.TransactionReferenceCode);
                              BankLedg.SETRANGE(BankLedg.Reversed,FALSE);
                              IF BankLedg.FIND('-') THEN BEGIN
                                  BankIntRec.Posted:=TRUE;
                                  BankIntRec.PostedDate:=BankLedg."Posting Date";
                                  BankIntRec.PostedBy:=BankLedg."User ID";
                                  BankIntRec.MODIFY;

                              ERROR('The Bank ledger entries with External Document Reference' +FORMAT(BankIntRec.TransactionReferenceCode)+' already exists');
                              END;

                                Receipt.RESET;
                                Receipt.SETRANGE(Posted,TRUE);
                                Receipt.SETRANGE("Bank Slip/Cheque No",BankIntRec.TransactionReferenceCode);
                                IF Receipt.FIND('-') THEN BEGIN
                                      BankIntRec.Posted:=TRUE;
                                      BankIntRec.PostedDate:=Receipt.Date;
                                      BankIntRec.PostedBy:=Receipt."User ID";
                                      BankIntRec.MODIFY;

                                  ERROR('The Transaction ID %1 has already been posted in Receipt No.%2',BankIntRec.TransactionReferenceCode,Receipt."Receipt No.");
                                END;

                                PostBilling(BankIntRec);
                                PostMpesaFn(BankIntRec);

                            END ELSE ERROR('The student doest not exist or it is blocked');
                        END ELSE ERROR('Please select a transaction to post');
                        END;
                    end;
                }
                action("Document Card")
                {
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        Cust: Record Customer;
                        StudentRec: Record Customer;
                        AppRec: Record "Application Form Header";
                    begin
                        StudentRec.RESET;
                        StudentRec.SETRANGE("No.",Rec.AccountNumber);
                        StudentRec.SETRANGE("Customer Type",StudentRec."Customer Type"::Student);
                        IF StudentRec.FINDFIRST THEN BEGIN
                        PAGE.RUNMODAL(51523025, StudentRec);
                        END;

                        AppRec.RESET;
                        AppRec.SETRANGE("Application No.",Rec.AccountNumber);
                        IF AppRec.FINDFIRST THEN BEGIN
                        PAGE.RUNMODAL(51523615, AppRec);
                        END;

                        Cust.RESET;
                        Cust.SETRANGE("No.",Rec.AccountNumber);
                        Cust.SETRANGE("Customer Type",Cust."Customer Type"::Customer);
                        IF Cust.FINDFIRST THEN BEGIN
                        PAGE.RUNMODAL(21, Cust);
                        END;

                    end;
                }
            }
        }
        area(processing)
        {
            action("Post Receipt")
            {
                AccessByPermission = TableData 21=RM;
                Image = PostDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Receipt: Record Receipt;
                    BankIntSetup: Record "Bank Integration Setup";
                begin
                    IF CONFIRM('Are you sure you want to post the unposted entries ?')=TRUE THEN BEGIN
                      BankIntRec.RESET;
                      BankIntRec.SETRANGE(TransactionReferenceCode,Rec.TransactionReferenceCode);
                      BankIntRec.SETRANGE(Select,TRUE);
                      BankIntRec.SETRANGE(Scheduled,FALSE);
                      BankIntRec.SETRANGE(PostedManually,FALSE);
                      BankIntRec.SETRANGE(Posted,FALSE);
                      BankIntRec.SETFILTER(AccountNumber,'<>%1','A/*');
                      IF BankIntRec.FIND('-') THEN BEGIN
                        REPEAT
                          BankIntSetup.RESET;
                          BankIntSetup.SETRANGE("Institution Code",Rec.InstitutionCode);
                          IF BankIntSetup.FINDFIRST THEN
                          BankIntReceiptPost.PostBankIntReceiptTrans(BankIntRec,BankIntSetup.BankCode);
                        UNTIL BankIntRec.NEXT=0;
                      END;

                      BankIntRec.RESET;
                      BankIntRec.SETRANGE(TransactionReferenceCode,Rec.TransactionReferenceCode);
                      BankIntRec.SETRANGE(Select,TRUE);
                      BankIntRec.SETRANGE(Scheduled,FALSE);
                      BankIntRec.SETRANGE(PostedManually,FALSE);
                      BankIntRec.SETRANGE(Posted,FALSE);
                      BankIntRec.SETFILTER(AccountNumber,'=%1','A/*');
                      IF BankIntRec.FIND('-') THEN BEGIN
                        REPEAT
                          BankIntSetup.RESET;
                          BankIntSetup.SETRANGE("Institution Code",Rec.InstitutionCode);
                          IF BankIntSetup.FINDFIRST THEN;
                          BankIntReceiptPost.PostBankIntAppReceiptTrans(BankIntRec,BankIntSetup.BankCode);
                        UNTIL BankIntRec.NEXT=0;
                      END;
                    END;
                end;
            }
            action("Create Receipt")
            {
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = false;
                PromotedOnly = false;

                trigger OnAction()
                var
                    ProgSem: Record "Programme Semesters";
                    CustLedg: Record "Cust. Ledger Entry";
                    ReceiptAmnt: Decimal;
                    BankIntSetup: Record "Bank Integration Setup";
                begin
                    IF CONFIRM('Are you sure you want to create and  post the receipt ?')=TRUE THEN BEGIN
                    BankIntRec.RESET;
                    BankIntRec.SETRANGE(TransactionReferenceCode,Rec.TransactionReferenceCode);
                    BankIntRec.SETRANGE(AccountNumber,Rec.AccountNumber);
                    BankIntRec.SETRANGE(Scheduled,TRUE);
                    BankIntRec.SETRANGE(Select,TRUE);
                    BankIntRec.SETRANGE(Posted,FALSE);
                    IF BankIntRec.FIND('-') THEN BEGIN

                      ReceiptAmnt:=0;
                      ReceiptAmnt:=(BankIntRec.PaymentAmount*-1);

                      Receipt.RESET;
                      Receipt.SETRANGE(Posted,TRUE);
                      Receipt.SETRANGE("Student No.",BankIntRec.AccountNumber);
                      Receipt.SETRANGE("Bank Slip/Cheque No",BankIntRec.TransactionReferenceCode);
                      IF Receipt.FIND('-') THEN BEGIN

                        BankIntRec.Posted:=TRUE;
                        BankIntRec.PostedDate:=WORKDATE;
                        BankIntRec.PostedBy:=USERID;
                        BankIntRec.UpdatedDate:=WORKDATE;
                        BankIntRec.MODIFY;

                       // ERROR('The Reference No. %1 already exists',Receipt."Bank Slip/Cheque No");
                      END;

                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Customer No.",BankIntRec.AccountNumber); // Confirm if was posted
                        CustLedg.SETRANGE(CustLedg."Posting Date",BankIntRec.PaymentDate);
                        CustLedg.SETRANGE(CustLedg.Amount,ReceiptAmnt);
                        IF CustLedg.FIND('-') THEN BEGIN

                          Receipt.INIT;
                          Receipt."Receipt No.":=CustLedg."Document No.";
                          //Receipt.VALIDATE(Receipt."Receipt No.");
                          Receipt."Student No.":= BankIntRec.AccountNumber;
                          Receipt.Date:=BankIntRec.PaymentDate;
                          //Receipt."KCA Rcpt No":="KCA Receipt No";
                          Receipt."Payment Mode":=Receipt."Payment Mode"::Mpesa;
                          Receipt.Amount:=ABS(BankIntRec.PaymentAmount);
                          Receipt."Payment By":= BankIntRec.AccountName;
                          Receipt."Transaction Date":=BankIntRec.PaymentDate;
                          Receipt."Transaction Time":=TIME;
                          Receipt."User ID":=DATABASE.USERID;
                          IF Cust.GET(BankIntRec.AccountNumber) THEN
                          Receipt."Campus Code":=Cust."Global Dimension 1 Code";
                          Receipt."Bank Slip Date":=BankIntRec.PaymentDate;

                         BankIntSetup.RESET;
                         BankIntSetup.SETRANGE("Institution Code",BankIntRec.InstitutionCode);
                         IF BankIntSetup.FINDFIRST THEN
                         Receipt."Bank Code":=BankIntSetup.BankCode; //'5';
                         Receipt."Bank Slip/Cheque No":=BankIntRec.TransactionReferenceCode;

                          IF Cust.GET(BankIntRec.AccountNumber) THEN BEGIN
                            ProgSem.RESET;
                            ProgSem.SETRANGE(ProgSem.Current,TRUE);
                            ProgSem.SETRANGE(ProgSem.Campus,Cust."Global Dimension 1 Code");
                            ProgSem.SETRANGE(ProgSem."Programme Code",Cust."Global Dimension 2 Code");
                            IF ProgSem.FIND('-') THEN
                            Receipt.Semester:=ProgSem.Semester;
                          END;

                          Receipt.Posted:=TRUE;
                          Receipt.INSERT;

                        BankIntRec.Posted:=TRUE;
                        BankIntRec.PostedManually:=TRUE;
                        BankIntRec.PostedDate:=WORKDATE;
                        BankIntRec.PostedBy:=USERID;
                        BankIntRec.UpdatedDate:=WORKDATE;
                        BankIntRec."Receipt Manually Created":=TRUE;
                        BankIntRec.MODIFY;
                        MESSAGE('Receipt No %1 has been created!',Receipt."Receipt No.");
                        END ELSE ERROR('There is no matching document number with the selected transaction');

                    END;
                    END;
                end;
            }
            action("Create Batch Receipt")
            {
                Image = BOMLedger;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = false;
                PromotedOnly = false;

                trigger OnAction()
                var
                    ProgSem: Record "Programme Semesters";
                    CustLedg: Record "Cust. Ledger Entry";
                    ReceiptAmnt: Decimal;
                    BankIntSetup: Record "Bank Integration Setup";
                begin
                    IF CONFIRM('Are you sure you want to create batch receipts ?')=TRUE THEN BEGIN
                    BankIntRec.RESET;
                    //BankIntRec.SETRANGE(TransactionReferenceCode,TransactionReferenceCode);
                    //BankIntRec.SETRANGE(AccountNumber,AccountNumber);
                    BankIntRec.SETRANGE(Scheduled,TRUE);
                    BankIntRec.SETRANGE(Select,TRUE);
                    BankIntRec.SETRANGE(Posted,FALSE);
                    IF BankIntRec.FIND('-') THEN BEGIN
                    REPEAT

                      ReceiptAmnt:=0;
                      ReceiptAmnt:=(BankIntRec.PaymentAmount*-1);

                      Receipt.RESET;
                      Receipt.SETRANGE(Posted,TRUE);
                      Receipt.SETRANGE("Student No.",BankIntRec.AccountNumber);
                      Receipt.SETRANGE("Bank Slip/Cheque No",BankIntRec.TransactionReferenceCode);
                      IF Receipt.FIND('-') THEN BEGIN

                        //MESSAGE('The Reference No. %1 already exists',Receipt."Bank Slip/Cheque No");
                        BankIntRec.Select:=FALSE;
                        BankIntRec.Posted:=TRUE;
                        BankIntRec.Scheduled:=FALSE;
                        BankIntRec.PostedDate:=WORKDATE;
                        BankIntRec.PostedBy:=USERID;
                        BankIntRec.UpdatedDate:=WORKDATE;
                        BankIntRec.MODIFY;
                      END ELSE BEGIN

                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Customer No.",BankIntRec.AccountNumber); // Confirm if was posted
                        CustLedg.SETRANGE(CustLedg."Posting Date",BankIntRec.PaymentDate);
                        CustLedg.SETRANGE(CustLedg.Amount,ReceiptAmnt);
                        IF CustLedg.FIND('-') THEN BEGIN

                          Receipt.RESET;
                          Receipt.SETRANGE(Posted,TRUE);
                          Receipt.SETRANGE("Student No.",BankIntRec.AccountNumber);
                          Receipt.SETRANGE("Bank Slip/Cheque No",BankIntRec.TransactionReferenceCode);
                          IF NOT Receipt.FIND('-') THEN BEGIN

                              Receipt.INIT;
                              Receipt."Receipt No.":=CustLedg."Document No.";
                              //Receipt.VALIDATE(Receipt."Receipt No.");
                              Receipt."Student No.":= BankIntRec.AccountNumber;
                              Receipt.Date:=BankIntRec.PaymentDate;
                              //Receipt."KCA Rcpt No":="KCA Receipt No";
                              Receipt."Payment Mode":=Receipt."Payment Mode"::Mpesa;
                              Receipt.Amount:=ABS(BankIntRec.PaymentAmount);
                              Receipt."Payment By":= BankIntRec.AccountName;
                              Receipt."Transaction Date":=BankIntRec.PaymentDate;
                              Receipt."Transaction Time":=TIME;
                              Receipt."User ID":=DATABASE.USERID;
                              IF Cust.GET(BankIntRec.AccountNumber) THEN
                              Receipt."Campus Code":=Cust."Global Dimension 1 Code";
                              Receipt."Bank Slip Date":=BankIntRec.PaymentDate;

                             BankIntSetup.RESET;
                             BankIntSetup.SETRANGE("Institution Code",BankIntRec.InstitutionCode);
                             IF BankIntSetup.FINDFIRST THEN
                             Receipt."Bank Code":=BankIntSetup.BankCode; //'5';

                              Receipt."Bank Slip/Cheque No":=BankIntRec.TransactionReferenceCode;

                              IF Cust.GET(BankIntRec.AccountNumber) THEN BEGIN
                                ProgSem.RESET;
                                ProgSem.SETRANGE(ProgSem.Current,TRUE);
                                ProgSem.SETRANGE(ProgSem.Campus,Cust."Global Dimension 1 Code");
                                ProgSem.SETRANGE(ProgSem."Programme Code",Cust."Global Dimension 2 Code");
                                IF ProgSem.FIND('-') THEN
                                Receipt.Semester:=ProgSem.Semester;
                              END;

                              Receipt.Posted:=TRUE;
                              Receipt.INSERT;

                            BankIntRec.Select:=FALSE;
                            BankIntRec.Scheduled:=FALSE;
                            BankIntRec.Posted:=TRUE;
                            BankIntRec.PostedManually:=TRUE;
                            BankIntRec.PostedDate:=WORKDATE;
                            BankIntRec.PostedBy:=USERID;
                            BankIntRec.UpdatedDate:=WORKDATE;
                            BankIntRec."Receipt Manually Created":=TRUE;
                            BankIntRec.MODIFY;
                          END;
                       // MESSAGE('Receipt No %1 has been created!',Receipt."Receipt No.");
                        END ELSE BEGIN

                               BankIntRec.Select:=FALSE;
                                BankIntRec.Scheduled:=FALSE;
                               BankIntRec.MODIFY;
                              // ERROR('There is no matching document number with the selected transaction');
                           END
                           END
                    UNTIL BankIntRec.NEXT = 0;
                    END;
                    END;
                end;
            }
            action("Select All Scheduled")
            {
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = false;
                PromotedOnly = false;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to select all scheduled ?')=TRUE THEN BEGIN
                    BankIntRec.RESET;
                    BankIntRec.SETRANGE(Scheduled,TRUE);
                    BankIntRec.SETRANGE(Posted,FALSE);
                    IF BankIntRec.FIND('-') THEN BEGIN
                    REPEAT

                        BankIntRec.Select:=TRUE;
                        BankIntRec.MODIFY;

                    UNTIL BankIntRec.NEXT = 0;
                    END;
                    END;
                end;
            }
        }
        area(reporting)
        {
            action("Error Log")
            {
                Caption = 'Error Log';
                Image = ErrorLog;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;
                RunObject = Page 51523464;
                RunPageLink = "Student No."=FIELD(AccountNumber),
                              "Mpesa Ref No."=FIELD(TransactionReferenceCode);
            }
            group("&Function")
            {
                Caption = '&Function';
                action("Import Bank Entries")
                {
                    Caption = 'Import Bank Entries';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                       //TODO CLEAR(ImprortBankEntries);

                        IF CONFIRM('Import the bank entries for Period '+FORMAT(Rec.TransactionReferenceCode)+' ?') = TRUE THEN BEGIN
                        //TODO ImprortBankEntries.RUN();
                        END;
                    end;
                }
            }
        }
    }

    var
        Cust: Record Customer;
        LineNo: Integer;
        BankIntRec: Record "Bank Integration Receipt";
        GLEntry: Record "G/L Entry";
        GenJnLine: Record "Gen. Journal Line";
        Receipt: Record Receipt;
        "********": Integer;
        AppReceipt: Record "Application Receipt";
        Receipts: Record "Application Receipt";
        ReceiptItems: Record "Receipt Items";
        BackOffReceipt: Record Receipts;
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
        BankIntReceiptPost: Codeunit "Bank Integration";
        //TODO PostedReceipt: Report "Stage Charges";
        //TODO PostedAppReceipt: Report "Stage Charges";
        //TODO PostedBackOffReceipt: Report "51523001";
        //TODO ImprortBankEntries: XMLport "51523028";

    procedure PostBilling(var BankIntRec: Record "Bank Integration Receipt")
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
    begin
        
        WITH BankIntRec DO BEGIN
        
          Receipt.RESET;
          Receipt.SETRANGE(Posted,TRUE);
          Receipt.SETRANGE("Student No.",BankIntRec.AccountNumber);
          Receipt.SETRANGE("Bank Slip/Cheque No",BankIntRec.TransactionReferenceCode);
          IF Receipt.FIND('-') THEN
            ERROR('The Reference No. %1 already exists',Receipt."Bank Slip/Cheque No");
        
          IF Cust.GET(BankIntRec.AccountNumber) AND (Cust."Customer Type"=Cust."Customer Type"::Student) AND (Cust.Blocked=Cust.Blocked::" ") THEN  BEGIN
          Cust.TESTFIELD(Cust."Global Dimension 1 Code");
        
          StudentCharges.RESET;
          StudentCharges.SETRANGE(StudentCharges."Student No.",BankIntRec.AccountNumber);
          StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
          IF StudentCharges.FIND('-') THEN BEGIN
          REPEAT
          IF ((StudentCharges.Programme<>'GRADUATION') /*AND (NOT StudentCharges."Tuition Fee")*/) THEN BEGIN
            IF Cust.GET(BankIntRec.AccountNumber)  THEN BEGIN
              IF Cust."Government Sponsored?" THEN BEGIN
               IF NOT StudentCharges."Tuition Fee" AND (StudentCharges.Amount=0)THEN
                  ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description); //JKN 14 April 2020
              END
              ELSE BEGIN
                IF  (StudentCharges.Amount=0)THEN
                ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description); //JKN 14 April 2020
              END
            END;
          END;
          UNTIL StudentCharges.NEXT=0;
        
        IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
        EXIT;
        END;////JKN 14 April 2020
        END;
        
        
        IF Cust.GET(BankIntRec.AccountNumber) THEN BEGIN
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
        StudentCharges.SETRANGE(StudentCharges."Student No.",BankIntRec.AccountNumber);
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
        GenJnl."Posting Date":=StudentCharges.Date;//WorkDate;
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        //
        IF Cust.GET(BankIntRec.AccountNumber) THEN BEGIN
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":=BankIntRec.AccountNumber;
        END;
        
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
        
        GenJnl."Shortcut Dimension 2 Code":=StudentCharges.Programme;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Due Date":=DueDate;
        GenJnl.VALIDATE(GenJnl."Due Date");
        GenJnl."Shortcut Dimension 1 Code":=Cust."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        DeptCode:='';
        StudentCharges.CALCFIELDS(StudentCharges.Department);
      //todo  GenJnl."Department Code":=StudentCharges.Department;
      //todo  GenJnl.VALIDATE(GenJnl."Department Code");
        DeptCode:=StudentCharges.Department;
        IF GenJnl.Amount<>0 THEN
        GenJnl.INSERT;
        
        //Distribute Money
        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
        Stages.TESTFIELD(Stages."Distribution Account");
        //StudentCharges.TESTFIELD(StudentCharges.Distribution);
        IF Cust.GET(BankIntRec.AccountNumber) THEN BEGIN
        CustPostGroup.GET(Cust."Customer Posting Group");
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":=StudentCharges.Date;//WorkDate;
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
       //todo GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
      //todo  GenJnl.VALIDATE(GenJnl."Department Code");
        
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
        
        
        //MESSAGE('Billing Posted successfully.');
        
        
        //BILLING
        /*
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.","No.");
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        {
        StudentPayments.INIT;
        StudentPayments."Student No.":="No.";
        StudentPayments."User ID":=USERID;
        INSERT;
        }
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.","No.");
        
        FORM.RUN(67080,StudentPayments);
        */

    end;

    local procedure PostMpesaFn(var BankIntRec: Record "Bank Integration Receipt")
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
        WITH BankIntRec DO BEGIN
        
        IF Cust.GET(BankIntRec.AccountNumber) THEN  BEGIN
        Cust.TESTFIELD(Cust."Global Dimension 1 Code");
        DIM1:=Cust."Global Dimension 1 Code";
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.",BankIntRec.AccountNumber);
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        StudentPayments.INIT;
        StudentPayments."Student No.":=BankIntRec.AccountNumber;
        StudentPayments."Payment Mode":=StudentPayments."Payment Mode"::Mpesa;
        StudentPayments."Cheque No":=BankIntRec.TransactionReferenceCode;
        StudentPayments."Payment By":=BankIntRec.AccountNumber;
        StudentPayments."Bank Slip Date":=BankIntRec.PaymentDate;
        StudentPayments."Transaction Date":=BankIntRec.PaymentDate;
        StudentPayments."Bank No.":='5';
        
        ProgSem.RESET;
        ProgSem.SETRANGE(ProgSem.Current,TRUE);
        ProgSem.SETRANGE(ProgSem.Campus,Cust."Global Dimension 1 Code");
        ProgSem.SETRANGE(ProgSem."Programme Code",Cust."Global Dimension 2 Code");
        IF ProgSem.FIND('-') THEN
        StudentPayments.Semester:=ProgSem.Semester;
        
        
        
        StudentPayments."User ID":=USERID;
        StudentPayments.INSERT;
        COMMIT;
        
        
        StudentPayments.VALIDATE("Amount to pay",BankIntRec.PaymentAmount);
        StudentPayments.MODIFY;
        
        WITH StudentPayments DO BEGIN
          IF PaymentDate <= 20231231D THEN
            Semester:='TRIM3 23';
        
        IF PaymentDate > 20231231D THEN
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
        
        TotalApplied:=0;
        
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
        
        //("Amount to pay" - TotalApplied)
        //ERROR('%1',TotalApplied);
        /*IF "Amount to pay" > TotalApplied THEN BEGIN //JKN
        IF CONFIRM('There is an overpayment. Do you want to continue?',FALSE) = FALSE THEN BEGIN
        EXIT;
        END ELSE BEGIN
        OverPaid:=TRUE;
        END;*/ //JKN 14 April 2020
        
        IF "Amount to pay" <> TotalApplied THEN BEGIN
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
      //TODO  GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
        IF CReg. Modules <> CReg."Units Taken" THEN
        ERROR('Units Taken must be equal to the no of modules registered for.');//JKN 14 April 2020
        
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
       //TODO GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
     //TODO   GenJnl."Department Code":=StudentCharges.Department;
     //TODO   GenJnl.VALIDATE(GenJnl."Department Code");//JK
        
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
        
        
        
        /*
        //Post
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
        MODIFY;
        END;
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        */
        
        
        Cust.Status:=Cust.Status::Current;
        Cust.MODIFY;
        
        END ELSE BEGIN
        IF "Payment Mode"="Payment Mode"::"Applies to Overpayment" THEN
        ERROR('Overpayment must be applied manualy.'); //JKN 14 April 2020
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
        ERROR('Semester '+Semester+' with  Campus '+Cust."Global Dimension 1 Code"+' does not exists');
        END;
        END;
        END;
        //BKK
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
        //BKK
        
        
        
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
        
        
        CustLedg.RESET;
        CustLedg.SETRANGE(CustLedg."Customer No.","Student No.");
      //TODO  CustLedg.SETRANGE(CustLedg."Apply to",TRUE);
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
      //TODO  GenJnl."Department Code":=StudentCharges.Department;
    //TODO    GenJnl.VALIDATE(GenJnl."Department Code"); //JK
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
        //TODO ReceiptItems.Amount:=CustLedg."Amount Applied";
         ReceiptItems.Programme:=StudentCharges.Programme;
       //TODO  ReceiptItems.Balance:=CustLedg."Remaining Amount" - CustLedg."Amount Applied";
         ReceiptItems.Campus := Cust."Global Dimension 1 Code";
         ReceiptItems.INSERT;
                //Replicator
                TableNo:=39106371;
                Custom_Log.Insert_Rec(TableNo,'Receipt No.='+LastReceiptNo+',Transaction ID='+CustLedg."Document No."
                +',Description='+CustLedg.Description,'INS');
        
        END;
      //TODO  CustLedg."Apply to":=FALSE;
      //TOOD  CustLedg."Amount Applied":=0;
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
        GenJnl."Account No.":='5';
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
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnl);
        //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnl);
        END;
        
        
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
        Receipt."Transaction Date":=WORKDATE;
        Receipt."Transaction Time":=TIME;
        Receipt."User ID":=DATABASE.USERID;
        IF Cust.GET("Student No.") THEN
        Receipt."Campus Code":=Cust."Global Dimension 1 Code";
        Receipt."Bank Slip Date":="Bank Slip Date";
        Receipt."Bank Code":="Bank No.";
        Receipt."Bank Slip/Cheque No":=BankIntRec.TransactionReferenceCode;
        Receipt.Semester:=Semester;
        Receipt.Posted:=TRUE;
        Receipt.INSERT;
        END;
        
        
         /* GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",'CASH RECEI');
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",'STUD PAY');
            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnLine);
        
        
        MpesaRec.RESET;
        MpesaRec.SETRANGE(TransID,'OCI5UTWDOH');
        MpesaRec.SETRANGE(Posted,FALSE);
        IF MpesaRec.FINDSET THEN BEGIN*/
        
            BankIntRec.Posted:=TRUE;
            BankIntRec.PostedManually:=TRUE;
            BankIntRec.PostedDate:=WORKDATE;
            BankIntRec.PostedBy:=USERID;
            BankIntRec.UpdatedDate:=WORKDATE;
            BankIntRec.MODIFY;
        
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
           ClassAllowance."Posting Date":=WORKDATE;
           ClassAllowance."No. Series":=GenSetUp."Class Allowance Nos";
           ClassAllowance.INSERT;
    end;

    local procedure "*******PostApplicationReceipt*********"()
    begin
    end;

    procedure CreateApplicationReceipt(var AppCode: Code[30])
    var
        AppReceiptLine: Record "Application Receipt Lines";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GenSetup: Record "General Set-Up";
        Charges: Record Charge;
        Prog: Record Programme;
        AppFeeAmnt: Decimal;
        ChargeCode: Code[20];
        PaymentRefCode: Code[20];
        PaymentRefCodeDate: Date;
        MpesaRec: Record MPESA;
    begin
        //JK - 24th May 2020 -  DISCUSS HOW TO POST EXTRA AMOUNTS WHEN APP IS MORE THAN SET APP CHARGE AMOUNT

        AppFeeAmnt:=0;
        ChargeCode:='';
        PaymentRefCode:='';
        PaymentRefCodeDate:=0D;

        IF AppRec.GET(AppCode) THEN BEGIN
         AppRec.TESTFIELD("First Choice Course");
         Prog.GET(AppRec."First Choice Course");

          Charges.RESET;
          Charges.SETRANGE("Programme Category",Prog."Programme Category");
          IF Charges.FIND('-')THEN
            ChargeCode:=Charges.Code;

          MpesaRec.RESET;
          MpesaRec.SETRANGE(Posted,FALSE);
          MpesaRec.SETRANGE(StudentNo,AppCode);
          IF MpesaRec.FIND('-') THEN BEGIN
            PaymentRefCode:= MpesaRec.TransID;
            PaymentRefCodeDate:=MpesaRec.TransDate;
            AppFeeAmnt:=MpesaRec.TransAmount;
          END;

          IF AppFeeAmnt = 0 THEN
            ERROR('Application Fee Amount Cannot be 0 for Programme %1',AppRec."First Choice Course");

          GenSetup.GET;
          AppReceipt.INIT;
          AppReceipt."Receipt No.":=NoSeriesMgt.GetNextNo(GenSetup."Application Receipt Nos",TODAY,TRUE);
          AppReceipt.Application:=AppCode;
          AppReceipt.VALIDATE(Application);
          AppReceipt."Campus Code":=AppRec.Campus;
          AppReceipt.Campus:=AppRec.Campus;
          AppReceipt.Programme:=AppRec."First Choice Course";
          AppReceipt."Journal Template Name":=GenSetup."Receipt Journal Template Name";
          AppReceipt."Jounal Batch Name":=GenSetup."Receipt Jounal Batch Name";
          AppReceipt."Receipt Date":=WORKDATE;
          AppReceipt."Payment Document No.":= PaymentRefCode;
          AppReceipt."Payment Document Date":=PaymentRefCodeDate;

          AppReceipt.Status:=AppReceipt.Status::New;
          AppReceipt."Bank Code" := '5';
         //TODO AppReceipt."Payment Mode":=AppReceipt."Payment Mode"::PDQ;
          IF NOT AppReceipt.GET(AppReceipt."Receipt No.") THEN
          AppReceipt.INSERT(TRUE)
          ELSE AppReceipt.MODIFY(TRUE);

          AppReceiptLine.INIT;
          AppReceiptLine.Application:=AppReceipt.Application;
          AppReceiptLine."Charge ID":=ChargeCode;
          AppReceiptLine."Line No":=1000;
          AppReceiptLine.Amount:=AppFeeAmnt;
          AppReceiptLine."Journal Template Name":=GenSetup."Receipt Journal Template Name";
          AppReceiptLine."Jounal Batch Name":=GenSetup."Receipt Jounal Batch Name";
          AppReceiptLine.Apply:=TRUE;
          IF NOT AppReceiptLine.GET(AppReceipt.Application,AppReceiptLine."Charge ID",AppReceiptLine."Line No") THEN //No.,Charge ID,Line No,Application
          AppReceipt.INSERT(TRUE)
          ELSE AppReceipt.MODIFY(TRUE);

          //Post Receipt
          DeleteJournalLines;
          CreateGLEntries(AppReceipt);

        END;
    end;

    procedure CreateGLEntries(var AppReceiptRec: Record "Application Receipt")
    begin
        WITH AppReceiptRec DO BEGIN
        Line := Line + 1000;
        AHeader.RESET;
        AHeader.SETRANGE(AHeader."Receipt No.","Receipt No.");
        AHeader.SETRANGE(AHeader.Posted,FALSE);
        IF AHeader.FIND('-') THEN BEGIN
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
          END ELSE
           ERROR('The Charge %1 does not have a G/L Account code',Charges.Code);
          GenJnl.VALIDATE(GenJnl."Account No.");
          GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"Bank Account";
          GenJnl."Bal. Account No.":=AHeader."Bank Code";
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
       //TODO   GenJnl."Payment Mode" := AHeader."Payment Mode";
          GenJnl."Shortcut Dimension 1 Code":=AHeader."Campus Code";
       //TODO   GenJnl."Department Code":=AHeader."Department Code";
          GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
       //TODO   GenJnl.VALIDATE(GenJnl."Department Code");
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

    procedure CreateReceipt(var ReceiptNo: Code[10])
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

    procedure DeleteJournalLines()
    var
        GenSetup: Record "General Set-Up";
    begin
        GenSetup.GET;

        GenJnl.RESET;
        GenJnl.SETRANGE(GenJnl."Journal Template Name",GenSetup."Receipt Journal Template Name");
        GenJnl.SETRANGE(GenJnl."Journal Batch Name",GenSetup."Receipt Jounal Batch Name");
        IF GenJnl.FIND('-') THEN
         GenJnl.DELETEALL;
    end;

    procedure PostJournalLines(var AppReceiptRec: Record "Application Receipt"): Boolean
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

    local procedure "************Log Errors***********"()
    begin
    end;
}

