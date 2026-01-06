page 51523242 "Student Payments Form"
{
    PageType = Card;
    ApplicationArea = All;
    Permissions = TableData 21 = rm;
    SourceTable = "Student Payments";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Student No."; Rec."Student No.")
                {
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {

                    trigger OnValidate()
                    begin
                        Rec."Transaction Date" := WORKDATE;
                        ApplicationEnable := TRUE;

                        IF Rec."Payment Mode" <> Rec."Payment Mode"::Cash THEN
                            "Amount to payEnable" := FALSE;

                        IF ((Rec."Payment Mode" = Rec."Payment Mode"::"Banker's Cheque") OR (Rec."Payment Mode" = Rec."Payment Mode"::"Bank Slip") OR
                        (Rec."Payment Mode" = Rec."Payment Mode"::Cheque) OR (Rec."Payment Mode" = Rec."Payment Mode"::"Money Order") OR (Rec."Payment Mode" = Rec."Payment Mode"::"Applies to Overpayment") OR
                        (Rec."Payment Mode" = Rec."Payment Mode"::Cash)) OR (Rec."Payment Mode" = Rec."Payment Mode"::"EFT CREDIT") THEN BEGIN
                            "Cheque NoEnable" := TRUE;
                            "Drawer NameEnable" := TRUE;
                            //CurrForm."Drawer's Bank".ENABLED:=TRUE;
                            //CurrForm."Drawer's Branch Code".ENABLED:=TRUE;
                            "Bank No.Enable" := TRUE;
                            "Amount to payEnable" := TRUE;
                            "Bank Slip DateEnable" := TRUE;
                            "Unref. Entry No.Enable" := FALSE;

                            IF BankRec.GET(Rec."Bank No.") THEN;
                            //"Drawer Name":=BankRec.Contact;

                        END ELSE BEGIN

                            "Cheque NoEnable" := FALSE;
                            "Drawer NameEnable" := FALSE;
                            //CurrForm."Drawer's Bank".ENABLED:=FALSE;
                            //CurrForm."Drawer's Branch Code".ENABLED:=FALSE;
                            //CurrForm."Bank No.".ENABLED:=FALSE;
                            "Amount to payEnable" := FALSE;
                            "Bank Slip DateEnable" := FALSE;
                            "Unref. Entry No.Enable" := FALSE;
                            "Staff Invoice No.Enable" := FALSE;
                            "Staff DescriptionEnable" := FALSE;


                        END;

                        IF Rec."Payment Mode" = Rec."Payment Mode"::Unreferenced THEN BEGIN
                            "Bank No.Enable" := FALSE;
                            "Unref. Entry No.Enable" := TRUE;
                            Rec."Bank No." := '';
                            ApplicationEnable := FALSE;

                        END;


                        IF Rec."Payment Mode" = Rec."Payment Mode"::Bursary THEN
                            "Amount to payEnable" := TRUE;

                        IF Rec."Payment Mode" = Rec."Payment Mode"::"Money Order" THEN
                            Rec."Bank No." := 'BFS';



                        IF Rec."Payment Mode" = Rec."Payment Mode"::PDQ THEN BEGIN
                            "Applies to Doc NoEnable" := FALSE;
                            "Apply to OverpaymentEnable" := TRUE;
                        END ELSE
                            "Apply to OverpaymentEnable" := FALSE;

                        IF Rec."Payment Mode" = Rec."Payment Mode"::Bursary THEN BEGIN
                            "Staff Invoice No.Enable" := TRUE;
                            "Staff DescriptionEnable" := TRUE;
                            "Bank No.Enable" := FALSE;
                            "Bank No.Enable" := FALSE;
                            "Amount to payEnable" := FALSE;
                        END ELSE BEGIN
                            "Bank No.Enable" := TRUE;
                            "Bank No.Enable" := TRUE;
                            "Amount to payEnable" := TRUE;

                        END;

                        IF Rec."Payment Mode" = Rec."Payment Mode"::CDF THEN BEGIN
                            "Bank No.Enable" := FALSE;
                            "Bank No.Enable" := FALSE;
                            "Amount to payEnable" := TRUE;
                            "Payment ByEnable" := TRUE;
                        END;
                        IF ((Rec."Payment Mode" = Rec."Payment Mode"::Mpesa) OR (Rec."Payment Mode" = Rec."Payment Mode"::Sponsor)) THEN BEGIN
                            "Bank No.Enable" := FALSE;
                            "Bank No.Enable" := FALSE;
                            "Amount to payEnable" := TRUE;
                            "Payment ByEnable" := TRUE;
                            "CDF AccountEnable" := TRUE;
                            "CDF DescriptionEnable" := TRUE;
                        END;

                        BankName := '';
                        BankAcc.RESET;
                        BankAcc.SETRANGE(BankAcc."No.", Rec."Bank No.");
                        IF BankAcc.FIND('-') THEN BEGIN
                            BankName := BankAcc.Name;
                        END;
                    end;
                }
                field("Payment By"; Rec."Payment By")
                {
                    Enabled = "Payment ByEnable";
                }
                field("Cheque No"; Rec."Cheque No")
                {
                    Caption = 'Reference No.';
                    Enabled = "Cheque NoEnable";

                    trigger OnValidate()
                    begin
                        IF (Rec."Cheque No" = '') THEN ERROR('Reference Number must have a value');
                    end;
                }
                field("Drawer's Name"; Rec."Drawer's Name")
                {
                }
                field("Amount to pay"; Rec."Amount to pay")
                {
                }
                field("Bank Slip Date"; Rec."Bank Slip Date")
                {
                    Enabled = "Bank Slip DateEnable";
                }
                field("Bank No."; Rec."Bank No.")
                {
                }
                field("Bank Name"; BankName)
                {
                    Caption = 'Bank Name';
                    Editable = false;
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Applies to Doc No"; Rec."Applies to Doc No")
                {
                    Enabled = "Applies to Doc NoEnable";
                }
                field("Unref. Entry No."; Rec."Unref. Entry No.")
                {
                    Enabled = "Unref. Entry No.Enable";
                }
                field("User ID"; Rec."User ID")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
        area(processing)
        {
            action(Post)
            {
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //Mpesa/Bank Integration Check
                    MpesaRec.RESET;
                    MpesaRec.SETRANGE(TransactionReferenceCode, Rec."Cheque No"); //OCR62VOE6O|OCR72HVLH9|OCR82R4WX0|OCR92X9C6H|OCU24ZWLA0
                    MpesaRec.SETRANGE(Posted, TRUE);
                    IF MpesaRec.FIND('-') THEN BEGIN

                        Receipt.RESET;
                        Receipt.SETRANGE(Posted, TRUE);
                        Receipt.SETRANGE("Bank Slip/Cheque No", MpesaRec.TransactionReferenceCode);
                        IF Receipt.FIND('-') THEN
                            ERROR('The Mpesa Transaction ID %1 has already been posted in Receipt No.%2', MpesaRec.TransactionReferenceCode, Receipt."Receipt No.");
                    END;

                    //Mpesa/Bank Integration Check *****End


                    IF Cust.GET(Rec."Student No.") THEN BEGIN
                        Cust.TESTFIELD(Cust."Global Dimension 1 Code");
                        DIM1 := Cust."Global Dimension 1 Code";
                    END;
                    Rec.TESTFIELD(Semester);
                    IF Rec."Payment Mode" = Rec."Payment Mode"::Sponsor THEN
                        Rec.TESTFIELD("Sponsor No");

                    Rec.TESTFIELD("Transaction Date");
                    REC.TESTFIELD("Payment Mode");
                    IF Rec."Cheque No" = '' THEN
                        ERROR('Please Enter the Reference No.');


                    //IF COMPANYNAME = 'Kenya College of Accountancy 2' THEN
                    //TESTFIELD("KCA Receipt No");
                    LastRegNo := '';

                    IF CONFIRM('Do you want to post the transaction?', TRUE) = FALSE THEN BEGIN
                        EXIT;
                    END;
                    IF Rec."Payment Mode" = Rec."Payment Mode"::"Bank Slip" THEN
                        Rec.TESTFIELD("Bank Slip Date");
                    //TONY CODE
                    Rec.CALCFIELDS(Balance);

                    IF Rec."Amount to pay" < Rec.Balance THEN BEGIN
                        CrseReg.RESET;
                        CrseReg.SETRANGE(CrseReg."Student No.", Rec."Student No.");
                        //CrseReg.SETRANGE(CrseReg.Posted,TRUE);
                        //CrseReg.SETRANGE(CrseReg.Penalized,FALSE);
                        //CrseReg.SETRANGE(CrseReg.Reversed,FALSE);
                        CrseReg.SETRANGE(CrseReg.Semester, Rec.Semester);
                        //CrseReg.SETCURRENTKEY("Registration Date","Student No.",Programme,Stage,"Reg. Transacton ID");
                        //CrseReg.ASCENDING := FALSE;
                        IF CrseReg.FIND('-') THEN
                            IF (CrseReg.Penalized = FALSE) AND (CrseReg.Reversed = FALSE) THEN BEGIN
                                //ERROR(CrseReg.Programme);
                                IF Prg.GET(CrseReg.Programme) THEN
                                    IF Prg."Charge Penalty" = TRUE THEN
                                        IF CrseReg.Penalized = FALSE THEN BEGIN
                                            IF CONFIRM('The Amount being paid is less than the Account Balance, This will create a penalty charge', FALSE) = TRUE THEN BEGIN
                                                //CREATE PENALTY CHARGE
                                                PenaltyCharge.INIT;
                                                PenaltyCharge.Programme := CrseReg.Programme;
                                                PenaltyCharge.Stage := CrseReg.Stage;
                                                PenaltyCharge.Semester := CrseReg.Semester;
                                                PenaltyCharge."Student No." := Rec."Student No.";
                                                PenaltyCharge."Reg. Transacton ID" := CrseReg."Reg. Transacton ID";
                                                PenaltyCharge."Transaction Type" := StudentCharges."Transaction Type"::"Stage Fees";
                                                PenaltyCharge.Date := WORKDATE;
                                                ChargesPen.RESET;
                                                ChargesPen.SETRANGE(ChargesPen.Penalty, TRUE);
                                                IF ChargesPen.FIND('-') THEN BEGIN
                                                    PenaltyCharge.Code := ChargesPen.Code;
                                                    PenaltyCharge.Description := ChargesPen.Description;
                                                    PenaltyCharge.Amount := ChargesPen.Amount;
                                                    PenaltyCharge.Charge := TRUE;
                                                    PenaltyCharge.Recognized := FALSE;
                                                    PenaltyCharge."Transacton ID" := '';
                                                    PenaltyCharge.VALIDATE(PenaltyCharge."Transacton ID");
                                                    PenaltyCharge.INSERT;
                                                END;
                                                //END PENALTY CHARGE
                                            END;
                                        END;
                                CrseReg.Penalized := TRUE;
                                CrseReg.MODIFY;
                            END;
                    END;
                    //END TONY CODE

                    TotalApplied := 0;

                    CustLedg.RESET;
                    CustLedg.SETRANGE(CustLedg."Customer No.", Rec."Student No.");
                    //todo  CustLedg.SETRANGE(CustLedg."Apply to", TRUE);
                    CustLedg.SETRANGE(CustLedg.Open, TRUE);
                    CustLedg.SETRANGE(CustLedg.Reversed, FALSE);
                    CustLedg.SETFILTER("Posting Date", '<=%1', Rec."Transaction Date"); // CBSL JKN to skip application -28th March 2024
                    IF CustLedg.FIND('-') THEN BEGIN
                        REPEAT
                        //todo TotalApplied := TotalApplied + CustLedg."Amount Applied";
                        UNTIL CustLedg.NEXT = 0;
                    END;

                    //("Amount to pay" - TotalApplied)
                    //ERROR('%1',TotalApplied);
                    IF Rec."Amount to pay" <> TotalApplied THEN BEGIN
                        IF CONFIRM('There is an overpayment. Do you want to continue?', FALSE) = FALSE THEN BEGIN
                            EXIT;
                        END ELSE BEGIN
                            OverPaid := TRUE;
                        END;

                    END;



                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'CASH RECEI');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;

                    GenSetUp.GET();

                    //Charge Student if not charged
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."Student No.");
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
                            GenJnl."Posting Date" := Rec."Transaction Date";
                            GenJnl."Document No." := StudentCharges."Transacton ID";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            //
                            IF Cust.GET(Rec."Student No.") THEN BEGIN

                                IF Cust."Bill-to Customer No." <> '' THEN
                                    GenJnl."Account No." := Cust."Bill-to Customer No."
                                ELSE
                                    GenJnl."Account No." := Rec."Student No.";
                            END;

                            GenJnl.Amount := StudentCharges.Amount;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := StudentCharges.Description;
                            //todo  GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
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
                                                IF CReg.Modules <> CReg."Units Taken" THEN
                                                    ERROR('Units Taken must be equal to the no of modules registered for.');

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
                            IF Rec."Payment Mode" = Rec."Payment Mode"::"Applies to Overpayment" THEN BEGIN
                                IF StudentCharges."Apply to" = TRUE THEN BEGIN
                                    //GenJnl."Applies-to Doc. Type":=GenJnl."Applies-to Doc. Type"::Payment;
                                    GenJnl."Applies-to Doc. No." := Rec."Applies to Doc No";
                                    GenJnl.VALIDATE(GenJnl."Applies-to Doc. No.")
                                END;
                            END;
                            StudentCharges.CALCFIELDS(StudentCharges.Department);
                            //todo  GenJnl."Department Code" := StudentCharges.Department;
                            //todo GenJnl.VALIDATE(GenJnl."Department Code");//JK
                            GenJnl.INSERT;

                            //Distribute Money
                            IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                    IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                                        Stages.TESTFIELD(Stages."Distribution Account");
                                        StudentCharges.TESTFIELD(StudentCharges.Distribution);
                                        IF Cust.GET(Rec."Student No.") THEN BEGIN
                                            CustPostGroup.GET(Cust."Customer Posting Group");

                                            GenJnl.INIT;
                                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                                            GenJnl."Posting Date" := Rec."Transaction Date";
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
                                            //todo GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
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
                                            // GenJnl."Department Code" := StudentCharges.Department;
                                            // GenJnl.VALIDATE(GenJnl."Department Code");//JK//todo

                                            GenJnl.INSERT;

                                        END;
                                    END;
                                END;
                            END;
                            //End Distribution


                            StudentCharges.Recognized := TRUE;
                            IF Rec."Payment Mode" = Rec."Payment Mode"::"Applies to Overpayment" THEN BEGIN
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



                        /*
                        //Post
                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
                        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
                       Rec.MODIFY;
                        END;

                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name",'CASH RECEI');
                        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                        GenJnl.DELETEALL;
                        */


                        //todo Cust.Status := Cust.Status::Current;
                        Cust.MODIFY;

                    END ELSE BEGIN
                        IF Rec."Payment Mode" = Rec."Payment Mode"::"Applies to Overpayment" THEN
                            ERROR('Overpayment must be applied manualy.');
                    END;

                    /////////////////////////////////////////////////////////////////////////////////
                    //Receive payments
                    IF Rec."Payment Mode" <> Rec."Payment Mode"::"Applies to Overpayment" THEN BEGIN

                        //Over Payment
                        TotalApplied := 0;
                        //Cust1.RESET;
                        //Cust1.SETRANGE(Cust1."No.","Student No.");
                        //IF Cust1.FIND('-') THEN BEGIN

                        //END;



                        //Update Class Period
                        IF Cust.GET(Rec."Student No.") THEN BEGIN
                            Cust.CALCFIELDS(Cust.Balance);
                            IF (Cust.Balance - Rec."Amount to pay") < 1 THEN BEGIN

                                Sems.RESET;
                                Sems.SETRANGE(Sems.Code, Rec.Semester);
                                Sems.SETRANGE(Sems.Campus, Cust."Global Dimension 1 Code");
                                IF Sems.FIND('-') THEN BEGIN

                                    Sems.TESTFIELD(Sems.From);
                                    Sems.TESTFIELD(Sems."To");
                                    Cust."Allow Entrance From" := Sems.From;
                                    Cust."Allow Entrance To" := Sems."To";
                                    Cust.SmartRead := 'Y';
                                    Cust.MODIFY;
                                    InsertClassAll(Rec."Student No.", Sems.From, Sems."To");
                                END ELSE BEGIN
                                    ERROR('Semester ' + Rec.Semester + ' with  Campus ' + Cust."Global Dimension 1 Code" + ' does not exists');
                                END;
                            END;
                        END;
                        //BKK
                        GenSetUp.GET();
                        GenSetUp.TESTFIELD(GenSetUp."Receipt Nos.");
                        "No.Series".RESET;
                        "No.Series".SETRANGE("No.Series"."Series Code", GenSetUp."Receipt Nos.");
                        "No.Series".SETFILTER("No.Series"."Starting Date", '<=%1', 20241102D);
                        IF "No.Series".FIND('+') THEN BEGIN
                            LastReceiptNo := INCSTR("No.Series"."Last No. Used");
                            "No.Series"."Last No. Used" := LastReceiptNo;
                            "No.Series".MODIFY;
                        END;
                        //BKK



                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Customer No.", Rec."Student No.");
                        //todo  CustLedg.SETRANGE(CustLedg."Apply to", TRUE);
                        CustLedg.SETRANGE(CustLedg.Open, TRUE);
                        CustLedg.SETRANGE(CustLedg.Reversed, FALSE);
                        CustLedg.SETFILTER("Posting Date", '<=%1', Rec."Transaction Date"); // CBSL JKN to skip application -28th March 2024
                        IF CustLedg.FIND('-') THEN BEGIN
                            REPEAT
                            //TODO TotalApplied := TotalApplied + CustLedg."Amount Applied";
                            UNTIL CustLedg.NEXT = 0;
                        END;


                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Customer No.", Rec."Student No.");
                        //TODO  CustLedg.SETRANGE(CustLedg."Apply to", TRUE);
                        CustLedg.SETRANGE(CustLedg.Open, TRUE);
                        CustLedg.SETRANGE(CustLedg.Reversed, FALSE);
                        CustLedg.SETFILTER("Posting Date", '<=%1', Rec."Transaction Date"); // CBSL JKN to skip application -28th March 2024
                        IF CustLedg.FIND('-') THEN BEGIN


                            //Receipt.RESET;
                            //Receipt.SETRANGE(Receipt."Student No.","Student No."); //RONO-15/07/09
                            //IF Receipt.FIND('+') THEN BEGIN

                            REPEAT
                                CustLedg.CALCFIELDS(CustLedg."Remaining Amount");

                                GenJnl.INIT;
                                GenJnl."Line No." := GenJnl."Line No." + 10000;
                                GenJnl."Posting Date" := Rec."Transaction Date";
                                GenJnl."Document No." := LastReceiptNo;
                                GenJnl.VALIDATE(GenJnl."Document No.");
                                GenJnl."Journal Template Name" := 'CASH RECEI';
                                GenJnl."Journal Batch Name" := 'STUD PAY';
                                GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                                IF Cust.GET(Rec."Student No.") THEN BEGIN
                                    IF Cust."Bill-to Customer No." <> '' THEN
                                        GenJnl."Account No." := Cust."Bill-to Customer No."
                                    ELSE
                                        GenJnl."Account No." := Rec."Student No.";
                                END;
                                //TODO  GenJnl.Amount := CustLedg."Amount Applied" * -1;
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.VALIDATE(GenJnl.Amount);
                                GenJnl.Description := CustLedg.Description;
                                StudentCharges.RESET;
                                StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                                IF StudentCharges.GET(CustLedg."Document No.", Rec."Student No.") THEN BEGIN
                                    //TODO  GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";

                                    StudentCharges.CALCFIELDS(StudentCharges.Department);
                                    // GenJnl."Department Code" := StudentCharges.Department;
                                    // GenJnl.VALIDATE(GenJnl."Department Code"); //JK//TODO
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
                                    IF StudentCharges.GET(CustLedg."Document No.", Rec."Student No.") THEN BEGIN
                                        ReceiptItems.Code := StudentCharges.Code;
                                        ReceiptItems."Reg. No" := StudentCharges."Reg. Transacton ID";
                                        LastRegNo := StudentCharges."Reg. Transacton ID";
                                    END;
                                    //ReceiptItems."Uniq No 2":=CustLedg."Entry No.";
                                    ReceiptItems."Student No." := Rec."Student No.";
                                    ReceiptItems.Description := CustLedg.Description;
                                    //TODO  ReceiptItems.Amount := CustLedg."Amount Applied";
                                    ReceiptItems.Programme := StudentCharges.Programme;
                                    //TODO ReceiptItems.Balance := CustLedg."Remaining Amount" - CustLedg."Amount Applied";
                                    ReceiptItems.Campus := Cust."Global Dimension 1 Code";
                                    ReceiptItems.INSERT;
                                    //Replicator
                                    TableNo := 39106371;
                                    //TODO  Custom_Log.Insert_Rec(TableNo, 'Receipt No.=' + LastReceiptNo + ',Transaction ID=' + CustLedg."Document No." + ',Description=' + CustLedg.Description, 'INS');

                                END;
                                // CustLedg."Apply to" := FALSE;
                                // CustLedg."Amount Applied" := 0;//TODO
                                CustLedg.MODIFY;


                            UNTIL CustLedg.NEXT = 0;


                            //END;

                        END;

                        //Over Payment
                        IF Rec."Amount to pay" <> TotalApplied THEN BEGIN
                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := Rec."Transaction Date";
                            GenJnl."Document No." := LastReceiptNo;
                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            GenJnl."Account No." := Rec."Student No.";
                            GenJnl.Amount := (Rec."Amount to pay" - TotalApplied) * -1;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := 'Over Payment';
                            GenJnl."Shortcut Dimension 1 Code" := DIM1;
                            GenJnl.INSERT;




                            ReceiptItems.INIT;
                            ReceiptItems."Receipt No" := LastReceiptNo;
                            ReceiptItems.Code := 'OP';
                            ReceiptItems.Description := 'Over Payment';
                            ReceiptItems.Amount := Rec."Amount to pay" - TotalApplied;
                            ReceiptItems."Reg. No" := LastRegNo;
                            IF Cust.GET(Rec."Student No.") THEN
                                ReceiptItems.Campus := Cust."Global Dimension 1 Code";

                            IF NOT ReceiptItems2.GET(ReceiptItems."Receipt No", ReceiptItems."Uniq No 2", ReceiptItems."Transaction ID", ReceiptItems.Description
                            ,
                            ReceiptItems."Line No") THEN
                                ReceiptItems.INSERT;





                        END;

                        IF Rec."Payment Mode" = Rec."Payment Mode"::Sponsor THEN BEGIN
                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := Rec."Transaction Date";
                            GenJnl."Document No." := LastReceiptNo;
                            GenJnl."External Document No." := Rec."Cheque No";
                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            GenJnl."Account No." := Rec."Sponsor No";
                            GenJnl.Amount := Rec."Amount to pay";
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := Cust.Name;
                            GenJnl.INSERT;

                        END ELSE BEGIN
                            //Sponsor

                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := Rec."Transaction Date";
                            GenJnl."Document No." := LastReceiptNo;
                            GenJnl."External Document No." := Rec."Cheque No";
                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'CASH RECEI';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::"Bank Account";
                            GenJnl."Account No." := Rec."Bank No.";
                            GenJnl.Amount := Rec."Amount to pay";
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := Cust.Name;
                            GenJnl.INSERT;

                        END;

                        //Post

                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name", 'CASH RECEI');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnl);
                            //MODIFY;
                        END;
                        CustLedg.RESET;
                        CustLedg.SETRANGE(CustLedg."Document No.", LastReceiptNo); // Confirm if was posted
                        IF CustLedg.FIND('-') THEN BEGIN
                            Receipt.INIT;
                            Receipt."Receipt No." := LastReceiptNo;
                            //Receipt.VALIDATE(Receipt."Receipt No.");
                            Receipt."Student No." := Rec."Student No.";
                            Receipt.TESTFIELD(Receipt."Student No.");
                            Receipt.Date := Rec."Transaction Date";
                            Receipt."KCA Rcpt No" := Rec."KCA Receipt No";
                            Receipt."Payment Mode" := Rec."Payment Mode";
                            Receipt.Amount := Rec."Amount to pay";
                            Receipt."Payment By" := Rec."Payment By";
                            Receipt."Transaction Date" := WORKDATE;
                            Receipt."Transaction Time" := TIME;
                            Receipt."User ID" := DATABASE.USERID;
                            IF Cust.GET(Rec."Student No.") THEN
                                Receipt."Campus Code" := Cust."Global Dimension 1 Code";
                            Receipt."Bank Slip Date" := Rec."Bank Slip Date";
                            Receipt."Bank Code" := Rec."Bank No.";
                            Receipt."Bank Slip/Cheque No" := Rec."Cheque No";//JK Mpesa Restriction
                            Receipt.Posted := TRUE;
                            Receipt.Semester := REC.Semester;
                            Receipt.INSERT;
                        END;



                        //MESSAGE('Transaction posted successfully.');

                        IF COMPANYNAME <> 'Kenya College of Accountancy 2' THEN BEGIN
                            Receipts.RESET;
                            Receipts.SETCURRENTKEY(Receipts."Receipt No.");
                            Receipts.SETRANGE(Receipts."Receipt No.", LastReceiptNo);
                            IF Receipts.FIND('-') THEN
                                REPORT.RUN(51523083, FALSE, FALSE, Receipts);
                        END;


                    END;
                    CurrPage.CLOSE;

                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IF Cust.GET(rEC."Student No.") THEN BEGIN
            Cust.CALCFIELDS(Cust."Balance (LCY)");
            Cust.TESTFIELD(Cust."Global Dimension 1 Code");
            CReg.RESET;
            CReg.SETCURRENTKEY("Reg. Transacton ID", "Student No.", Programme, Semester, Stage);
            CReg.SETRANGE(CReg."Student No.", rEC."Student No.");
            CReg.SETRANGE(CReg."Current Semester", TRUE);
            IF CReg.FIND('+') THEN
                Rec.Semester := CReg.Semester;
        END;
    end;

    trigger OnAfterGetRecord()
    begin
        //"Bank No.":='';

        IF Rec."Payment Mode" <> Rec."Payment Mode"::Cash THEN
            "Amount to payEnable" := FALSE;

        IF ((Rec."Payment Mode" = Rec."Payment Mode"::"Banker's Cheque") OR (Rec."Payment Mode" = Rec."Payment Mode"::"Bank Slip") OR
        (Rec."Payment Mode" = Rec."Payment Mode"::Cheque)) THEN BEGIN
            "Cheque NoEnable" := TRUE;
            "Drawer NameEnable" := TRUE;
            //CurrForm."Drawer's Bank".ENABLED:=TRUE;
            //CurrForm."Drawer's Branch Code".ENABLED:=TRUE;
            "Bank No.Enable" := TRUE;
            "Amount to payEnable" := TRUE;
            "Bank Slip DateEnable" := TRUE;

        END ELSE BEGIN

            "Cheque NoEnable" := FALSE;
            "Drawer NameEnable" := FALSE;
            //CurrForm."Drawer's Bank".ENABLED:=FALSE;
            //CurrForm."Drawer's Branch Code".ENABLED:=FALSE;
            //CurrForm."Bank No.".ENABLED:=FALSE;
            "Amount to payEnable" := FALSE;

        END;


        IF Rec."Payment Mode" = Rec."Payment Mode"::Cash THEN
            "Amount to payEnable" := TRUE;

        IF Rec."Payment Mode" = Rec."Payment Mode"::"Applies to Overpayment" THEN BEGIN
            "Applies to Doc NoEnable" := FALSE;
            "Apply to OverpaymentEnable" := TRUE;
        END ELSE
            "Apply to OverpaymentEnable" := FALSE;

        //"Payment Mode":="Payment Mode"::"Bank Slip";
        //VALIDATE("Payment Mode");
        //"Bank No.":='CONS SAVNG';
        //"Transaction Date":=WorkDate; CBSL 17th Feb 2024 JKN
        Rec."Transaction Date" := WORKDATE;

        "Cheque NoEnable" := TRUE;
        "Drawer NameEnable" := TRUE;
        "Bank No.Enable" := TRUE;
        "Amount to payEnable" := TRUE;
        "Bank Slip DateEnable" := TRUE;

        IF Rec."Payment Mode" = Rec."Payment Mode"::CDF THEN BEGIN
            "Bank No.Enable" := FALSE;
            "Amount to payEnable" := TRUE;
            "Bank Slip DateEnable" := TRUE;

        END;

        IF Rec."Payment Mode" = Rec."Payment Mode"::Mpesa THEN BEGIN
            "Bank No.Enable" := FALSE;
            "Amount to payEnable" := TRUE;
            "Bank Slip DateEnable" := TRUE;
            "CDF AccountEnable" := TRUE;
            "CDF DescriptionEnable" := TRUE;
        END;

        BankName := '';
        BankAcc.RESET;
        BankAcc.SETRANGE(BankAcc."No.", Rec."Bank No.");
        IF BankAcc.FIND('-') THEN BEGIN
            BankName := BankAcc.Name;
        END;
    end;

    trigger OnInit()
    begin
        "Payment ByEnable" := TRUE;
        "Staff DescriptionEnable" := TRUE;
        "Staff Invoice No.Enable" := TRUE;
        "Unref. Entry No.Enable" := TRUE;
        ApplicationEnable := TRUE;
        "CDF DescriptionEnable" := TRUE;
        "CDF AccountEnable" := TRUE;
        "Apply to OverpaymentEnable" := TRUE;
        "Applies to Doc NoEnable" := TRUE;
        "Bank Slip DateEnable" := TRUE;
        "Bank No.Enable" := TRUE;
        "Drawer NameEnable" := TRUE;
        "Cheque NoEnable" := TRUE;
        "Amount to payEnable" := TRUE;
    end;

    trigger OnOpenPage()
    begin
        "Cheque NoEnable" := FALSE;
        "Drawer NameEnable" := FALSE;
        //CurrForm."Drawer's Bank".ENABLED:=FALSE;
        //CurrForm."Drawer's Branch Code".ENABLED:=FALSE;
        "Amount to payEnable" := FALSE;
        "Applies to Doc NoEnable" := FALSE;
        "Apply to OverpaymentEnable" := FALSE;
        "Bank Slip DateEnable" := FALSE;
        "Bank No.Enable" := FALSE;
        "Unref. Entry No.Enable" := FALSE;
        "Staff Invoice No.Enable" := FALSE;
        "Staff DescriptionEnable" := FALSE;
        "CDF AccountEnable" := FALSE;
        "CDF DescriptionEnable" := FALSE;
    end;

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
        MpesaRec: Record "Bank Integration Receipt";

    procedure InsertClassAll(StudNo: Code[20]; FromD: Date; ToDate: Date)
    var
        LastClNo: Code[20];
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
        ClassAllowance."Posting Date" := WORKDATE;
        ClassAllowance."No. Series" := GenSetUp."Class Allowance Nos";
        ClassAllowance.INSERT;
        //CBSL 18TH feb 2024
    end;
}

