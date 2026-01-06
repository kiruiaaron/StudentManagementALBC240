
page 51523045 "Students Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = 18;
    SourceTableView = WHERE("Customer Type" = CONST(Student));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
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
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Caption = 'Department Code';
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                }
                // field(Gender; Rec.Gender)
                // {
                // }//TODO
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field("Customer Type"; Rec."Customer Type")
                {
                }
                // field("ID No"; Rec."ID No")
                // {
                // }//TODO
                field("Date Registered"; Rec."Date Registered")
                {
                }
                field(Balance; Rec.Balance)
                {
                }
                field("Debit Amount"; Rec."Debit Amount")
                {
                }
                field("Credit Amount"; Rec."Credit Amount")
                {
                }
                field(Blocked; Rec.Blocked)
                {
                }
                // field(Status; Rec.Status)
                // {
                // }//TODO
                field("Unit Filter"; Rec."Unit Filter")
                {
                }
                field("Graduation Period"; Rec."Graduation Period")
                {
                    Caption = 'Status Remarks';
                }
                field("Lock Online Application"; Rec."Lock Online Application")
                {
                }
                field("Application No"; Rec."Application No")
                {
                }
                field("Reg Counter"; Rec."Reg Counter")
                {
                }
                field("KCAU No"; Rec."KCAU No")
                {
                }
                field("Open Count"; Rec."Open Count")
                {
                }
                field("Trans Count"; Rec."Trans Count")
                {
                }
                field("Aging Audit"; Rec."Aging Audit")
                {
                }
                field("In Aging"; Rec."In Aging")
                {
                }
                field("Former School"; Rec."Former School")
                {
                }
                field("Lock Supp Registration"; Rec."Lock Supp Registration")
                {
                }
                field(SmartRead; Rec.SmartRead)
                {
                }
                // field("Smart Card No"; Rec."Smart Card No")
                // {
                // }//TODO
                field("County Code"; Rec."County Code")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action("Tremester registration")
                {
                    Caption = 'Tremester registration';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Course Registration1";
                  //todo  RunPageLink = "Student No." = FIELD("No.");
                }
                action("Student Units")
                {
                    Caption = 'Student Units';
                    Image = BOMRegisters;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Units";
                    RunPageLink = "Student No." = FIELD("No.");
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
                            REPORT.RUN(50065, TRUE, TRUE, Cust);
                    end;
                }
                action(Picture)
                {
                    Caption = 'Photo';
                    Ellipsis = false;
                    Image = Picture;
                    Promoted = true;
                    PromotedIsBig = true;
                    //RunObject = Page 52017725;
                    //TODO RunPageLink = Field1 = FIELD("No.");
                }
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = ViewComments;
                    //todoRunObject = Page 124;
                    //todoRunPageLink = "Table Name" = CONST(Customer), "No." = FIELD("No.");
                }
                action("Registration Details")
                {
                    Caption = 'Registration Details';
                    Image = Info;
                    RunObject = Page "Student Registration";
                    RunPageLink = "No." = FIELD("No.");
                }
                action(Register)
                {
                    Caption = 'Register';
                    Image = Confirm;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        rec.CALCFIELDS("Balance (LCY)");
                        IF REC."Balance (LCY)" > 0 THEN
                            //ERROR('You cannot register a student with a balance.');


                            IF CONFIRM('Are you sure you want to register student?', TRUE) = TRUE THEN BEGIN
                                CourseReg.RESET;
                                CourseReg.SETRANGE(CourseReg."Student No.", Rec."No.");
                                IF CourseReg.FIND('+') THEN BEGIN
                                    CourseReg.Registered := TRUE;
                                    CourseReg.MODIFY;
                                END;
                            END;
                    end;
                }
                action("De-Register")
                {
                    Caption = 'De-Register';
                    Image = ChangeStatus;

                    trigger OnAction()
                    begin
                        CourseReg.RESET;
                        CourseReg.SETRANGE(CourseReg."Student No.", Rec."No.");
                        IF CourseReg.FIND('+') THEN BEGIN
                            CourseReg.Registered := FALSE;
                            CourseReg.MODIFY;
                        END;
                    end;
                }
                action("Mark As Alluminae")
                {
                    Caption = 'Mark As Alluminae';
                    Image = Status;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to mark this students as an alluminae?', TRUE) = TRUE THEN BEGIN
                            //REC.Status := REC.Status::Alluminae;
                            Rec.MODIFY;
                        END;
                    end;
                }
            }
        }
        area(processing)
        {
            action("Student ID Card")
            {
                Caption = 'Student ID Card';
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    stud.RESET;
                    stud.SETRANGE(stud."No.", Rec."No.");
                    IF stud.FIND('+') THEN
                        REPORT.RUN(51523230, TRUE, FALSE, stud);
                end;
            }
            action("Transfer Student Accounts")
            {
                Caption = 'Transfer Student Accounts';
                Image = TransferFunds;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to transfer the student details?') = FALSE THEN EXIT;

                    REC.TESTFIELD(SmartRead);
                    //TODO REC.TESTFIELD("Smart Card No");
                    REC.CALCFIELDS("Balance (LCY)");
                    IF NOT Cust.GET(REC.SmartRead) THEN BEGIN
                        Cust.INIT;
                        Cust."No." := REC.SmartRead;
                        Cust.Name := REC.Name;
                        Cust.VALIDATE(Cust.Name);
                        Cust."Global Dimension 1 Code" := REC."Global Dimension 1 Code";
                        Cust."Customer Posting Group" := REC."Customer Posting Group";
                        Cust."Application Method" := Cust."Application Method"::"Apply to Oldest";
                        //TODO Cust.Status := Cust.Status::Current;
                        Cust."Customer Type" := Cust."Customer Type"::Student;
                        Cust."Date Registered" := REC."Date Registered";
                        Cust.INSERT(TRUE);
                    END;



                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    GenJnl.DELETEALL;



                    CustL.RESET;
                    CustL.SETRANGE(CustL."Customer No.", Rec."No.");
                    IF CustL.FIND('-') THEN BEGIN
                        REPEAT
                            CustL.CALCFIELDS(CustL.Amount);
                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := CustL."Posting Date";
                            GenJnl."Document No." := CustL."Document No.";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'SALES';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            GenJnl."Account No." := REC."No.";
                            GenJnl.Amount := CustL.Amount * -1;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := CustL.Description;
                            //GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::Customer;
                            //GenJnl."Bal. Account No.":="Transfer to No.";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            /*
                            CReg.RESET;
                            CReg.SETRANGE(CReg."Student No.", Rec."No.");
                            IF CReg.FIND('+') THEN BEGIN
                            */
                            IF GenJnl.Amount <> 0 THEN
                                GenJnl.INSERT;


                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := CustL."Posting Date";
                            GenJnl."Document No." := CustL."Document No.";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'SALES';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                            GenJnl."Account No." := REC.SmartRead;
                            GenJnl.Amount := CustL.Amount;
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := CustL.Description;
                            //GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::Customer;
                            //GenJnl."Bal. Account No.":="Transfer to No.";
                            //GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            //GenJnl."Shortcut Dimension 2 Code":="Transfer to";
                            //GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            IF GenJnl.Amount <> 0 THEN
                                GenJnl.INSERT;

                        UNTIL CustL.NEXT = 0;
                    END;

                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts."Student No.", Rec."No.");
                    Receipts.SETRANGE(Receipts.Reversed, FALSE);
                    IF Receipts.FIND('-') THEN BEGIN
                        REPEAT
                            Receipts."Student No." := REC.SmartRead;
                            Receipts.MODIFY;
                        UNTIL Receipts.NEXT = 0;
                    END;



                    //Post
                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name", 'SALES');
                    GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
                    IF GenJnl.FIND('-') THEN BEGIN
                        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnl);
                    END;



                    //TODO REC.Status := REC.Status::Provisional;
                    REC.Blocked := REC.Blocked::All;
                    Rec.MODIFY;



                    MESSAGE('%1', 'Student transferred successfully.');

                end;
            }
            action("Student Kin")
            {
                Image = CustomerContact;
                Promoted = true;
                RunObject = Page "Student Kin1";
                RunPageLink = "Student No" = FIELD("No.");
            }
            action(Sponsors)
            {
                Image = CustomerCode;
                Promoted = true;
                RunObject = Page "Student Sponsors Details";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Student Education History")
            {
                Image = History;
                Promoted = true;
                RunObject = Page "Student Education History";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Student Disciplinary Details")
            {
                Image = Addresses;
                Promoted = true;
                RunObject = Page "Student Disciplinary Details1";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Students Units Booking")
            {
                Image = ReceivableBill;
                Promoted = true;
                PromotedIsBig = true;
                // RunObject = Page 39006263;
                //TODO RunPageLink = Field4 = FIELD("No.");
            }
            action("Student Units Exemptions")
            {
                Image = Reserve;
                Promoted = true;
                RunObject = Page "Student Units Exemptions";
                RunPageLink = "Student No." = FIELD("No.");
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        REC."Customer Price Group" := 'Student';
        REC."Customer Type" := REC."Customer Type"::Student;
    end;

    var
        stud: Record Customer;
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
        //GLPosting: Codeunit 12;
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
        CustL: Record "Cust. Ledger Entry";
        Stages3: Record "Programme Stages";
        Units3: Record "Units/Subjects";
        ExamsByStage3: Record Exams;
        ExamsByUnit3: Record "Exams By Units";
        Charges3: Record Charge;
        Receipt3: Record Receipt;
}

