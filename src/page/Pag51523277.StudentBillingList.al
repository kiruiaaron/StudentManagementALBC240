
page 51523277 "Student Billing List"
{
    Caption = 'Student Billing';
    CardPageID = StudentBilling1;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;
    /* SourceTableView = WHERE("Customer Type" = CONST(Student),
                            Status = FILTER(Registration | Current)); *///TODO

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(Balance; Rec.Balance)
                {
                }
                // field("ID No"; Rec."ID No")
                // {
                // }//TODO
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                    Caption = 'Town';
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                // field(Gender; Rec.Gender)
                // {
                // }//TODO
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                // field(Status; Rec.Status)
                // {
                // }//TODO
                field("Debit Amount (LCY)"; Rec."Debit Amount (LCY)")
                {
                }
                field("Credit Amount (LCY)"; Rec."Credit Amount (LCY)")
                {
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                field("Application No"; Rec."Application No")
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
                action("Trimester registration")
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
            // group(Registration)
            // {
            //     Caption = 'Registration';
            // }//TODO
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
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 25;
                    RunPageLink = "Customer No." = FIELD("No.");
                    RunPageView = SORTING("Customer No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                action("Smart Card Entries")
                {
                    Caption = 'Smart Card Entries';
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Class Allowance Period";
                    RunPageLink = "Student No" = FIELD("No.");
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
                    /*  RunPageLink = Code = FIELD("No."),
                                   Field56 = FIELD("Global Dimension 1 Filter"),
                                   Field57 = FIELD("Global Dimension 2 Filter"),
                                   Field55 = FIELD("Date Filter"); *///TODO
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
                    RunObject = Page "Student Payments Form";
                    RunPageLink = "Student No." = FIELD("No.");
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
            action("Catering Funds Transfers")
            {
                Caption = 'Catering Funds Transfers';
                Image = TransferOrder;
                Promoted = true;
                PromotedCategory = Process;
                //  RunObject = Page 39005554;
                //TODO RunPageLink = Field2 = FIELD("No.");
                Visible = false;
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
                    StudentCharges.RESET;
                    StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
                    StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
                    IF StudentCharges.FIND('-') THEN BEGIN
                        IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?', TRUE) = FALSE THEN BEGIN
                            EXIT;
                        END;
                    END;


                    IF Cust.GET(Rec."No.") THEN BEGIN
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
                            GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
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
                            //TODO GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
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
                                /*IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
                                GenJnl."Shortcut Dimension 2 Code":=Units.Department;
                                END;*/
                            END;

                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            GenJnl."Due Date" := DueDate;
                            GenJnl.VALIDATE(GenJnl."Due Date");
                            GenJnl.INSERT;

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
                                            GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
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
                                            //TODO  GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                            GenJnl."Bal. Account No." := Stages."Distribution Account";
                                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                            IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                                IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                                    GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                                END;

                                            END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                                /*IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
                                                GenJnl."Shortcut Dimension 2 Code":=Units.Department;
                                                END;*/
                                            END;
                                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");

                                            GenJnl.INSERT;

                                        END;
                                    END;
                                END;
                            END;
                            //End Distribution


                            StudentCharges.Recognized := TRUE;
                            StudentCharges.MODIFY;

                        UNTIL StudentCharges.NEXT = 0;



                        /*
                        //Post
                        GenJnl.RESET;
                        GenJnl.SETRANGE("Journal Template Name",'SALES');
                        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
                       Rec.MODIFY;
                        END;
                        */


                        GenJnl.SETRANGE("Journal Template Name", 'SALES');
                        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                        IF GenJnl.FIND('-') THEN BEGIN
                            REPEAT
                            //window.OPEN('Posting:,#1######################');
                            //window.UPDATE(1,GenJnl."Line No.");
                            //TODO GLPosting.RUN(GenJnl);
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


                    //BILLING

                    StudentPayments.RESET;
                    StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
                    IF StudentPayments.FIND('-') THEN
                        StudentPayments.DELETEALL;

                    /*
                    StudentPayments.INIT;
                    StudentPayments."Student No.":="No.";
                    StudentPayments."User ID":=USERID;
                    INSERT;
                    */

                    StudentPayments.RESET;
                    StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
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
                        REPORT.RUN(52017750, TRUE, TRUE, Cust);
                end;
            }
            action("Proforma Invoices")
            {
                Caption = 'Proforma Invoices';
                Image = PrintVoucher;
                Promoted = true;
                PromotedCategory = "Report";
                Visible = true;

                trigger OnAction()
                begin

                    CReg.RESET;
                    CReg.SETFILTER(CReg."Student No.", Rec."No.");
                    IF CReg.FINDLAST() THEN LastRegID := CReg."Reg. Transacton ID";

                    CReg.RESET;
                    CReg.SETFILTER(CReg."Reg. Transacton ID", LastRegID);
                    REPORT.RUN(50109, TRUE, FALSE, CReg);
                end;
            }
            action(Picture)
            {
                Caption = 'Photo';
                Ellipsis = false;
                Image = Picture;
                Promoted = true;
                PromotedIsBig = true;
                //  RunObject = Page 39006202;
                //TODO  RunPageLink = Field1 = FIELD("No.");
            }
        }
        area(reporting)
        {
            group("Billing Reports")
            {
                Caption = 'Billing Reports';
                Image = Journals;
                action("Fee Structure")
                {
                    Caption = 'Fee Structure';
                    Image = Balance;
                    RunObject = Report "Student Balance Per Stage";
                }
                /*     action("Proforma Invoices")
                    {
                        Caption = 'Proforma Invoices';
                        Image = PrintVoucher;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Student Invoice";
                        Visible = true;
                    } *///TODO
                action("Student Statements")
                {
                    Caption = 'Student Statements';
                    Image = Journals;
                    RunObject = Report "Customer Balances";
                }
                action("Payment Journals")
                {
                    Caption = 'Payment Journals';
                    Image = Journals;
                  //todo  RunObject = Page "General Journal Batches";
                  //todo  RunPageView = WHERE("Template Type" = CONST(Payments), Recurring = CONST(false));
                }
                action("General Journals")
                {
                    Caption = 'General Journals';
                    Image = Journal;
                   //todo RunObject = Page "General Journal Batches";
                    //Todo RunPageView = WHERE("Template Type" = CONST(General),
                    //                      Recurring = CONST(false));
                }
                action("Student Billings Analysis")
                {
                    Caption = 'Student Billings Analysis';
                    Image = "Report";
                    RunObject = Report "Student Billings";
                }
                action("Registration Billing")
                {
                    Caption = 'Registration Billing';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Registration Billing";
                }
                action("Students Balances")
                {
                    Caption = 'Students Balances';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Students Details3";
                }
                action("Customer - Summary Aging Simp.")
                {
                    Caption = 'Customer - Summary Aging Simp.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 109;
                }
                /*  action("Customer - Student Aging Simp.")
                 {
                     Caption = 'Customer - Student Aging Simp.';
                     Image = "Report";
                     Promoted = true;
                     PromotedCategory = "Report";
                     RunObject = Report "Customer - Student Aging Simp.";
                 } *///TODO
                action("Customer -Summary Aging Debit.")
                {
                    Caption = 'Customer -Summary Aging Debit.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Customer -Summary Aging Debit.";
                }
                action("Customer Summary Aging Credit.")
                {
                    Caption = 'Customer Summary Aging Credit.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Customer -Summary Aging Credit";
                }
                action("Aged Accounts Receivable-New")
                {
                    Caption = 'Aged Accounts Receivable-New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Aged Accounts Receivable-New";
                }
                action("KCA - Summary Aging")
                {
                    Caption = 'KCA - Summary Aging';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Customer - Summary Aging2";
                }
                action("Customer - Student Aging Simp.")
                {
                    Caption = 'Customer - Student Aging Simp.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Customer - Student Aging Simp.";
                }
            }
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action("Navi&gate")
            {
                Caption = 'Navi&gate';
                Image = Navigate;
                //todo RunObject = Page Navigate;
            }
            action("general journal")
            {
                Caption = 'general journal';
                Image = Journal;
                Promoted = true;
                RunObject = Page "General Journal";
            }
        }
    }

    var
        LastRegID: Code[20];
        CurrOp: Option All,Current,Archive;
        PictureExists: Boolean;
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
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
        GrnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        DeptCode: Code[20];

    procedure GetSelectionFilter(): Code[80]
    var
        Cust: Record Customer;
        FirstCust: Code[30];
        LastCust: Code[30];
        SelectionFilter: Code[250];
        CustCount: Integer;
        More: Boolean;
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
        CustCount := Cust.COUNT;
        IF CustCount > 0 THEN BEGIN
            Cust.FIND('-');
            WHILE CustCount > 0 DO BEGIN
                CustCount := CustCount - 1;
                Cust.MARKEDONLY(FALSE);
                FirstCust := Cust."No.";
                LastCust := FirstCust;
                More := (CustCount > 0);
                WHILE More DO
                    IF Cust.NEXT = 0 THEN
                        More := FALSE
                    ELSE
                        IF NOT Cust.MARK THEN
                            More := FALSE
                        ELSE BEGIN
                            LastCust := Cust."No.";
                            CustCount := CustCount - 1;
                            IF CustCount = 0 THEN
                                More := FALSE;
                        END;
                IF SelectionFilter <> '' THEN
                    SelectionFilter := SelectionFilter + '|';
                IF FirstCust = LastCust THEN
                    SelectionFilter := SelectionFilter + FirstCust
                ELSE
                    SelectionFilter := SelectionFilter + FirstCust + '..' + LastCust;
                IF CustCount > 0 THEN BEGIN
                    Cust.MARKEDONLY(TRUE);
                    Cust.NEXT;
                END;
            END;
        END;
        EXIT(SelectionFilter);
    end;

    procedure SetSelection(var Cust: Record 18)
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
    end;
}

