
page 51523299 StudentBilling1
{
    Editable = true;
    PageType = Document;
    SourceTable = 18;
    SourceTableView = WHERE("Customer Type" = CONST(Student),
                            Blocked = CONST(" "));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                    Caption = 'No.(*)';
                }
                field(Name; Rec.Name)
                {
                }
                // field("ID No"; Rec."ID No")
                // {
                // }//todo
                field("Date Registered"; Rec."Date Registered")
                {
                }
                field("KCAU No"; Rec."KCAU No")
                {
                    Editable = false;
                }
                field("Payments By"; Rec."Payments By")
                {
                }
                field("Membership No"; Rec."Membership No")
                {
                }
                field(Citizenship; Rec.Citizenship)
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Cleared Programme"; Rec."Cleared Programme")
                {
                }
                // field(Gender; Rec.Gender)
                // {
                // }//todo
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field(Religion; Rec.Religion)
                {
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    Caption = 'Posting Group';
                }
                field(Blocked; Rec.Blocked)
                {
                }
                field("Debit Amount (LCY)"; Rec."Debit Amount (LCY)")
                {
                }
                field("Credit Amount (LCY)"; Rec."Credit Amount (LCY)")
                {
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {

                    trigger OnDrillDown()
                    var
                        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
                        CustLedgEntry: Record "Cust. Ledger Entry";
                    begin
                        /*
                        DtldCustLedgEntry.SETRANGE("Customer No.", Rec."No.");
                        COPYFILTER("Global Dimension 1 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 1");
                        COPYFILTER("Global Dimension 2 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 2");
                        */
                        Rec.COPYFILTER("Currency Filter", DtldCustLedgEntry."Currency Code");
                        CustLedgEntry.DrillDownOnEntries(DtldCustLedgEntry);

                    end;
                }
                // field(Status; Rec.Status)
                // {
                //     Editable = false;
                // }//todo
                field("Application Method"; Rec."Application Method")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Telex No."; Rec."Telex No.")
                {
                }
                field("Fax No."; Rec."Fax No.")
                {
                }
            }
            group(Sponsor)
            {
                Caption = 'Sponsor';
                Editable = false;
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Application Method1"; Rec."Application Method")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Registration)
            {
                Caption = 'Registration';
                action("Tremester registration")
                {
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Course Registration1";
                    RunPageLink = "Student No." = FIELD("No.");
                }
                action("Posted Charges")
                {
                    Caption = 'Posted Charges';
                    Image = PostedVendorBill;
                    Promoted = true;
                    PromotedIsBig = false;
                    RunObject = Page "Student Posted Charges";
                    RunPageLink = "Customer No." = FIELD("No.");
                }
                action(Receipts)
                {
                    Caption = 'Receipts';
                    Image = Receipt;
                    Promoted = true;
                    RunObject = Page Receipts;
                    RunPageLink = "Student No." = FIELD("No.");
                }
            }
            /* group(Registration)
            {
                Caption = 'Registration';
                action(Prerequisite)
                {
                    Caption = 'Prerequisite';
                    Image = Approval;
                    RunObject = Page 39006221;
                    RunPageLink = Field2 = FIELD("No.");
                    Visible = false;
                }
            } *///todo
            group("&Student")
            {
                Caption = '&Student';
                action("Edit Details")
                {
                    Caption = 'Edit Details';
                    Image = EditCustomer;
                    RunObject = Page "Students Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("Ledger E&ntries")
                {
                    Caption = 'Ledger E&ntries';
                    Image = LedgerEntries;
                    RunObject = Page 25;
                    RunPageLink = "Customer No." = FIELD("No.");
                    RunPageView = SORTING("Customer No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                group("Issued Documents")
                {
                    Caption = 'Issued Documents';
                    Visible = false;
                    action("Issued &Reminders")
                    {
                        Caption = 'Issued &Reminders';
                        RunObject = Page 438;
                        RunPageLink = "Customer No." = FIELD("No.");
                        RunPageView = SORTING("Customer No.", "Posting Date");
                        Visible = false;
                    }
                    action("Issued &Finance Charge Memos")
                    {
                        Caption = 'Issued &Finance Charge Memos';
                        RunObject = Page 450;
                        RunPageLink = "Customer No." = FIELD("No.");
                        RunPageView = SORTING("Customer No.", "Posting Date");
                        Visible = false;
                    }
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page 124;
                    RunPageLink = "Table Name" = CONST(Customer), "No." = FIELD("No.");
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page 540;
                    RunPageLink = "Table ID" = CONST(18), "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+D';
                }
                action("Bank Accounts")
                {
                    Caption = 'Bank Accounts';
                    Image = BankAccount;
                    RunObject = Page 423;
                    RunPageLink = "Customer No." = FIELD("No.");
                }
                action("Ship-&to Addresses")
                {
                    Caption = 'Ship-&to Addresses';
                    RunObject = Page 300;
                    RunPageLink = "Customer No." = FIELD("No.");
                    Visible = false;
                }
                action("C&ontact")
                {
                    Caption = 'C&ontact';
                    Image = ContactPerson;

                    trigger OnAction()
                    begin
                        Rec.ShowContact;
                    end;
                }
                // separator()
                // {
                // }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 151;
                    RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter");
                    ShortCutKey = 'F7';
                }
                action("Statistics by C&urrencies")
                {
                    Caption = 'Statistics by C&urrencies';
                    Enabled = false;
                    RunObject = Page 481;
                    /* RunPageLink = Code = FIELD("No."),
                                  Field56 = FIELD("Global Dimension 1 Filter"),
                                  Field57 = FIELD("Global Dimension 2 Filter"),
                                  Field55 = FIELD("Date Filter"); *///todo
                }
                action("Entry Statistics")
                {
                    Caption = 'Entry Statistics';
                    Image = EntryStatistics;
                    RunObject = Page 302;
                    RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter");
                    Visible = false;
                }
                // separator()
                // {
                //     Caption = '';
                // }
                // separator()
                // {
                //     Caption = '';
                // }
                action("Ser&vice Contracts")
                {
                    Caption = 'Ser&vice Contracts';
                    Image = ServiceAgreement;
                    RunObject = Page 6065;
                    RunPageLink = "Customer No." = FIELD("No.");
                    RunPageView = SORTING("Customer No.", "Ship-to Code");
                    Visible = false;
                }
                action("Service &Items")
                {
                    Caption = 'Service &Items';
                    RunObject = Page 5988;
                    RunPageLink = "Customer No." = FIELD("No.");
                    RunPageView = SORTING("Customer No.", "Ship-to Code", "Item No.", "Serial No.");
                    Visible = false;
                }
                // separator()
                // {
                // }
                action("&Jobs")
                {
                    Caption = '&Jobs';
                    RunObject = Page 88;
                    RunPageLink = "Bill-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Bill-to Customer No.");
                    Visible = false;
                }
                // separator()
                // {
                // }
            }
            group("&Transact")
            {
                Caption = '&Transact';
                action(Receipting)
                {
                    Caption = 'Receipting';
                    Image = Receipt;
                    // RunObject = Page 39006233;
                    //todo  RunPageLink = Field1 = FIELD("No.");
                    ShortCutKey = 'F9';
                }
                action(Billing)
                {
                    Caption = 'Billing';
                    Image = VendorBill;
                    RunObject = Page "Students Card";
                    RunPageLink = "No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            action("Post Transfers")
            {
                Caption = 'Post Transfers';
                Image = TransferOrder;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;

                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
                    StudentCharges.SETRANGE(StudentCharges.Transfered, FALSE);
                    StudentCharges.SETRANGE(StudentCharges.Transfer, TRUE);
                    IF StudentCharges.FIND('-') THEN BEGIN
                        StudentCharges.TESTFIELD(StudentCharges."Transfer Amount");
                        StudentCharges.TESTFIELD(StudentCharges."Reg. Transaction ID");
                        IF StudentCharges."Transfer Amount" > StudentCharges."Amount Paid" THEN
                            ERROR('Transfer amount cannot be greater than the amount paid.');

                        GenSetUp.GET();

                        Receipt.INIT;
                        Receipt."Receipt No." := '';
                        Receipt.VALIDATE(Receipt."Receipt No.");
                        Receipt."Student No." := Rec."No.";
                        Receipt.Date := TODAY;
                        Receipt."Payment Mode" := Receipt."Payment Mode"::PDQ;
                        Receipt.Amount := StudentCharges."Transfer Amount";
                        Receipt."Payment By" := '';
                        Receipt.INSERT;

                        Receipt.RESET;
                        Receipt.SETRANGE(Receipt."Student No.", Rec."No.");
                        IF Receipt.FIND('+') THEN BEGIN

                            REPEAT

                                GenJnl.INIT;
                                GenJnl."Line No." := GenJnl."Line No." + 10000;
                                GenJnl."Posting Date" := TODAY;
                                GenJnl."Document No." := Receipt."Receipt No.";
                                GenJnl.VALIDATE(GenJnl."Document No.");
                                GenJnl."Journal Template Name" := 'SALES';
                                GenJnl."Journal Batch Name" := 'STUD PAY';
                                GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";

                                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN
                                        GenJnl."Account No." := Stages."G/L Account";

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                    /*IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN
                                    GenJnl."Account No.":=Units."Curr. Balance";*/

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                                    /*IF ExamsByStage.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Semester,StudentCharges.Code) THEN
                                    GenJnl."Account No.":=ExamsByStage."Process Machine";*/

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
                                    IF ExamsByUnit.GET(StudentCharges.Programme, StudentCharges.Stage, ExamsByUnit."Unit Code", StudentCharges.Semester,
                                    StudentCharges.Code) THEN
                                        GenJnl."Account No." := ExamsByUnit."G/L Account";

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges THEN BEGIN
                                    IF Charges.GET(StudentCharges.Code) THEN
                                        GenJnl."Account No." := Charges."G/L Account";

                                END;

                                GenJnl.Amount := StudentCharges."Transfer Amount";
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.VALIDATE(GenJnl.Amount);
                                GenJnl.Description := StudentCharges.Description + '-' + 'Transfer';
                                GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";
                                GenJnl."Bal. Account No." := GenSetUp."Defered Account";
                                GenJnl.VALIDATE(GenJnl."Bal. Account No.");

                                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                    END;

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                    /*IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
                                    GenJnl."Shortcut Dimension 2 Code":=Units."Min. Balance";
                                    END;*/
                                END;

                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");


                                GenJnl.INSERT;



                                /*
                                //Transfer to new course
                                CourseReg.RESET;
                                CourseReg.SETRANGE(CourseReg."Reg. Transacton ID",StudentCharges."Reg. Transaction ID");
                                IF CourseReg.FIND('-') THEN BEGIN
                                */
                                StudentCharges2.RESET;
                                StudentCharges2.SETRANGE(StudentCharges2."Transacton ID", StudentCharges."Reg. Transaction ID");
                                IF StudentCharges2.FIND('-') THEN BEGIN

                                    GenJnl.INIT;
                                    GenJnl."Line No." := GenJnl."Line No." + 10000;
                                    GenJnl."Posting Date" := TODAY;
                                    GenJnl."Document No." := Receipt."Receipt No.";
                                    GenJnl.VALIDATE(GenJnl."Document No.");
                                    GenJnl."Journal Template Name" := 'SALES';
                                    GenJnl."Journal Batch Name" := 'STUD PAY';
                                    GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                    GenJnl."Account No." := GenSetUp."Defered Account";

                                    GenJnl.Amount := StudentCharges."Transfer Amount";
                                    GenJnl.VALIDATE(GenJnl."Account No.");
                                    GenJnl.VALIDATE(GenJnl.Amount);
                                    GenJnl.Description := StudentCharges.Description + '-' + 'Transfer';
                                    GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                                    /*
                                    IF CourseReg."Register for" = CourseReg."Register for"::Stage THEN BEGIN
                                    IF Stages.GET(CourseReg.Programme,CourseReg.Stage) THEN
                                    GenJnl."Bal. Account No.":=Stages."G/L Account";

                                    END ELSE IF CourseReg."Register for" = CourseReg."Register for"::"Unit/Subject" THEN BEGIN
                                    IF Units.GET(CourseReg.Programme,CourseReg.Stage,CourseReg.Unit) THEN
                                    GenJnl."Bal. Account No.":=Units."G/L Account";

                                    END;
                                    */

                                    IF StudentCharges2."Transaction Type" = StudentCharges2."Transaction Type"::"Stage Fees" THEN BEGIN
                                        IF Stages.GET(StudentCharges2.Programme, StudentCharges2.Stage) THEN
                                            GenJnl."Bal. Account No." := Stages."G/L Account";

                                    END ELSE IF StudentCharges2."Transaction Type" = StudentCharges2."Transaction Type"::"Unit Fees" THEN BEGIN
                                        /*IF Units.GET(StudentCharges2.Programme,StudentCharges2.Stage,StudentCharges2.Unit) THEN
                                        GenJnl."Bal. Account No.":=Units."Curr. Balance";*/

                                    END;


                                    GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                    IF StudentCharges2."Transaction Type" = StudentCharges2."Transaction Type"::"Stage Fees" THEN BEGIN
                                        IF Stages.GET(StudentCharges2.Programme, StudentCharges2.Stage) THEN BEGIN
                                            GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                        END;

                                    END ELSE IF StudentCharges2."Transaction Type" = StudentCharges2."Transaction Type"::"Unit Fees" THEN BEGIN
                                        /*IF Units.GET(StudentCharges2.Programme,StudentCharges2.Stage,StudentCharges2.Unit) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code":=Units."Min. Balance";
                                        END;*/
                                    END;

                                    GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");


                                    GenJnl.INSERT;

                                END;


                                StudentCharges.Transfered := TRUE;
                                StudentCharges.MODIFY;

                                StudentCharges2.RESET;
                                StudentCharges2.SETRANGE(StudentCharges2."Transacton ID", StudentCharges."Reg. Transaction ID");
                                IF StudentCharges2.FIND('-') THEN BEGIN
                                    StudentCharges2."Amount Paid" := StudentCharges2."Amount Paid" + StudentCharges."Transfer Amount";
                                    StudentCharges2.MODIFY;
                                END;

                            UNTIL StudentCharges.NEXT = 0;

                        END;

                        //Post
                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnl);
                        END;


                    END;

                end;
            }
            action("Make Payment")
            {
                Caption = 'Make Payment';
                Image = Payment;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //BILLING
                    AccPayment := FALSE;
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                    StudentCharges.SETFILTER(StudentCharges.Code, '<>%1', '');
                    IF StudentCharges.FIND('-') THEN BEGIN
                        IF NOT CONFIRM('Un-billed charges will be posted. Do you wish to continue?', FALSE) = TRUE THEN
                            ERROR('You have selected to Abort Student Billing');


                        SettlementType := '';
                        CReg.RESET;
                        CReg.SETFILTER(CReg."Settlement Type", '<>%1', '');
                        CReg.SETRANGE(CReg."Student No.", Rec."No.");
                        IF CReg.FIND('-') THEN
                            SettlementType := CReg."Settlement Type";
                        //ELSE
                        //ERROR('The Settlement Type Does not Exists in the Course Registration');

                        /*IF "Settlement Type".GET(SettlementType) THEN
                        "Settlement Type".TESTFIELD("Settlement Type".Start);*/




                        // MANUAL APPLICATION OF ACCOMODATION FOR PREPAYED STUDENTS BY BKK...//
                        IF StudentCharges.COUNT = 1 THEN BEGIN
                            Rec.CALCFIELDS(Balance);
                            IF Rec.Balance < 0 THEN BEGIN
                                IF ABS(Rec.Balance) > StudentCharges.Amount THEN BEGIN
                                    Rec."Application Method" := "Application Method"::Manual;
                                    AccPayment := TRUE;
                                    Rec.MODIFY;
                                END;
                            END;
                        END;

                    END;


                    //ERROR('TESTING '+FORMAT("Application Method"));

                    IF Cust.GET(Rec."No.") THEN;

                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;

                    GenSetUp.GET();
                    //GenSetUp.TESTFIELD(GenSetUp."Pre-Payment Account");

                    //Charge Student if not charged
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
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
                            GenJnl."Posting Date" := TODAY;
                            GenJnl."Document No." := StudentCharges."Transacton ID";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'SALES';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            //
                            IF Cust.GET(Rec."No.") THEN BEGIN
                                IF Cust."Bill-to Customer No." <> '' THEN
                                    GenJnl."Account No." := Cust."Bill-to Customer No."
                                ELSE
                                    GenJnl."Account No." := Rec."No.";
                            END;

                            GenJnl.Amount := StudentCharges.Amount;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := StudentCharges.Description;
                            GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                            IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                               (StudentCharges.Charge = FALSE) THEN BEGIN
                                //GenJnl."Bal. Account No.":="Settlement Type".Start;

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
                                                IF CReg.Modules <> CReg."Units Taken" THEN
                                                    ERROR('Units Taken must be equal to the no of modules registered for.');

                                            END;
                                        END;
                                    END;
                                    IF CReg."Settlement Type" <> '' THEN BEGIN
                                        CReg.Posted := TRUE;
                                        CReg.MODIFY;
                                    END;
                                END;


                            END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                                        (StudentCharges.Charge = FALSE) THEN BEGIN
                                //GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
                                //StudentCharges.CALCFIELDS(StudentCharges."Settlement Type");
                                //GenJnl."Bal. Account No.":="Settlement Type".Start;

                                IF CReg."Settlement Type" <> '' THEN BEGIN
                                    CReg.RESET;
                                    CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                                    CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                    IF CReg.FIND('-') THEN BEGIN
                                        CReg.Posted := TRUE;
                                        CReg.MODIFY;
                                    END;
                                END;


                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                                /*IF ExamsByStage.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Semester,StudentCharges.Code) THEN
                                GenJnl."Bal. Account No.":=ExamsByStage."Process Machine";*/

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
                            GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                            IF Prog.GET(StudentCharges.Programme) THEN BEGIN
                                //Prog.TESTFIELD(Prog."Department Code");
                                //GenJnl."Shortcut Dimension 2 Code":=Prog."Department Code";
                            END;



                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."Due Date" := DueDate;
                            GenJnl.VALIDATE(GenJnl."Due Date");
                            /* IF StudentCharges."Recovery Priority" <> 0 THEN
                                GenJnl."Recovery Priority" := StudentCharges."Recovery Priority"
                            ELSE
                                GenJnl."Recovery Priority" := 25;
                            GenJnl.INSERT; *///todo

                            //Distribute Money
                            IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                    IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                                        Stages.TESTFIELD(Stages."Distribution Account");
                                        StudentCharges.TESTFIELD(StudentCharges.Distribution);
                                        IF Cust.GET(Rec."No.") THEN BEGIN
                                            CustPostGroup.GET(Cust."Customer Posting Group");

                                            GenJnl.INIT;
                                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                                            GenJnl."Posting Date" := TODAY;
                                            GenJnl."Document No." := StudentCharges."Transacton ID";
                                            //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                            GenJnl.VALIDATE(GenJnl."Document No.");
                                            GenJnl."Journal Template Name" := 'SALES';
                                            GenJnl."Journal Batch Name" := 'STUD PAY';
                                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                            //GenSetUp.TESTFIELD(GenSetUp."Pre-Payment Account");
                                            //GenJnl."Account No.":="Settlement Type".Start;
                                            GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                            GenJnl.VALIDATE(GenJnl."Account No.");
                                            GenJnl.VALIDATE(GenJnl.Amount);
                                            GenJnl.Description := 'Fee Distribution';
                                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                            //GenJnl."Bal. Account No.":=Stages."Distribution Account";

                                            //StudentCharges.CALCFIELDS(StudentCharges."Settlement Type");
                                            //"Settlement Type".GET(StudentCharges."Settlement Type");
                                            //GenJnl."Bal. Account No.":="Settlement Type".Start;

                                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                            GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                            IF Prog.GET(StudentCharges.Programme) THEN BEGIN
                                                //Prog.TESTFIELD(Prog."Department Code");
                                                //GenJnl."Shortcut Dimension 2 Code":=Prog."Department Code";
                                            END;

                                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");

                                            GenJnl.INSERT;

                                        END;
                                    END;
                                END;
                            END ELSE BEGIN
                                //Distribute Charges
                                IF StudentCharges.Distribution > 0 THEN BEGIN
                                    StudentCharges.TESTFIELD(StudentCharges."Distribution Account");
                                    IF Charges.GET(StudentCharges.Code) THEN BEGIN
                                        Charges.TESTFIELD(Charges."G/L Account");
                                        GenJnl.INIT;
                                        GenJnl."Line No." := GenJnl."Line No." + 10000;
                                        GenJnl."Posting Date" := TODAY;
                                        GenJnl."Document No." := StudentCharges."Transacton ID";
                                        GenJnl.VALIDATE(GenJnl."Document No.");
                                        GenJnl."Journal Template Name" := 'SALES';
                                        GenJnl."Journal Batch Name" := 'STUD PAY';
                                        GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                        GenJnl."Account No." := StudentCharges."Distribution Account";
                                        GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                        GenJnl.VALIDATE(GenJnl."Account No.");
                                        GenJnl.VALIDATE(GenJnl.Amount);
                                        GenJnl.Description := 'Fee Distribution';
                                        GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                        GenJnl."Bal. Account No." := Charges."G/L Account";
                                        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                        GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";

                                        IF Prog.GET(StudentCharges.Programme) THEN BEGIN
                                            //Prog.TESTFIELD(Prog."Department Code");
                                            //GenJnl."Shortcut Dimension 2 Code":=Prog."Department Code";
                                        END;
                                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                                        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                        GenJnl.INSERT;

                                    END;
                                END;
                            END;
                            //End Distribution


                            StudentCharges.Recognized := TRUE;
                            StudentCharges.MODIFY;
                            //.......BY BKK
                            StudentCharges.Posted := TRUE;
                            StudentCharges.MODIFY;
                            IF CReg."Settlement Type" <> '' THEN BEGIN
                                CReg.Posted := TRUE;
                                CReg.MODIFY;
                            END;

                        //.....END BKK

                        UNTIL StudentCharges.NEXT = 0;


                        /*
                        GenJnl.SETRANGE("Journal Template Name",'SALES');
                        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                        REPEAT
                        GLPosting.RUN(GenJnl);
                        UNTIL GenJnl.NEXT = 0;
                        END;


                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name",'SALES');
                        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                        GenJnl.DELETEALL;
                        */

                        //Post New
                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                            CODEUNIT.RUN(CODEUNIT::LeaveJnlManagement, GenJnl);
                        END;

                        //Post New


                        Rec."Application Method" := "Application Method"::"Apply to Oldest";
                        //todo Cust.Status := Cust.Status::Current;
                        Cust.MODIFY;

                    END;


                    //BILLING

                    StudentPayments.RESET;
                    StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
                    IF StudentPayments.FIND('-') THEN
                        StudentPayments.DELETEALL;


                    StudentPayments.RESET;
                    StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
                    IF AccPayment = TRUE THEN BEGIN
                        IF Cust.GET(Rec."No.") THEN
                            Cust."Application Method" := Cust."Application Method"::"Apply to Oldest";
                        //todo   Cust.Rec.MODIFY;
                    END;
                    PAGE.RUN(39006233, StudentPayments);

                end;
            }
            action("Print Statement")
            {
                Caption = 'Print Statement';
                Image = CustomerLedger;
                Promoted = true;
                PromotedCategory = Process;
                Visible = true;

                trigger OnAction()
                begin
                    Cust.RESET;
                    Cust.SETFILTER(Cust."No.", Rec."No.");
                    IF Cust.FIND('-') THEN
                        REPORT.RUN(50073, TRUE, TRUE, Cust);
                end;
            }
            action(Picture)
            {
                Caption = 'Photo';
                Ellipsis = false;
                Image = Picture;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "Student Picture";
                RunPageLink = "No." = FIELD("No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CALCFIELDS("Total Billed", "Total Paid");
        CurrentBill := Rec."Total Billed" - Rec."Total Paid";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Customer Type" := Rec."Customer Type"::Student;
        Rec."Date Registered" := TODAY;
    end;

    var
        PictureExists: Boolean;
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        GenSetUp: Record "General Set-Up";
        StudentCharges2: Record "Student Charges";
        CourseReg: Record "Course Registration";
        CurrentBill: Decimal;
        GLEntry: Record "G/L Entry";
        CustLed: Record "Cust. Ledger Entry";
        BankLedg: Record "Bank Account Ledger Entry";
        DCustLedg: Record "Detailed Cust. Ledg. Entry";
        PDate: Date;
        DocNo: Code[20];
        VendLedg: Record 25;
        DVendLedg: Record 380;
        VATEntry: Record 254;
        CReg: Record "Course Registration";
        StudCharges: Record "Student Charges";
        CustLed2: Record "Cust. Ledger Entry";
        Receipt2: Record Receipt;
        Cont: Boolean;
        Cust: Record Customer;
        CustPostGroup: Record 92;
        window: Dialog;
        //TODO GLPosting: Codeunit 12;
        Receipts: Record Receipt;
        CustLedg: Record "Cust. Ledger Entry";
        DueDate: Date;
        Sems: Record Semester;
        ChangeLog: Record 405;
        CurrentBal: Decimal;
        Prog: Record Programme;
        "Settlement Type": Record "Settlement Type";
        AccPayment: Boolean;
        SettlementType: Code[20];
}

