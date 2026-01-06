page 51523524 "Student Card Grad"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Customer;
    /*  SourceTableView = WHERE("Customer Type" = CONST(Student),
                             Status = FILTER(Current | Registration));*///todo

    layout
    {
        area(content)
        {
            group(General)
            {
                // field("No."; Rec."No.")
                // {
                // }//todo
                field(Name; Rec.Name)
                {
                }
                // field("ID No"; Rec."ID No")
                // {
                // }//todo
                field("Date Registered"; Rec."Date Registered")
                {
                }
                field(Citizenship; Rec.Citizenship)
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("KCAU No"; Rec."KCAU No")
                {
                }
                field("Current Admission No"; Rec."Current Admission No")
                {
                }
                // field(Gender; Rec.Gender)
                // {
                // }//todo
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Blocked; Rec.Blocked)
                {
                }
                field("Fees Type"; Rec."Fees Type")
                {
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                }
                // field(Status; Rec.Status)
                // {
                // }//todo
            }
            group("Contact Details")
            {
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
            }
            group("Graduation Details")
            {
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Editable = false;
                }
                field("Cleared Programme"; Rec."Cleared Programme")
                {
                }
                // field("Programe Option"; Rec."Programe Option")
                // {
                // }//todo
                field("Cleared for Graduation"; Rec."Cleared for Graduation")
                {
                }
                field("Graduation Period"; Rec."Graduation Period")
                {
                }
                field("Units Cleared"; Rec."Units Cleared")
                {
                }
                field("Cleared by Finance"; Rec."Cleared by Finance")
                {
                }
                field("Finance Clearance By"; Rec."Finance Clearance By")
                {
                }
                field("Finance Clearance Date"; Rec."Finance Clearance Date")
                {
                }
                field("Exempted Units"; Rec."Exempted Units")
                {
                }
            }
            part("Course Registration"; "Course Registration")
            {
                SubPageLink = "Student No." = FIELD("No.");
            }
            part("Exemptions Registration"; "Student Units Exemptions")
            {
                Caption = 'Exemptions Registration';
                SubPageLink = "Student No." = FIELD("No.");
            }
            part(Unit; "Student Units")
            {
                Caption = 'Unit';
                SubPageLink = "Student No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part("Customer Picture"; "Customer Picture")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "No." = FIELD("No.");
            }
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Ledger E&ntries")
            {
                Caption = 'Ledger E&ntries';
                Image = LedgerEntries;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page 25;
                RunPageLink = "Customer No." = FIELD("No.");
                RunPageView = SORTING("Customer No.");
                ShortCutKey = 'Ctrl+F5';
            }
            action("Co&mments")
            {
                Image = Comment;
                RunObject = Page 124;
                RunPageLink = "Table Name" = CONST(Customer), "No." = FIELD("No.");
            }
            action(Dimensions)
            {
                Caption = 'Dimensions';
                RunObject = Page 540;
                RunPageLink = "Table ID" = CONST(18),
                              "No." = FIELD("No.");
                ShortCutKey = 'Shift+Ctrl+D';
            }
            action("Bank Accounts")
            {
                Caption = 'Bank Accounts';
                Image = BankAccount;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page 423;
                RunPageLink = "Customer No." = FIELD("No.");
            }
            // separator()
            // {
            // }
            action(Statistics)
            {
                Caption = 'Statistics';
                Image = Statistics;
                RunObject = Page 151;
                RunPageLink = "No." = FIELD("No."),
                              "Date Filter" = FIELD("Date Filter"),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter");
                ShortCutKey = 'F9';
            }
            action("S&ales")
            {
                Caption = 'S&ales';
                Image = Sales;
                RunObject = Page 155;
                RunPageLink = "No." = FIELD("No."),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter");
            }
            // separator()
            // {
            // }
            action("Cross Re&ferences")
            {
                Caption = 'Cross Re&ferences';
                // RunObject = Page 5723;
                //todo  RunPageLink = "Cross-Reference Type"=CONST(Customer), "Cross-Reference Type No.""=FIELD("No.");
                //todo RunPageView = SORTING("Cross-Reference Type","Cross-Reference Type No.");
            }
            // separator()
            // {
            // }
            action("&Contacts")
            {
                Image = Contact;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Contact: Record 5050;
                begin

                    /*Contact.SETRANGE("Online User Type",Contact."Online User Type"::Customer);
                    Contact.SETRANGE("On Behalf Of", Rec."No.");
                    FORM.RUNMODAL(FORM::"Contact List",Contact);*/

                end;
            }
        }
        area(processing)
        {
            group(Student)
            {
                action("Mark as attending class")
                {
                    Caption = 'Mark as attending class';
                    Image = MakeOrder;
                    Promoted = true;

                    trigger OnAction()
                    begin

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
                                //todo GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
                                                    IF CReg.Modules <> CReg."Units Taken" THEN
                                                        ERROR('Units Taken must be equal to the no of modules registered for.');

                                                END;
                                            END;
                                        END;

                                        CReg."Attending Classes" := TRUE;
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
                                        CReg."Attending Classes" := TRUE;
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
                                                GenJnl."Posting Date" := TODAY;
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
                                                //todo GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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



                            //todo Cust.Status:=Cust.Status::Current;
                            Cust.MODIFY;

                        END;

                    end;
                }
                action("Mark as posted")
                {
                    Caption = 'Mark as posted';
                    Image = PostedPayment;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        CReg.RESET;
                        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                        CReg.SETRANGE(CReg."Student No.", Rec."No.");
                        CReg.SETRANGE(CReg.Posted, FALSE);
                        IF CReg.FIND('-') THEN BEGIN
                            CReg.Posted := TRUE;
                            CReg.MODIFY;
                        END;
                    end;
                }
                action("Allow Modify")
                {
                    Caption = 'Allow Modify';
                    Image = EditCustomer;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        IF Rec."Allow Modify" = FALSE THEN
                            REC."Allow Modify" := TRUE
                        ELSE
                            Rec."Allow Modify" := FALSE;
                        Rec.MODIFY;
                    end;
                }
                // separator()
                // {
                // }
                action("Clearing Process")
                {
                    Caption = 'Clearing Process';
                    Image = ClearLog;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Clearance;
                    RunPageLink = "Student No." = FIELD("No.");
                }
                // separator()
                // {
                // }
                action("Search By Admission No.")
                {
                    Caption = 'Search By Admission No.';
                    Image = Find;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Search by Admission No.";
                    ShortCutKey = 'F7';
                }
            }
            group(Function)
            {
                Caption = 'Function';
                action("Mark As Alluminae")
                {
                    Caption = 'Mark As Alluminae';
                    Image = MakeDiskette;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as an alluminae?', TRUE) = TRUE THEN BEGIN
                            //todo Rec.Status:=Rec.Status::Alluminae;
                            //"Aluminae Date":=TODAY;
                            Rec.MODIFY;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action("Mark As Dropped")
                {
                    Caption = 'Mark As Dropped';
                    Image = StepOut;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as an Dropped?', TRUE) = TRUE THEN BEGIN
                            //todo   Status:=Status::Dropped;
                            //"Dropped Date":=TODAY;
                            Rec.MODIFY;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action("DeRegister Student")
                {
                    Caption = 'DeRegister Student';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as Deregistered?', TRUE) = TRUE THEN BEGIN
                            //todo  Status:=Status::DeRegister;
                            //"Dropped Date":=TODAY;
                            Rec.MODIFY;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action(Discplinary)
                {
                    Caption = 'Discplinary';
                    Image = Addresses;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as Discplinary?', TRUE) = TRUE THEN BEGIN
                            //todo    Status:=Status::Discplinary;
                            //"Dropped Date":=TODAY;
                            Rec.MODIFY;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action("Academic Leave")
                {
                    Caption = 'Academic Leave';
                    Image = StepOut;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as Leave?', TRUE) = TRUE THEN BEGIN
                            //todo  Status:=Status::Dropped;
                            //"Dropped Date":=leave;
                            Rec.MODIFY;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action(Discontinued)
                {
                    Caption = 'Discontinued';
                    Image = "Event";
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as Discontinued?', TRUE) = TRUE THEN BEGIN
                            //todo  Status:=Status::Discontinued;
                            //"Dropped Date":=TODAY;
                            Rec.MODIFY;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action("Re Admission")
                {
                    Caption = 'Re Admission';
                    Image = Return;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students Current?', TRUE) = TRUE THEN BEGIN
                            //todo  Status:=Status::Current;
                            //"Dropped Date":=TODAY;
                            Rec.MODIFY;
                        END;
                    end;
                }
            }
        }
        area(reporting)
        {
            action(Statement)
            {
                Caption = 'Statement';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin

                    Cust.RESET;
                    Cust.SETFILTER(Cust."No.", Rec."No.");
                    REPORT.RUN(104, TRUE, TRUE, Cust);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        Rec.CALCFIELDS("Total Billed", "Total Paid");
        CurrentBill := REc."Total Billed" - Rec."Total Paid";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin

        REC."Customer Type" := Rec."Customer Type"::Student;
        rec."Date Registered" := TODAY;
        Rec."Application Method" := "Application Method"::"Apply to Oldest";
    end;

    trigger OnOpenPage()
    begin
        CurrentView(0);
    end;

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

    procedure CurrentView(Type: Option All,Current,Archive)
    begin
        CASE Type OF
            Type::All:
                BEGIN
                    Rec.RESET;
                    Rec.SETFILTER("Customer Type", 'Student');
                END;
        END;

        CASE Type OF
            Type::Current:
                BEGIN
                    Rec.SETFILTER("Customer Type", 'Student');
                    //todo   Rec.SETFILTER(Status,'Current');
                END;
        END;

        CASE Type OF
            Type::Archive:
                BEGIN
                    Rec.SETFILTER("Customer Type", 'Student');
                    //todo Rec. SETFILTER(Status,'<>%1',Status::Current);
                END;
        END;
        CurrPage.UPDATE(FALSE);
        Rec.FILTERGROUP(20);
    end;

    procedure PostBilling()
    begin
        //BILLING

        Rec.TESTFIELD("Global Dimension 1 Code");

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
                //Todo  GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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
                    /*IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
                    GenJnl."Shortcut Dimension 2 Code":=Units.Department;
                    END;*/
                END;

                GenJnl."Shortcut Dimension 2 Code" := StudentCharges.Programme;
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                GenJnl."Due Date" := DueDate;
                GenJnl.VALIDATE(GenJnl."Due Date");
                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                DeptCode := '';
                StudentCharges.CALCFIELDS(StudentCharges.Department);
                //Tdod GenJnl."Department Code":=StudentCharges.Department;
                //Todo GenJnl.VALIDATE(GenJnl."Department Code");
                DeptCode := StudentCharges.Department;
                GenJnl.INSERT;

                //Distribute Money
                IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                            Stages.TESTFIELD(Stages."Distribution Account");
                            //StudentCharges.TESTFIELD(StudentCharges.Distribution);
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
                                //Todo  GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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

                                GenJnl."Shortcut Dimension 2 Code" := StudentCharges.Programme;
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                StudentCharges.CALCFIELDS(StudentCharges.Department);
                                //todo GenJnl."Department Code":=DeptCode;
                                //todo GenJnl.VALIDATE(GenJnl."Department Code");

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
                    // GrnLine."Reg. ID":=GenJnl."Reg. ID";
                    // GrnLine."Payment Mode":=GenJnl."Payment Mode";
                    // GrnLine."Charge Code":=GenJnl."Charge Code";
                    // GrnLine."Recovery Priority":=GenJnl."Recovery Priority";
                    // GrnLine."Journal UserID":=GenJnl."Journal UserID";
                    // StudentCharges.CALCFIELDS(StudentCharges.Department);
                    // GrnLine."Department Code":=DeptCode;
                    // GrnLine.VALIDATE(GrnLine."Department Code");//todo
                    GrnLine.INSERT(TRUE);


                    //window.OPEN('Posting:,#1######################');
                    //window.UPDATE(1,GenJnl."Line No.");
                    //GLPosting.RUN(GenJnl);
                    CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnl);

                UNTIL GenJnl.NEXT = 0;
                //window.CLOSE;
            END;


            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'SALES');
            GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
            GenJnl.DELETEALL;



            //todo Cust.Status:=Cust.Status::Current;
            Cust.MODIFY;

        END;

        //MESSAGE('Billing Posted successfully.');


        //BILLING
        /*
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        {
        StudentPayments.INIT;
        StudentPayments."Student No.":="No.";
        StudentPayments."User ID":=USERID;
        INSERT;
        }
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
        
        FORM.RUN(67080,StudentPayments);
        */

    end;

    procedure MakePayments()
    begin
        //BILLING
        Rec.TESTFIELD("Global Dimension 1 Code");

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
                //Todo GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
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

                        //CReg.Posted:=TRUE;
                        CReg.MODIFY;
                    END;


                END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                            (StudentCharges.Charge = FALSE) THEN BEGIN
                    GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                    CReg.RESET;
                    CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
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
                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                CReg.RESET;
                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                IF CReg.FIND('-') THEN
                    GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                GenJnl."Due Date" := DueDate;
                GenJnl.VALIDATE(GenJnl."Due Date");
                StudentCharges.CALCFIELDS(StudentCharges.Department);
                //Todo GrnLine."Department Code":=DeptCode;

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
                                //todo  GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
                                GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                GenJnl."Bal. Account No." := Stages."Distribution Account";
                                GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                    END;

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                    /*IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
                                    GenJnl."Shortcut Dimension 2 Code":=Units.Department;
                                    END;*/
                                END;

                                CReg.RESET;
                                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                IF CReg.FIND('-') THEN
                                    GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                StudentCharges.CALCFIELDS(StudentCharges.Department);
                                //todo GrnLine."Department Code":=DeptCode;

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
                            GenJnl."Posting Date" := StudentCharges.Date;
                            GenJnl."Document No." := StudentCharges."Transacton ID";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'SALES';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                            GenJnl."Account No." := StudentCharges."Distribution Account";
                            GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := 'Charges Distribution';
                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                            GenJnl."Bal. Account No." := Charges."G/L Account";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                            IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                Stages.TESTFIELD(Stages.Department);
                                GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                            END;

                            CReg.RESET;
                            CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                            IF CReg.FIND('-') THEN
                                GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            StudentCharges.CALCFIELDS(StudentCharges.Department);
                            //todo  GrnLine."Department Code":=DeptCode;

                            GenJnl.INSERT;

                        END;

                        //End Distribution
                    END;
                END;

                StudentCharges.Recognized := TRUE;
                StudentCharges.MODIFY;
                //Replication
                TableNo := 39106367;
            //todo Custom_Log.Insert_Rec(TableNo,'Transacton ID='+StudentCharges."Transacton ID"+',"Student No."='+StudentCharges."Student No.",'INS');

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
                    // GrnLine."Reg. ID":=GenJnl."Reg. ID";
                    // GrnLine."Payment Mode":=GenJnl."Payment Mode";
                    // GrnLine."Charge Code":=GenJnl."Charge Code";
                    // GrnLine."Recovery Priority":=GenJnl."Recovery Priority";
                    // GrnLine."Journal UserID":=GenJnl."Journal UserID";
                    // GrnLine."Department Code":=DeptCode;//todo
                    GrnLine.INSERT;
                /*
                //Replication
                TableNo:=81;
                Custom_Log.Insert_Rec(TableNo,'Journal Template Name=GENERAL,"Journal Batch Name"=QUEU,Line No.='+FORMAT(LineNo),'INS');
               */
                //Journal Template Name,Journal Batch Name,Line No.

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



            //todo  Cust.Status:=Cust.Status::Current;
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

        PAGE.RUN(39107073, StudentPayments);

    end;
}

